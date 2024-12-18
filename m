Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77689E7718A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 19:09:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNzPQ-0001SP-MY; Wed, 18 Dec 2024 14:08:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tNzPK-0001Qt-F8
 for grub-devel@gnu.org; Wed, 18 Dec 2024 14:08:30 -0500
Received: from 8.mo583.mail-out.ovh.net ([178.32.116.78])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tNzPI-0006iY-Dx
 for grub-devel@gnu.org; Wed, 18 Dec 2024 14:08:29 -0500
Received: from director2.ghost.mail-out.ovh.net (unknown [10.108.25.16])
 by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4YD39j3nlNz1SbW
 for <grub-devel@gnu.org>; Wed, 18 Dec 2024 19:08:25 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-8d44r (unknown [10.111.174.252])
 by director2.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 06A981FE60;
 Wed, 18 Dec 2024 19:08:24 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.108])
 by ghost-submission-5b5ff79f4f-8d44r with ESMTPSA
 id z5Q9J6gdY2eRPQIAlqlbFg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 18 Dec 2024 19:08:24 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-108S002ebe450ac-08a1-4d82-931a-db49b7e01e01,
 BE36F71DF600A58C1BDEB9397ED7B8F5979ECC63) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [RFC PATCH 7/7] multiboot2: Support SKINIT Secure Launch
Date: Wed, 18 Dec 2024 21:08:03 +0200
Message-ID: <ba5e86bde2f2d2b4d2311fca05418c2ec6e6ee03.1734548711.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1734548711.git.sergii.dmytruk@3mdeb.com>
References: <cover.1734548711.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 2137239499626165404
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefuddrleekgdduvddtucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfgggtgfesthekredtredtjeenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpeegkeffieeitdevkefhudegffevieeggfelgedvgeehffdtteehfeeuleeiudekvdenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrudejkedpfeejrdehledrudegvddruddtkeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkeefmgdpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=v1NV++PQ0vsgq/Av+AOKCmE6nnsQsOw9b1mpI4UQ4SQ=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1734548905; v=1;
 b=B3i9Lwuk2STOSlDlgUXu5KQnKvPG3L46M5UhGxkE6vIM25OJwYRJMFM67Q8Eqd/oWEvhIG+O
 TrqU7a5WjWYnpjVdCA9P1Q0nfqKchMlNXKE4xNsn2EnY7H+2cPPbAs3dTbaptm95WHT/pv6Rr7B
 EQ9wunfSyWInk/dx9wbjGFb7HcibVivwEwqgtC6EcHSDUp5awJFiWh2c89Ix7SwAuYWDOC1gjQ9
 mBJzxANh5foHIUC5vpBJLmGF7KpXsUAAN9alR8IqYuEa1SgkyGR3VTw1QyMDjOyaSaUcqKE7zV2
 jwZSBjCzTLvSViVdtna7qTOVoVW2XL0DHkiMt8P7zbLow==
Received-SPF: pass client-ip=178.32.116.78;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=8.mo583.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWljaGHFgiDFu3lnb3dza2kgPG1pY2hhbC56eWdvd3NraUAzbWRlYi5jb20+CgpTaWdu
ZWQtb2ZmLWJ5OiBNaWNoYcWCIMW7eWdvd3NraSA8bWljaGFsLnp5Z293c2tpQDNtZGViLmNvbT4K
U2lnbmVkLW9mZi1ieTogVG9tYXN6IMW7eWpld3NraSA8dG9tYXN6Lnp5amV3c2tpQDNtZGViLmNv
bT4KU2lnbmVkLW9mZi1ieTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNv
bT4KU2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNv
bT4KLS0tCiBncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdF9tYmkyLmMgfCAxNCArKysrKysrKysr
KysrLQogZ3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3NrbC5jICAgIHwgIDIgKy0KIDIgZmlsZXMg
Y2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbG9hZGVyL211bHRpYm9vdF9tYmkyLmMgYi9ncnViLWNvcmUvbG9hZGVyL211bHRp
Ym9vdF9tYmkyLmMKaW5kZXggZGNiZmJlZDFmLi45YjQ4MGMwYzIgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvbXVsdGlib290X21iaTIuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL211bHRp
Ym9vdF9tYmkyLmMKQEAgLTM3LDYgKzM3LDcgQEAKICNpbmNsdWRlIDxncnViL25ldC5oPgogI2lu
Y2x1ZGUgPGdydWIvbGliL2NtZGxpbmUuaD4KICNpbmNsdWRlIDxncnViL2kzODYvbWVtb3J5Lmg+
CisjaW5jbHVkZSA8Z3J1Yi9pMzg2L3NraW5pdC5oPgogI2luY2x1ZGUgPGdydWIvaTM4Ni90eHQu
aD4KICNpbmNsdWRlIDxncnViL3NsYXVuY2guaD4KICNpbmNsdWRlIDxncnViL3Nscl90YWJsZS5o
PgpAQCAtNDMwLDcgKzQzMSw4IEBAIGdydWJfbXVsdGlib290Ml9sb2FkIChncnViX2ZpbGVfdCBm
aWxlLCBjb25zdCBjaGFyICpmaWxlbmFtZSkKICAgICAgIHNscGFyYW1zLT50cG1fZXZ0X2xvZ19i
YXNlID0gZ2V0X3BoeXNpY2FsX3RhcmdldF9hZGRyZXNzIChjaCk7CiAgICAgICBzbHBhcmFtcy0+
dHBtX2V2dF9sb2dfc2l6ZSA9IEdSVUJfU0xBVU5DSF9UUE1fRVZUX0xPR19TSVpFOwogCi0gICAg
ICBpZiAoc2xwYXJhbXMtPnBsYXRmb3JtX3R5cGUgPT0gU0xQX0lOVEVMX1RYVCkKKyAgICAgIC8q
IEl0J3MgT0sgdG8gY2FsbCB0aGlzIGZvciBBTUQgU0tJTklUIGJlY2F1c2UgU0tMIGVyYXNlcyB0
aGUgbG9nIGJlZm9yZSB1c2UuICovCisgICAgICBpZiAoc2xwYXJhbXMtPnBsYXRmb3JtX3R5cGUg
PT0gU0xQX0lOVEVMX1RYVCB8fCBzbHBhcmFtcy0+cGxhdGZvcm1fdHlwZSA9PSBTTFBfQU1EX1NL
SU5JVCkKICAgICAgICAgZ3J1Yl90eHRfaW5pdF90cG1fZXZlbnRfbG9nIChnZXRfdmlydHVhbF9j
dXJyZW50X2FkZHJlc3MgKGNoKSwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBzbHBhcmFtcy0+dHBtX2V2dF9sb2dfc2l6ZSk7CiAKQEAgLTEyNDYsNiArMTI0OCwxNiBAQCBn
cnViX211bHRpYm9vdDJfcGVyZm9ybV9zbGF1bmNoIChncnViX3VpbnQzMl90IG1iaV90YXJnZXQs
CiAgICAgICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHJldHVybiBncnViX2Vy
cm9yIChlcnIsICJUWFQgYm9vdCBwcmVwYXJhdGlvbiBmYWlsZWQiKTsKICAgICB9CisgIGVsc2Ug
aWYgKHNscGFyYW1zLT5wbGF0Zm9ybV90eXBlID09IFNMUF9BTURfU0tJTklUKQorICAgIHsKKyAg
ICAgIGVyciA9IGdydWJfc2tsX3NldHVwX21vZHVsZSAoc2xwYXJhbXMpOworICAgICAgaWYgKGVy
ciAhPSBHUlVCX0VSUl9OT05FKQorICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoZXJyLCAiRmFp
bGVkIHRvIHNldHVwIFNLTCBmb3IgTXVsdGlib290MiIpOworCisgICAgICBlcnIgPSBncnViX3Nr
bF9wcmVwYXJlX2Jvb3Rsb2FkZXJfZGF0YSAoc2xwYXJhbXMpOworICAgICAgaWYgKGVyciAhPSBH
UlVCX0VSUl9OT05FKQorICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoZXJyLCAiU0tMIHByZXBh
cmF0aW9ucyBoYXZlIGZhaWxlZCIpOworICAgIH0KICAgZWxzZQogICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfREVWSUNFLAogICAgICAgICAgICAgICAgICAgICAgICBOXygiVW5r
bm93biBzZWN1cmUgbGF1bmNoZXIgcGxhdGZvcm0gdHlwZTogJWRcbiIpLCBzbHBhcmFtcy0+cGxh
dGZvcm1fdHlwZSk7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2tsLmMg
Yi9ncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2tsLmMKaW5kZXggNWRlMDA5NzU0Li40NjVmMmZi
N2UgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvc2xhdW5jaC9za2wuYworKysgYi9ncnVi
LWNvcmUvbG9hZGVyL3NsYXVuY2gvc2tsLmMKQEAgLTE0OSw3ICsxNDksNyBAQCBncnViX3NrbF9z
ZXR1cF9tb2R1bGUgKHN0cnVjdCBncnViX3NsYXVuY2hfcGFyYW1zICpzbHBhcmFtcykKICAgZ3J1
Yl9hZGRyX3QgbWF4X2FkZHI7CiAjZW5kaWYKIAotICBpZiAoc2xwYXJhbXMtPmJvb3RfdHlwZSA9
PSBHUlVCX1NMX0JPT1RfVFlQRV9MSU5VWCkKKyAgaWYgKHNscGFyYW1zLT5ib290X3R5cGUgPT0g
R1JVQl9TTF9CT09UX1RZUEVfTElOVVggfHwgc2xwYXJhbXMtPmJvb3RfdHlwZSA9PSBHUlVCX1NM
X0JPT1RfVFlQRV9NQjIpCiAgICAgewogICAgICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2Nf
Y2h1bmtfYWxpZ24gKHNscGFyYW1zLT5yZWxvY2F0b3IsICZjaCwKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAwLCBVUF9UT19UT1AzMihTTEJfU0laRSksIFNM
Ql9TSVpFLAotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
