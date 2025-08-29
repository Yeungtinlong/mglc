//
//  JSTools.h
//  crimsonland
//
//  Created by wangjinliang on 2019/11/29.
//

#ifndef JSTools_h
#define JSTools_h
#import <Foundation/Foundation.h>

/**
 声明 字典转json字符串方法
 */
NSString* convertToString(NSDictionary* dict);

/**
 声明 字典转json字符串方法
 */
const char* convertToCString(NSDictionary* dict);

/**
 声明 数组转json字符串方法
 */
NSString* convertToString(NSArray* arr);

/**
 声明 数组转json字符串方法
 */
const char* convertToCString(NSArray* arr);

/**
 声明 数组转json字符串方法
 */
NSDictionary* dictionaryWithJsonString(NSString* jsonString);


#endif /* JSTools_h */
