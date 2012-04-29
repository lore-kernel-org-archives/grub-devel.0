Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOPP7-00013J-PZ
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 04:22:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOPP4-00011Z-Ot
	for grub-devel@gnu.org; Sun, 29 Apr 2012 04:22:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOPP2-0005hz-UO
	for grub-devel@gnu.org; Sun, 29 Apr 2012 04:22:46 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:35643)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOPP2-0005hs-NG
	for grub-devel@gnu.org; Sun, 29 Apr 2012 04:22:44 -0400
Received: by qady23 with SMTP id y23so1153640qad.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 01:22:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=nF5is9yxSGLGMcQn47RjxARq1Jr9QZZ3OyiWyCuaft0=;
	b=owBXL4PUfn+/VMWP6ANOVz3/znWMVx+uLFcG2uQac+KQwUhFB/VyHeLEMNWe6ei1MR
	3BiQqUzeFZCLYKAMGJnRKUIfBwSFjgSFk6lGFVVPL3qTn6iU0DYNAUqaB3IVUUIGf88R
	FSAGFcWw6QG8IvwSk0vxB9jgMtEILESK0BFITNbZADzVlmXTUMK2Ld/6eq1DMPSbSJwn
	anqAcDAU6943YSTLsFCb/V1XKsRaA6M20kDQiv4KAocO2fZuGxhEp9V30H6BfX9tqmsg
	X8cUGEvEfO2P7+aMLpLc3xZfs3s6GSMXd5FVg3cW3sn4tSKIkf9Th8L4G4vFmUwwKHZL
	J34A==
MIME-Version: 1.0
Received: by 10.229.87.7 with SMTP id u7mr4231568qcl.15.1335687763012; Sun, 29
	Apr 2012 01:22:43 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 01:22:42 -0700 (PDT)
Date: Sun, 29 Apr 2012 16:22:42 +0800
Message-ID: <CAF-6-Q1+yRzFZOXjqG3bUPAzL-W0PQ5BKYusmemf7Twbw48sMg@mail.gmail.com>
Subject: [PATCH] bug fix for efi network
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016364eca18a52c5704becd0a28
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Sun, 29 Apr 2012 08:22:48 -0000

--0016364eca18a52c5704becd0a28
Content-Type: text/plain; charset=ISO-8859-1

Hi,

This patch fix a few bugs in efinet.

It also change the tftp block size from 1024 to 8192, which would
result in HUGE speed difference. In my previous testing, the larger
the block size, the faster the speed. It can reach up to 60-70MB/s in
1Gb ethernet when block size is about 60K, therefore it would be a
good idea to allow user to configure this parameter. The native tftp
service in UEFI use a default block size of 8192.

-- 
Best wishes
Bean

--0016364eca18a52c5704becd0a28
Content-Type: text/plain; charset=US-ASCII; name="efinet.txt"
Content-Disposition: attachment; filename="efinet.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h1ltyptl0

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMnCi0t
LSBncnViLWNvcmUvbmV0L2RyaXZlcnMvZWZpL2VmaW5ldC5jCTIwMTItMDMtMTAgMTk6NDE6Mjgg
KzAwMDAKKysrIGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMJMjAxMi0wNC0yOSAw
ODoxMjoxMiArMDAwMApAQCAtNjMsMTQgKzYzLDEzIEBACiAgIGdydWJfZWZpX3VpbnRuX3QgYnVm
c2l6ZSA9IDE1MzY7CiAgIHN0cnVjdCBncnViX25ldF9idWZmICpuYjsKIAotICBuYiA9IGdydWJf
bmV0YnVmZl9hbGxvYyAoYnVmc2l6ZSk7CisgIG5iID0gZ3J1Yl9uZXRidWZmX2FsbG9jIChidWZz
aXplICsgMik7CiAgIGlmICghbmIpCiAgICAgcmV0dXJuIE5VTEw7CiAKICAgLyogUmVzZXJ2ZSAy
IGJ5dGVzIHNvIHRoYXQgMiArIDE0LzE4IGJ5dGVzIG9mIGV0aGVybmV0IGhlYWRlciBpcyBkaXZp
c2libGUKICAgICAgYnkgNC4gU28gdGhhdCBJUCBoZWFkZXIgaXMgYWxpZ25lZCBvbiA0IGJ5dGVz
LiAqLwotICBncnViX25ldGJ1ZmZfcmVzZXJ2ZSAobmIsIDIpOwotICBpZiAoIW5iKQorICBpZiAo
Z3J1Yl9uZXRidWZmX3Jlc2VydmUgKG5iLCAyKSkKICAgICB7CiAgICAgICBncnViX25ldGJ1ZmZf
ZnJlZSAobmIpOwogICAgICAgcmV0dXJuIE5VTEw7Cgo9PT0gbW9kaWZpZWQgZmlsZSAnZ3J1Yi1j
b3JlL25ldC90ZnRwLmMnCi0tLSBncnViLWNvcmUvbmV0L3RmdHAuYwkyMDEyLTAyLTEyIDE4OjEx
OjA2ICswMDAwCisrKyBncnViLWNvcmUvbmV0L3RmdHAuYwkyMDEyLTA0LTI5IDA4OjEwOjI5ICsw
MDAwCkBAIC0zMjAsOSArMzIwLDkgQEAKICAgcnJxbGVuICs9IGdydWJfc3RybGVuICgiYmxrc2l6
ZSIpICsgMTsKICAgcnJxICs9IGdydWJfc3RybGVuICgiYmxrc2l6ZSIpICsgMTsKIAotICBncnVi
X3N0cmNweSAocnJxLCAiMTAyNCIpOwotICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCIxMDI0Iikg
KyAxOwotICBycnEgKz0gZ3J1Yl9zdHJsZW4gKCIxMDI0IikgKyAxOworICBncnViX3N0cmNweSAo
cnJxLCAiODE5MiIpOworICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCI4MTkyIikgKyAxOworICBy
cnEgKz0gZ3J1Yl9zdHJsZW4gKCI4MTkyIikgKyAxOwogCiAgIGdydWJfc3RyY3B5IChycnEsICJ0
c2l6ZSIpOwogICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCJ0c2l6ZSIpICsgMTsKCg==
--0016364eca18a52c5704becd0a28--

