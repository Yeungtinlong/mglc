//
//  JSTools.cpp
//  crimsonland-mobile
//
//  Created by wangjinliang on 2019/11/30.
//

#include "JSTools.h"
#import <UIKit/UIKit.h>
#import <WebKit/WKFoundation.h>

/*!
 * @brief 把格式化的JSON格式的字符串转换成字典
 * @param jsonString JSON格式的字符串
 * @return 返回字典
 */
NSDictionary* dictionaryWithJsonString(NSString* jsonString) {
    if (jsonString == nil) {
        return nil;
    }
    NSData *jsonData = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    NSError *err;
    NSDictionary *dic = [NSJSONSerialization JSONObjectWithData:jsonData
                                                        options:NSJSONReadingMutableContainers
                                                          error:&err];
    return dic;    
}

/**
 字典转json字符串方法
 */
NSString* convertToString(NSDictionary* dict)
{
    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:dict options:0 error:&error];
    NSString *jsonString = @"{}";
    if (!jsonData) {
        NSLog(@"%@",error);
    }else{
        jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
    }
    
    return jsonString;
}

/**
 字典转json字符串方法
 */
const char* convertToCString(NSDictionary* dict){
    NSString* str = convertToString(dict);
    return [str cStringUsingEncoding:NSUTF8StringEncoding];
}

/**
 数组转json字符串方法
 */
NSString* convertToString(NSArray* arr)
{
    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:arr options:0 error:&error];
    NSString *jsonString = @"{}";
    if (!jsonData) {
        NSLog(@"%@",error);
    }else{
        jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
    }
    
    return jsonString;
}

/**
 数组转json字符串方法
 */
const char* convertToCString(NSArray* dict){
    NSString* str = convertToString(dict);
    return [str cStringUsingEncoding:NSUTF8StringEncoding];
}
