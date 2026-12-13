Map<String, Object> found = new Map<String, Object>{ 'orderNumber' => 'NH-1000', 'customerEmail' => 'aarav.mehta@example.com' };
Flow.Interview f1 = Flow.Interview.createInterview('Get_Order_Status', found);
f1.start();
System.debug('FOUND status: ' + f1.getVariableValue('orderStatus'));
System.debug('FOUND eta: ' + f1.getVariableValue('eta'));
System.debug('FOUND message: ' + f1.getVariableValue('resultMessage'));

Map<String, Object> missing = new Map<String, Object>{ 'orderNumber' => 'NH-9999', 'customerEmail' => 'nobody@example.com' };
Flow.Interview f2 = Flow.Interview.createInterview('Get_Order_Status', missing);
f2.start();
System.debug('MISSING status: ' + f2.getVariableValue('orderStatus'));
System.debug('MISSING message: ' + f2.getVariableValue('resultMessage'));
