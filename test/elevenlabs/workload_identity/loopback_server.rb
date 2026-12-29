# frozen_string_literal: true

require 'digest'
require 'json'
require 'socket'

module Elevenlabs
  module WorkloadIdentity
    # A threaded loopback HTTP and WebSocket server. The handler gets a Request and returns
    # [status, headers, body], or [:websocket, frames] to accept an upgrade and send text frames.
    class LoopbackServer
      Request = Struct.new(:verb, :path, :headers, :body) do
        def header(name) = headers[name.downcase]
        def form = URI.decode_www_form(body.to_s).to_h
      end

      attr_reader :requests

      def initialize(&handler)
        @handler = handler
        @requests = []
        @lock = Mutex.new
        @server = TCPServer.new('127.0.0.1', 0)
        @threads = []
        @acceptor = Thread.new { accept_loop }
      end

      def port = @server.addr[1]
      def url = "http://127.0.0.1:#{port}"

      def paths = @lock.synchronize { @requests.map(&:path) }

      def requests_to(prefix) = @lock.synchronize { @requests.select { |r| r.path.start_with?(prefix) } }

      def stop
        @server.close
        @acceptor.kill
        @threads.each(&:kill)
      rescue IOError
        nil
      end

      private

      def accept_loop
        loop do
          client = @server.accept
          @threads << Thread.new(client) { |io| serve(io) }
        end
      rescue IOError, Errno::EBADF
        nil
      end

      def serve(io)
        request = read_request(io)
        return if request.nil?

        @lock.synchronize { @requests << request }
        result = @handler.call(request)
        if result.first == :websocket
          websocket(io, request, result[1] || [])
        else
          status, headers, body = result
          body = JSON.generate(body) unless body.is_a?(String)
          lines = ["HTTP/1.1 #{status} X", "Content-Length: #{body.bytesize}", 'Connection: close']
          lines += (headers || {}).map { |name, value| "#{name}: #{value}" }
          io.write("#{lines.join("\r\n")}\r\n\r\n#{body}")
        end
      rescue IOError, SystemCallError
        nil
      ensure
        io.close unless io.closed?
      end

      def read_request(io)
        line = io.gets("\r\n")
        return nil if line.nil?

        method, path = line.split(' ', 3)
        headers = {}
        while (header = io.gets("\r\n")) && header != "\r\n"
          name, value = header.chomp.split(':', 2)
          headers[name.strip.downcase] = value.to_s.strip
        end
        body = headers['content-length'] ? io.read(headers['content-length'].to_i) : ''
        Request.new(method, path, headers, body)
      end

      def websocket(io, request, frames)
        accept = [Digest::SHA1.digest("#{request.header('sec-websocket-key')}258EAFA5-E914-47DA-95CA-C5AB0DC85B11")].pack('m0')
        io.write("HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Accept: #{accept}\r\n\r\n")
        sleep(0.2) unless frames.empty?
        frames.each { |text| io.write(frame(text)) }
        loop do
          data = io.readpartial(4096)
          next unless (data.getbyte(0) & 0x0F) == 8

          io.write("\x88\x00".b)
          return
        end
      rescue IOError, SystemCallError
        nil
      end

      def frame(text)
        data = text.b
        header = [0x81].pack('C')
        header + (data.bytesize < 126 ? [data.bytesize].pack('C') : [126, data.bytesize].pack('Cn')) + data
      end
    end
  end
end
