Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nschV-0002Jf-1t
	for mharc-grub-devel@gnu.org; Sat, 21 May 2022 23:56:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangweilst@126.com>)
 id 1nschT-0002C4-61
 for grub-devel@gnu.org; Sat, 21 May 2022 23:56:15 -0400
Received: from m1552.mail.126.com ([220.181.15.52]:6200)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zhangweilst@126.com>) id 1nschN-0008HU-Cf
 for grub-devel@gnu.org; Sat, 21 May 2022 23:56:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
 s=s110527; h=Date:From:Subject:MIME-Version:Message-ID; bh=sMOQ2
 fj89oDBBMzimEZjNPTIphtUxcdkrE+VHAXCVBQ=; b=g0Ngsu8ud1SL7lb/lXqLW
 tWNCWgYVG3uNc1pMuOwJliX50Ej69SBh7F8us33ZXIdCCwf5WKbX0rdfYFrVuJTt
 HhPIOvyTC+uUMlL4e+5lDF+MwCOVIL+F90+aLYBNaobRunayG3+l7k9nrAF2RHoG
 hycQKFiVnQRr2RIwWbyA8s=
Received: from zhangweilst$126.com ( [183.195.37.133] ) by
 ajax-webmail-wmsvr52 (Coremail) ; Sun, 22 May 2022 11:24:20 +0800 (CST)
X-Originating-IP: [183.195.37.133]
Date: Sun, 22 May 2022 11:24:20 +0800 (CST)
From: "Wei Zhang" <zhangweilst@126.com>
To: grub-devel@gnu.org
Subject: [RFC] 64-bit boot protocol for Linux x86
X-Priority: 3
X-Mailer: Coremail Webmail Server Version XT5.0.13 build 20220113(9671e152)
 Copyright (c) 2002-2022 www.mailtech.cn 126com
Content-Type: multipart/alternative; 
 boundary="----=_Part_5471_555829234.1653189860503"
MIME-Version: 1.0
Message-ID: <12163cb.5da.180e9cb5c97.Coremail.zhangweilst@126.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: NMqowAB3+57lrIli+B0UAA--.6502W
X-CM-SenderInfo: x2kd0wxzhlz2bw6rjloofrz/1tbiFwUJxFpEEBVnWgAAs5
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
Received-SPF: pass client-ip=220.181.15.52; envelope-from=zhangweilst@126.com;
 helo=m1552.mail.126.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_40=-0.001, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 22 May 2022 03:56:15 -0000

------=_Part_5471_555829234.1653189860503
Content-Type: text/plain; charset=GBK
Content-Transfer-Encoding: base64

SGkgZ3V5cywKSWYgSSB1bmRlcnN0YW5kIHRoZSBMaW51eCBib290IGNvcnJlY3RseSwgR1JVQiAy
IHdpbGwgZHJvcCBMaW51eCBpbiBhIDMyLWJpdCBwcm90ZWN0ZWQgbW9kZSwKdXNpbmcgdGhlIExp
bnV4IDMyLWJpdCBib290IHByb3RvY29sLgpTaW5jZSBMaW51eCBoYXMgYSA2NC1iaXQgYm9vdCBw
cm90b2NvbCwgSSdtIHRoaW5raW5nIHRoYXQgd2UgY2FuIG1ha2UgdXNlIG9mIHRoYXQuIE9uIHg4
Nl82NAp0YXJnZXQsIGlmIHdlIGNhbiBtYWtlIHVzZSBvZiA2NC1iaXQgYm9vdCBwcm90b2NvbCwg
d2UnbGwgZHJvcCBMaW51eCBpbiBsb25nIG1vZGUgZGlyZWN0bHksIHRodXMKbGVzcyBjb2RlIGV4
ZWN1dGVkIGluIHRoZSBHUlVCIHNpZGUsIGFuZCBsZXNzIGNvZGUgaW4gTGludXggc2lkZS4KT2J2
aW91c2x5IGl0J3MgY2xlYW5lciB0byBqdXN0IHVzZSAzMi1iaXQgcHJvdG9jb2wgdG8gYm9vdCBi
b3RoIGkzODYgYW5kIHg4Nl82NCBrZXJuZWwsIGJ1dCB0aGlzCndpbGwgbm90IGFkZCBtdWNoIGNv
bXBsZXhpdHkuCkp1c3QgbmV3IHRvIHRoaXMgbWFpbGluZyBsaXN0LCBhbSBJIG1pc3NpbmcgYW55
dGhpbmc/IAoKCldlaSBaaGFuZw==
------=_Part_5471_555829234.1653189860503
Content-Type: text/html; charset=GBK
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0ibGluZS1oZWlnaHQ6MS43O2NvbG9yOiMwMDAwMDA7Zm9udC1zaXplOjE0cHg7
Zm9udC1mYW1pbHk6QXJpYWwiPjxkaXYgc3R5bGU9Im1hcmdpbjogMHB4OyI+SGkgZ3V5cyw8L2Rp
dj48ZGl2IHN0eWxlPSJtYXJnaW46IDBweDsiPklmIEkgdW5kZXJzdGFuZCB0aGUgTGludXggYm9v
dCBjb3JyZWN0bHksIEdSVUIgMiB3aWxsIGRyb3AgTGludXggaW4gYSAzMi1iaXQgcHJvdGVjdGVk
IG1vZGUsPC9kaXY+PGRpdiBzdHlsZT0ibWFyZ2luOiAwcHg7Ij51c2luZyB0aGUgTGludXggMzIt
Yml0IGJvb3QgcHJvdG9jb2wuPC9kaXY+PGRpdiBzdHlsZT0ibWFyZ2luOiAwcHg7Ij5TaW5jZSBM
aW51eCBoYXMgYSA2NC1iaXQgYm9vdCBwcm90b2NvbCwgSSdtIHRoaW5raW5nIHRoYXQgd2UgY2Fu
IG1ha2UgdXNlIG9mIHRoYXQuIE9uIHg4Nl82NDwvZGl2PjxkaXYgc3R5bGU9Im1hcmdpbjogMHB4
OyI+dGFyZ2V0LCBpZiB3ZSBjYW4gbWFrZSB1c2Ugb2YgNjQtYml0IGJvb3QgcHJvdG9jb2wsIHdl
J2xsIGRyb3AgTGludXggaW4gbG9uZyBtb2RlIGRpcmVjdGx5LCB0aHVzPC9kaXY+PGRpdiBzdHls
ZT0ibWFyZ2luOiAwcHg7Ij5sZXNzIGNvZGUgZXhlY3V0ZWQgaW4gdGhlIEdSVUIgc2lkZSwgYW5k
IGxlc3MgY29kZSBpbiBMaW51eCBzaWRlLjwvZGl2PjxkaXYgc3R5bGU9Im1hcmdpbjogMHB4OyI+
T2J2aW91c2x5IGl0J3MgY2xlYW5lciB0byBqdXN0IHVzZSAzMi1iaXQgcHJvdG9jb2wgdG8gYm9v
dCBib3RoIGkzODYgYW5kIHg4Nl82NCBrZXJuZWwsIGJ1dCB0aGlzPC9kaXY+PGRpdiBzdHlsZT0i
bWFyZ2luOiAwcHg7Ij53aWxsIG5vdCBhZGQgbXVjaCBjb21wbGV4aXR5LjwvZGl2PjxkaXYgc3R5
bGU9Im1hcmdpbjogMHB4OyI+SnVzdCBuZXcgdG8gdGhpcyBtYWlsaW5nIGxpc3QsIGFtIEkgbWlz
c2luZyBhbnl0aGluZz8mbmJzcDs8L2Rpdj48ZGl2IHN0eWxlPSJtYXJnaW46IDBweDsiPjxicj48
L2Rpdj48ZGl2IHN0eWxlPSJtYXJnaW46IDBweDsiPldlaSBaaGFuZzwvZGl2PjwvZGl2Pg==
------=_Part_5471_555829234.1653189860503--


