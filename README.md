### 实践操作

#### 1.  简单逻辑合约

1. 1 执行

~~~powershell
forge test --match-contract GasTest1 --gas-report -vvv
~~~

​	1.2  gas分析

 ![img](./image/image1.png.png) 



简单逻辑场景，使用库合约比内联代码会更消耗gas。

#### 2. 库函数对比--复杂逻辑合约场景

​	2.1 执行

 ```
forge test --match-contract GasTest2 --gas-report -vvv
 ```

​	2.2 gas分析

 ![img](./image/image2.png.png) 



当合约比较复杂时，使用库合约会减少部署合约消耗的gas，但调用产生的gas仍会比内联代码高，故需在部署次数和调用频率之间做权衡。

#### 3.优化存储槽

​	3.1 执行

```
forge test --match-contract GasTest3 --gas-report -vvv
```

![img](./image/image3.png.png)

3.2 gas分析

引用类型插入了两个可打包存储槽的变量中间，使原本需要两个存储槽的变成了需要使用3个，导致获取数据时增加了额外的strore，故在设置状态变量时应遵循值类型大到小，引用类型放最后的原则。

 