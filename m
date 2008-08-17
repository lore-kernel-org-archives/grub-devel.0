Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUi8j-0004sY-Sc
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 09:17:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUi8i-0004rw-9q
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:17:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUi8f-0004rk-V8
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:17:47 -0400
Received: from [199.232.76.173] (port=57503 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUi8f-0004rh-Ok
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:17:45 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:29167)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KUi8f-0004CO-7t
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:17:45 -0400
Received: by ti-out-0910.google.com with SMTP id u5so691191tia.10
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 06:17:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:references
	:subject:date:mime-version:content-type:content-transfer-encoding
	:x-priority:x-msmail-priority:x-mailer:x-mimeole;
	bh=5EoZ6BdsF7zGTSJ4D3tNKsxXbu3jYWFSDphJtjwxwM8=;
	b=R4G81i2Vnhw95154VkIWHs+chiPdsQb2QB01NEVS4NE5/48n+yEcLJBK3YEPHQi94w
	fQMdQDmG4Yzlspj4Dt91HP1wWr7rJi1AMlxn1lbvDEf5upI4wRPEhwHWG2mRA1eWuu7X
	8OvFE0pS4gkuSpwhgu3vY4BNf+MPOOi2la/0k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:references:subject:date:mime-version
	:content-type:content-transfer-encoding:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	b=EYTa4eIm4zF2ayYLdRJKTKR05JLZBw+fm65ok97S4bPl3xd/7JWKDjqu4sPfuAUygA
	Z/HvyPODxIp7+BMBuAbek7MgOPnJ4WKLK+70bY56yruXZeak+ZMORaBgt8CD3Pu7yo1z
	CUphF3uR+RGu7tkoOsey4Hj/QfZxVOuqjG9jc=
Received: by 10.110.103.5 with SMTP id a5mr4511426tic.2.1218979062894;
	Sun, 17 Aug 2008 06:17:42 -0700 (PDT)
Received: from hp2003 ( [123.112.28.121])
	by mx.google.com with ESMTPS id 2sm4940359tif.7.2008.08.17.06.17.40
	(version=SSLv3 cipher=RC4-MD5); Sun, 17 Aug 2008 06:17:41 -0700 (PDT)
Message-ID: <2093CDE06674414C9544AAF40891DAA5@hp2003>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
References: <48a80c3d.2c012c0a.0a0b.1ed7SMTPIN_ADDED@mx.google.com>
Date: Sun, 17 Aug 2008 21:17:39 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4325
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] romfs support for Grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 17 Aug 2008 13:17:48 -0000

DQp0aGFua3MgYmVhbiwgZm9yIHlvdXIgc3VnZ2VzdGlvbi4gSSdtIG5vdCBmYW1saWFyIHdpdGgg
R05VIGNvZGluZywgc28sIHdvdWxkIA0KeW91IHBsZWFzZSBzaG93IG1lIHNvbWUgbGlua3MgdG8g
bGVhcm4/IGVzcGVjaWFsbHkgdGhlIGluZGVudCBzdHlsZS4NCmFuZCwgdGhpcyBwYXRjaCBpcyBq
dXN0IGEgd29yay1hYmxlIG9uZSwgc28sIGknZCBsaWtlIHRvIGltcHJvdmUgaXQuDQoNCmZvciB0
aGUgbGVnYW5jeSByb21mcyBwYXRjaCwgeW91IGNhbiBnZXQgaXQgZnJvbSBzYXZhbm5haDoNCmh0
dHA6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzg2NA0KDQpidHcuIGl0IGlzIGJldHRlciBpZiBz
b21lIG9uZSBjYW4gaW50cm9kdWNlIHRoZSBmcmFtZXdvcmsgb2YgZ3J1YjIsIHRoaXMgd291bGQN
CnJlZHVjZSB0aGUgZGlmZmljdWx0eSBvZiBzdHVkeSB0aGUgZ3J1YjIuIDstKQ0KDQp0aGFua3Mh
DQoNCnkudm9sdGE=



