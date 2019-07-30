Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hsITq-0002q9-EQ
	for mharc-grub-devel@gnu.org; Mon, 29 Jul 2019 23:07:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54984)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <zhang_uestc1@163.com>) id 1hsITn-0002pp-Rg
 for grub-devel@gnu.org; Mon, 29 Jul 2019 23:07:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zhang_uestc1@163.com>) id 1hsITm-0000TF-WB
 for grub-devel@gnu.org; Mon, 29 Jul 2019 23:07:11 -0400
Received: from m13-140.163.com ([220.181.13.140]:45008)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <zhang_uestc1@163.com>) id 1hsITm-0000RY-DT
 for grub-devel@gnu.org; Mon, 29 Jul 2019 23:07:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=Date:From:Subject:MIME-Version:Message-ID; bh=8hx60
 c3KITZ4dwq4/tjks5RNmZOHVPED+SigrSJ9fFY=; b=UTTkzaDa7VMUDt+blveXG
 z2UIQA0BD4BHv5ZQMuZr4tnsV+zoCTkqdMEknzC0dHtzaoz3TPCKjArq2tY7a0k8
 sKjQNI0FibyCyfaenbH6Q0hnS+Yzbq6HLNbQLVeM8IBBq7YzG6QE605exfUBchmj
 qZpJgg/SeypP0V6P5Pvp0A=
Received: from zhang_uestc1$163.com ( [210.12.195.129] ) by
 ajax-webmail-wmsvr140 (Coremail) ; Tue, 30 Jul 2019 10:51:59 +0800 (CST)
X-Originating-IP: [210.12.195.129]
Date: Tue, 30 Jul 2019 10:51:59 +0800 (CST)
From: =?GBK?B?tefX07/GvLy089GnLdXF0PHPvA==?= <zhang_uestc1@163.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: grub2.02 can boot the linux kernel with 64-bit boot protocol
X-Priority: 3
X-Mailer: Coremail Webmail Server Version SP_ntes V3.5 build
 20190614(cb3344cf) Copyright (c) 2002-2019 www.mailtech.cn 163com
X-CM-CTRLDATA: nc8m8mZvb3Rlcl9odG09NTk5OjU2
Content-Type: multipart/alternative; 
 boundary="----=_Part_89329_22779546.1564455119897"
MIME-Version: 1.0
Message-ID: <41d3c113.5b20.16c40caac1a.Coremail.zhang_uestc1@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: jMGowACX4U3PsD9dIT35AA--.33755W
X-CM-SenderInfo: x2kd0wpbxh23jfr6il2tof0z/1tbiDhcC81XltD4bTwACsE
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 220.181.13.140
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Jul 2019 03:07:13 -0000

------=_Part_89329_22779546.1564455119897
Content-Type: text/plain; charset=GBK
Content-Transfer-Encoding: base64

SGkgQWxsLAoKSSB1c2UgdGhlIGdydWIyLjAyIHRvIGJvb3QgdGhlIDY0LWJpdCBrZXJuZWwgb2Yg
S2VybmVsIDMuMTYuMC4gVGhlIGdydWIyLjAyIHVzZSB0aGUgMzItYml0IGJvb3QgcHJvdG9jb2wg
YW5kIHRoZSBncnViIGlzIGFsc28gMzItYml0LgoKQnV0IEkgc2VlIHRoYXQgZ3J1YiBjYW4gdXNl
IHRoZSA2NC1iaXQgYm9vdCBwcm90b2NvbCBpbiB0aGUgRG9jdW1lbnRzL3g4Ni9ib290LnR4dC4g
U28gSSB3YW50IHRvIGtub3cgaG93IHRvIHJlYWxpemUgaXQ/
------=_Part_89329_22779546.1564455119897
Content-Type: text/html; charset=GBK
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0ibGluZS1oZWlnaHQ6MS43O2NvbG9yOiMwMDAwMDA7Zm9udC1zaXplOjE0cHg7
Zm9udC1mYW1pbHk6QXJpYWwiPjxwIGNsYXNzPSJNc29Ob3JtYWwiPjxzcGFuIGxhbmc9IkVOLVVT
IiBzdHlsZT0iY29sb3I6IzFGNDk3RCI+SGkgQWxsLCA8bzpwPjwvbzpwPjwvc3Bhbj48L3A+Cgo8
cCBjbGFzcz0iTXNvTm9ybWFsIj48c3BhbiBsYW5nPSJFTi1VUyIgc3R5bGU9ImNvbG9yOiMxRjQ5
N0QiPkkgdXNlIHRoZSBncnViMi4wMiB0bwpib290IHRoZSA2NC1iaXQga2VybmVsIG9mIEtlcm5l
bCAzLjE2LjAuIFRoZSBncnViMi4wMiB1c2UgdGhlIDMyLWJpdCBib290CnByb3RvY29sIGFuZCB0
aGUgZ3J1YiBpcyBhbHNvIDMyLWJpdC48bzpwPjwvbzpwPjwvc3Bhbj48L3A+Cgo8cCBjbGFzcz0i
TXNvTm9ybWFsIj48c3BhbiBsYW5nPSJFTi1VUyIgc3R5bGU9ImNvbG9yOiMxRjQ5N0QiPkJ1dCBJ
IHNlZSB0aGF0IGdydWIKY2FuIHVzZSB0aGUgNjQtYml0IGJvb3QgcHJvdG9jb2wgaW4gdGhlIERv
Y3VtZW50cy94ODYvYm9vdC50eHQuIFNvIEkgd2FudCB0bwprbm93IGhvdyB0byByZWFsaXplIGl0
PzxvOnA+PC9vOnA+PC9zcGFuPjwvcD48L2Rpdj48YnI+PGJyPjxzcGFuIHRpdGxlPSJuZXRlYXNl
Zm9vdGVyIj48cD4mbmJzcDs8L3A+PC9zcGFuPg==
------=_Part_89329_22779546.1564455119897--


