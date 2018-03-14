Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew4sc-00077I-JS
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 07:47:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39585)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zator@yandex.ru>) id 1ew4sZ-00076t-A9
	for grub-devel@gnu.org; Wed, 14 Mar 2018 07:47:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zator@yandex.ru>) id 1ew4sW-00087m-5q
	for grub-devel@gnu.org; Wed, 14 Mar 2018 07:47:35 -0400
Received: from forward104p.mail.yandex.net ([77.88.28.107]:32986)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <zator@yandex.ru>) id 1ew4sV-00083p-M8
	for grub-devel@gnu.org; Wed, 14 Mar 2018 07:47:32 -0400
Received: from mxback1j.mail.yandex.net (mxback1j.mail.yandex.net
	[IPv6:2a02:6b8:0:1619::10a])
	by forward104p.mail.yandex.net (Yandex) with ESMTP id 128521817C1
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 14:46:24 +0300 (MSK)
Received: from localhost (localhost [::1])
	by mxback1j.mail.yandex.net (nwsmtp/Yandex) with ESMTP id
	s4Y6ppaUgW-kN3ewYu0; Wed, 14 Mar 2018 14:46:23 +0300
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1521027983; bh=RPi9J8bKabEQU4fP8OqdKE+iF6sUOXh5w9c/k0jpVP8=;
	h=From:To:In-Reply-To:References:Subject:Message-Id:Date;
	b=tgGi6fAy/HZCcbdbIOPcgkV5K+uXQ2xl9C1KDMQWtFdB14v4S3Ws6SiHdT6449Du4
	8hTLPmutPdEEcxbn5p4dWr3IMWvFvhCB+FTdT1DmXbVASB2LfEsZh1/ETPLFFxm+7w
	I7PD6TR93A6JRP+jArAVRX6xQ/RRIDreOx7ycoxg=
Authentication-Results: mxback1j.mail.yandex.net; dkim=pass header.i=@yandex.ru
Received: by web10o.yandex.ru with HTTP;
	Wed, 14 Mar 2018 14:46:23 +0300
From: Ruslan R. Laishev <zator@yandex.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <5313421520946197@web29o.yandex.ru>
References: <5313421520946197@web29o.yandex.ru>
Subject: Is the IP-stuff is available in the GRUB2 in EFI mode only ?
MIME-Version: 1.0
Message-Id: <3395181521027983@web10o.yandex.ru>
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Wed, 14 Mar 2018 14:46:23 +0300
Content-Transfer-Encoding: base64
Content-Type: text/html; charset=utf-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 77.88.28.107
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Mar 2018 11:47:36 -0000

PGRpdj5JcyB0aGUgSVAtc3R1ZmYgaXMgYXZhaWxhYmxlIGluIHRoZSBHUlVCMiBpbiBFRkkgbW9k
ZSBvbmx5ID88L2Rpdj48ZGl2PjxiciAvPjwvZGl2PjxkaXY+PGJyIC8+PC9kaXY+PGRpdj4xMy4w
My4yMDE4LCAxNjoxMiwgIlJ1c2xhbiBSLiBMYWlzaGV2IiAmbHQ7emF0b3JAeWFuZGV4LnJ1Jmd0
Ozo8L2Rpdj48YmxvY2txdW90ZSB0eXBlPSJjaXRlIj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZh
bWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij5IaSBUaGVyZSE8L3NwYW4+PC9kaXY+PGRpdj7C
oDwvZGl2PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OmNvdXJpZXIgbmV3LG1vbm9zcGFj
ZTsiPkkgZGV2ZWxvcGluZyBhIG15IG93biBjdXN0b20gbW9kdWxlIHRvIGJlIHVzZWQgaW4gdGhl
IEdSVUIyIC4uLjwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpjb3Vy
aWVyIG5ldyxtb25vc3BhY2U7Ij5UaGlzIG1vZHVsZSBpcyB1c2UgVURQIHRvIHRhbGsgd2l0aCBh
IHJlbW90ZSBzZXJ2ZXIuIDwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWls
eTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij5TbyBJIGhhdmUgY2hlY2tlZCBncnViLWNvcmUvbmV0
IGFuZCB0cnkgdG8gdXNlIGEgbmV4dCBpbml0aWFsaXphdGlvbiBzZXF1ZW5jZSA6PC9zcGFuPjwv
ZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5l
dyxtb25vc3BhY2U7Ij4uLi48L3NwYW4+PC9kaXY+PGRpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250
LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij7CoMKgwqAgLyoqLzwvc3Bhbj48L2Rpdj48
ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij7CoMKg
IMKgaWYgKCBzdGF0dXMgPSBncnViX25ldF9yZXNvbHZlX2FkZHJlc3MoIjE3Mi4xNi4xLjEiLCAm
YW1wO2tkZXBvX2lwKSApPC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5
OmNvdXJpZXIgbmV3LG1vbm9zcGFjZTsiPsKgwqAgwqDCoMKgIMKgcmV0dXJuwqDCoCDCoGdydWJf
ZXJyb3IoZ3J1Yl9lcnJubywgImdydWJfbmV0X3Jlc29sdmVfYWRkcmVzcygpIC0mZ3Q7ICVkLCBl
cnJubyA9ICVkIiwgc3RhdHVzLCBncnViX2Vycm5vKTs8L3NwYW4+PC9kaXY+PGRpdj7CoDwvZGl2
PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OmNvdXJpZXIgbmV3LG1vbm9zcGFjZTsiPsKg
wqAgwqAvKiBDcmVhdGUgVURQJ3MgY29udGV4dCAqLzwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuIHN0
eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij7CoMKgIMKgaWYgKCAhKG5j
dHguc2QgPSBncnViX25ldF91ZHBfb3BlbiAoa2RlcG9faXAsIDUxMiwgaG9va19yZWN2LCAmYW1w
O25jdHgpKSApPC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OmNvdXJp
ZXIgbmV3LG1vbm9zcGFjZTsiPsKgwqAgwqDCoMKgIMKgcmV0dXJuwqDCoCDCoGdydWJfZXJyb3Io
Z3J1Yl9lcnJubywgImdydWJfbmV0X3VkcF9vcGVuKCksIGVycm5vID0gJWQiLCBncnViX2Vycm5v
KTs8L3NwYW4+PC9kaXY+PC9kaXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmll
ciBuZXcsbW9ub3NwYWNlOyI+Li4uPC9zcGFuPjwvZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PjxzcGFu
IHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij5UZXN0IHJ1biBzaG93
IG1lIDwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5l
dyxtb25vc3BhY2U7Ij5ncnViX25ldF91ZHBfb3BlbigpLCBlcnJubyA9IDM0PC9zcGFuPjwvZGl2
PjxkaXY+wqA8L2Rpdj48ZGl2PklzIHRoZXJlIHNvbWUgc3RlcHMgSSdtIG5lZWQgdG8gcGVyZm9y
bXMgYWRkaXRpb25hbHkgdG8gZ2V0IGFjY2VzcyB0byBuZXR3cm9rIHN0dWZmID88L2Rpdj48ZGl2
PsKgPC9kaXY+PGRpdj7CoDwvZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PsKgPC9kaXY+PGRpdj48c3Bh
biBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+LS3CoDwvc3Bhbj48
L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7
Ij7QoSDRg9Cy0LDQttC10L3QuNC10LwsPGJyIC8+UnVzbGFuIFIuIExhaXNoZXY8L3NwYW4+PC9k
aXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+
T3BlblZNUyBiaWdvdCwgbmF0dXJhbCBib3JuIHN5c3RlbS9uZXR3b3JrIHByb2dnZXIswqBDIGNv
bnRyYWN0b3IuPC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OmNvdXJp
ZXIgbmV3LG1vbm9zcGFjZTsiPjxzcGFuPis3OTAxMzE2MzIyMjwvc3Bhbj48L3NwYW4+PC9kaXY+
PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+PHNw
YW4+Kzc5OTEwMDA5OTIyPC9zcGFuPjwvc3Bhbj48L2Rpdj48ZGl2PsKgPC9kaXY+LDxwPl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fPGJyIC8+R3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3Q8YnIgLz48YSBocmVmPSJtYWlsdG86R3J1Yi1kZXZlbEBnbnUub3JnIj5H
cnViLWRldmVsQGdudS5vcmc8L2E+PGJyIC8+PGEgaHJlZj0iaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbCI+aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbDwvYT48YnIgLz48L3A+PC9ibG9ja3F1b3RlPjxkaXY+PGJy
IC8+PC9kaXY+PGRpdj48YnIgLz48L2Rpdj48ZGl2Pi0twqA8L2Rpdj48ZGl2PtChINGD0LLQsNC2
0LXQvdC40LXQvCw8YnIgLz4gUnVzbGFuIFIuIExhaXNoZXY8L2Rpdj48ZGl2Pk9wZW5WTVMgYmln
b3QsIG5hdHVyYWwgYm9ybiBzeXN0ZW0vbmV0d29yayBwcm9nZ2VyLMKgQyBjb250cmFjdG9yLjwv
ZGl2PjxkaXY+Kzc5MDEzMTYzMjIyPC9kaXY+PGRpdj4rNzk5MTAwMDk5MjI8L2Rpdj48ZGl2Pjxi
ciAvPjwvZGl2Pg==

