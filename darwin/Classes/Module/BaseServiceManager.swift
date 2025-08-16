#if os(iOS)
import Flutter
import UIKit
public typealias FlutterMethodChannel = Flutter.FlutterMethodChannel
public typealias FlutterMethodCall = Flutter.FlutterMethodCall
public typealias FlutterResult = Flutter.FlutterResult
public typealias FlutterError = Flutter.FlutterError
public typealias FlutterPluginRegistrar = Flutter.FlutterPluginRegistrar
#elseif os(macOS)
import FlutterMacOS
import Cocoa
public typealias FlutterMethodChannel = FlutterMacOS.FlutterMethodChannel
public typealias FlutterMethodCall = FlutterMacOS.FlutterMethodCall
public typealias FlutterResult = FlutterMacOS.FlutterResult
public typealias FlutterError = FlutterMacOS.FlutterError
public typealias FlutterPluginRegistrar = FlutterMacOS.FlutterPluginRegistrar
#endif
import OpenIMCore

public typealias ImHandler = (_ methodCall: FlutterMethodCall, _ result: @escaping FlutterResult) -> Void

open class BaseServiceManager {
    public let channel: FlutterMethodChannel
    private var methodHandlers: [String: ImHandler] = [:]
    
    public init(channel: FlutterMethodChannel) {
        self.channel = channel
        self.registerHandlers()
    }
    
    public func handleMethod(call: FlutterMethodCall, result: @escaping FlutterResult) {
        let method: String = call.method
        guard let handler = methodHandlers[method] else {
            print("Handle MethodName Error: \(typeName(self))'s method: [\(method)] not found")
            return
        }
        handler(call, result)
    }
    
    public subscript(_ key: String) -> ImHandler? {
        get {
            methodHandlers[key]
        }
        set {
            methodHandlers[key] = newValue
        }
    }
    
    public func registerHandlers() {
        
    }
    
    public func callBack(_ result: @escaping FlutterResult, _ content: Any? = nil) {
        safeMainAsync {
            result(content)
        }
    }
}
