Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1evjaa-0007C0-Rj
	for mharc-grub-devel@gnu.org; Tue, 13 Mar 2018 09:03:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zator@yandex.ru>) id 1evjaW-00079N-1E
	for grub-devel@gnu.org; Tue, 13 Mar 2018 09:03:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zator@yandex.ru>) id 1evjaM-0004I0-BM
	for grub-devel@gnu.org; Tue, 13 Mar 2018 09:03:32 -0400
Received: from forward104j.mail.yandex.net ([5.45.198.247]:57112)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <zator@yandex.ru>) id 1evjaL-0004F9-Rc
	for grub-devel@gnu.org; Tue, 13 Mar 2018 09:03:22 -0400
Received: from mxback11j.mail.yandex.net (mxback11j.mail.yandex.net
	[IPv6:2a02:6b8:0:1619::84])
	by forward104j.mail.yandex.net (Yandex) with ESMTP id C16FB40E76
	for <grub-devel@gnu.org>; Tue, 13 Mar 2018 16:03:18 +0300 (MSK)
Received: from localhost (localhost [::1])
	by mxback11j.mail.yandex.net (nwsmtp/Yandex) with ESMTP id
	qO9lDEoYOT-3HfGpcuA; Tue, 13 Mar 2018 16:03:17 +0300
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1520946197; bh=ojakPlKkHg0DTaDsmNqDAAjfgx1Bn3meQPQ5FMI9fnY=;
	h=From:To:Subject:Message-Id:Date;
	b=vJ/G8ah8owa/9ArXU6PdnYCzoaIHY8hpGG0tbfJilSH17JC3Qj1X+PSyk/c/3pa/z
	jBOaZ2/J16di3qtiM66wWsBWPtiHNnsl9RfDjD19XrI3WjJ1uTqSQCLtgC1MBMBbpo
	n45wnXga43Jv4U77GZ6/NSDKOUjXCa5eRQo5ZB+A=
Authentication-Results: mxback11j.mail.yandex.net;
	dkim=pass header.i=@yandex.ru
Received: by web29o.yandex.ru with HTTP;
	Tue, 13 Mar 2018 16:03:17 +0300
From: Ruslan R. Laishev <zator@yandex.ru>
To: grub-devel@gnu.org
Subject: Developing a custom module
MIME-Version: 1.0
Message-Id: <5313421520946197@web29o.yandex.ru>
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Tue, 13 Mar 2018 16:03:17 +0300
Content-Transfer-Encoding: base64
Content-Type: text/html; charset=utf-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 5.45.198.247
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
X-List-Received-Date: Tue, 13 Mar 2018 13:03:36 -0000

PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+SGkg
VGhlcmUhPC9zcGFuPjwvZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZh
bWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij5JIGRldmVsb3BpbmcgYSBteSBvd24gY3VzdG9t
IG1vZHVsZSB0byBiZSB1c2VkIGluIHRoZSBHUlVCMiAuLi48L3NwYW4+PC9kaXY+PGRpdj48c3Bh
biBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+VGhpcyBtb2R1bGUg
aXMgdXNlIFVEUCB0byB0YWxrIHdpdGggYSByZW1vdGUgc2VydmVyLiA8L3NwYW4+PC9kaXY+PGRp
dj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+U28gSSBo
YXZlIGNoZWNrZWQgZ3J1Yi1jb3JlL25ldCBhbmQgdHJ5IHRvIHVzZSBhIG5leHQgaW5pdGlhbGl6
YXRpb24gc2VxdWVuY2UgOjwvc3Bhbj48L2Rpdj48ZGl2PsKgPC9kaXY+PGRpdj48c3BhbiBzdHls
ZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+Li4uPC9zcGFuPjwvZGl2Pjxk
aXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+
wqDCoMKgIC8qKi88L3NwYW4+PC9kaXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291
cmllciBuZXcsbW9ub3NwYWNlOyI+wqDCoCDCoGlmICggc3RhdHVzID0gZ3J1Yl9uZXRfcmVzb2x2
ZV9hZGRyZXNzKCIxNzIuMTYuMS4xIiwgJmFtcDtrZGVwb19pcCkgKTwvc3Bhbj48L2Rpdj48ZGl2
PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij7CoMKgIMKg
wqDCoCDCoHJldHVybsKgwqAgwqBncnViX2Vycm9yKGdydWJfZXJybm8sICJncnViX25ldF9yZXNv
bHZlX2FkZHJlc3MoKSAtJmd0OyAlZCwgZXJybm8gPSAlZCIsIHN0YXR1cywgZ3J1Yl9lcnJubyk7
PC9zcGFuPjwvZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTpj
b3VyaWVyIG5ldyxtb25vc3BhY2U7Ij7CoMKgIMKgLyogQ3JlYXRlIFVEUCdzIGNvbnRleHQgKi88
L3NwYW4+PC9kaXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9u
b3NwYWNlOyI+wqDCoCDCoGlmICggIShuY3R4LnNkID0gZ3J1Yl9uZXRfdWRwX29wZW4gKGtkZXBv
X2lwLCA1MTIsIGhvb2tfcmVjdiwgJmFtcDtuY3R4KSkgKTwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFu
IHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij7CoMKgIMKgwqDCoCDC
oHJldHVybsKgwqAgwqBncnViX2Vycm9yKGdydWJfZXJybm8sICJncnViX25ldF91ZHBfb3Blbigp
LCBlcnJubyA9ICVkIiwgZ3J1Yl9lcnJubyk7PC9zcGFuPjwvZGl2PjwvZGl2PjxkaXY+PHNwYW4g
c3R5bGU9ImZvbnQtZmFtaWx5OmNvdXJpZXIgbmV3LG1vbm9zcGFjZTsiPi4uLjwvc3Bhbj48L2Rp
dj48ZGl2PsKgPC9kaXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcs
bW9ub3NwYWNlOyI+VGVzdCBydW4gc2hvdyBtZSA8L3NwYW4+PC9kaXY+PGRpdj48c3BhbiBzdHls
ZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+Z3J1Yl9uZXRfdWRwX29wZW4o
KSwgZXJybm8gPSAzNDwvc3Bhbj48L2Rpdj48ZGl2PsKgPC9kaXY+PGRpdj5JcyB0aGVyZSBzb21l
IHN0ZXBzIEknbSBuZWVkIHRvIHBlcmZvcm1zIGFkZGl0aW9uYWx5IHRvIGdldCBhY2Nlc3MgdG8g
bmV0d3JvayBzdHVmZiA/PC9kaXY+PGRpdj7CoDwvZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PsKgPC9k
aXY+PGRpdj7CoDwvZGl2PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OmNvdXJpZXIgbmV3
LG1vbm9zcGFjZTsiPi0twqA8L3NwYW4+PC9kaXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1p
bHk6Y291cmllciBuZXcsbW9ub3NwYWNlOyI+0KEg0YPQstCw0LbQtdC90LjQtdC8LDxiciAvPlJ1
c2xhbiBSLiBMYWlzaGV2PC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5
OmNvdXJpZXIgbmV3LG1vbm9zcGFjZTsiPk9wZW5WTVMgYmlnb3QsIG5hdHVyYWwgYm9ybiBzeXN0
ZW0vbmV0d29yayBwcm9nZ2VyLMKgQyBjb250cmFjdG9yLjwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFu
IHN0eWxlPSJmb250LWZhbWlseTpjb3VyaWVyIG5ldyxtb25vc3BhY2U7Ij4rNzkwMTMxNjMyMjI8
L3NwYW4+PC9kaXY+PGRpdj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6Y291cmllciBuZXcsbW9u
b3NwYWNlOyI+Kzc5OTEwMDA5OTIyPC9zcGFuPjwvZGl2PjxkaXY+wqA8L2Rpdj4=

