Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VETVQ-0005vW-GG
	for mharc-grub-devel@gnu.org; Tue, 27 Aug 2013 20:21:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42409)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1VETVP-0005vQ-1J
	for grub-devel@gnu.org; Tue, 27 Aug 2013 20:21:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1VETVO-0001ED-9Y
	for grub-devel@gnu.org; Tue, 27 Aug 2013 20:21:02 -0400
Received: from mail-ob0-x230.google.com ([2607:f8b0:4003:c01::230]:63243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1VETVO-0001E7-4O
	for grub-devel@gnu.org; Tue, 27 Aug 2013 20:21:02 -0400
Received: by mail-ob0-f176.google.com with SMTP id uz19so5873075obc.7
	for <grub-devel@gnu.org>; Tue, 27 Aug 2013 17:21:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=KCPRFUeZmoR7LAxzTLETnO4oz75cHXjwqZGrfomFQ3Y=;
	b=ueGvIDYjE5IFAPbmSivHFyNlk52jBWxzmLF7FojpiLeqM4znE6XjlWh8kHSCRoSie2
	vGkWcmhiPdFCjO2Ihp5vHM256i5C3o8sNm4lrrjafTtDJzKf8bJfI2FbBVHvsEGIz+d8
	sggwRG9kZ7t48PS/hSIjyIGLTiAxaXoSQciBYVbGU2WJKXlJECobLC0gOCirrWS363mi
	g+8sW7FpWY3GBpJgdj/Qd+YRq5Hege+36/tSI7Xhy6AeDVr9tRMRuDdbIy0A8xusp0v9
	aKRVAKM6ptky2wzHmX4k1TXn6CEtIq6/82+ZEB3L8kjTmX0wAEBXEOHXJ8G6DCyGIElo
	v2bQ==
MIME-Version: 1.0
X-Received: by 10.182.18.9 with SMTP id s9mr21583285obd.15.1377649261392; Tue,
	27 Aug 2013 17:21:01 -0700 (PDT)
Received: by 10.60.97.164 with HTTP; Tue, 27 Aug 2013 17:21:01 -0700 (PDT)
Date: Tue, 27 Aug 2013 17:21:01 -0700
Message-ID: <CAA0a8nWpac3zO18X5oGv9nw8y7nd4xErKPZzQtSZONADKXXyDg@mail.gmail.com>
Subject: How to develop and integrate brand new module into GRUB2?
From: Mat Troi <mattroisang@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c2d6a0d9bacf04e4f6f654
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Aug 2013 00:21:03 -0000

--001a11c2d6a0d9bacf04e4f6f654
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I need to develop a new module and integrate into GRUB2. I already have the
code written, my question is how to integrate the code into the existing
GRUB2 build system so that the code gets built when make is entered at
GRUB2's top level directory?

My module is located at <Working
directory>/grub2/grub-core/testmodule/testmodule.c

Thanks,
Matt

--001a11c2d6a0d9bacf04e4f6f654
Content-Type: text/html; charset=ISO-8859-1

<div dir="ltr">Hi,<br><div><br>I need to develop a new module and integrate into GRUB2.  I already have
 the code written, my question is how to integrate the code into the 
existing GRUB2 build system so that the code gets built when make is 
entered at GRUB2&#39;s top level directory?<br><br></div><div>My module is located at &lt;Working directory&gt;/grub2/grub-core/testmodule/testmodule.c<br></div><div><br></div><div>Thanks,<br></div><div>Matt<br></div></div>

--001a11c2d6a0d9bacf04e4f6f654--

