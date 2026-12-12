HttpRequest req = new HttpRequest();
req.setEndpoint('callout:JsonPlaceholder_NC/posts/1');
req.setMethod('GET');
HttpResponse res = new Http().send(req);
System.debug('STATUS: ' + res.getStatusCode());
Map<String, Object> post = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
System.debug('ID: ' + post.get('id'));
System.debug('TITLE: ' + post.get('title'));
