Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34E4EC369D9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 22:45:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAG9v-0001s2-Gj; Wed, 30 Apr 2025 18:44:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAG9q-0001pV-Qj
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:44:03 -0400
Received: from 3.mo575.mail-out.ovh.net ([46.105.58.60])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAG9o-0002Xt-5L
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:44:02 -0400
Received: from director5.ghost.mail-out.ovh.net (unknown [10.108.2.97])
 by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4Znsg26KQyz1jGH
 for <grub-devel@gnu.org>; Wed, 30 Apr 2025 22:43:58 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-bggcb (unknown [10.111.174.188])
 by director5.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 778701FD1E;
 Wed, 30 Apr 2025 22:43:58 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.102])
 by ghost-submission-5b5ff79f4f-bggcb with ESMTPSA
 id Dj+jB66nEmgB+wgAhAnCLA
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 30 Apr 2025 22:43:58 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-102R004523b0e8b-4d89-4e16-9ceb-0c59802519d8,
 7FFE21389DDF989CCD6FB7268846A7FDE11993D7) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [RFC PATCH v2 7/7] multiboot2: Support SKINIT Secure Launch
Date: Thu,  1 May 2025 01:43:25 +0300
Message-ID: <29d526cbe958a730d05133af6cbf8847e7a4ea1e.1746051504.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1746051504.git.sergii.dmytruk@3mdeb.com>
References: <cover.1746051504.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 12082594850605020316
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefvddrtddtgddvieejleefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfgggtgfesthekredtredtjeenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpeegkeffieeitdevkefhudegffevieeggfelgedvgeehffdtteehfeeuleeiudekvdenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrudejkedpfeejrdehledrudegvddruddtvdenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehjeehmgdpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=1TTnMVROR12cmd+SAeEEDHkBSBblk0N9W6RfNWEj93U=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1746053038; v=1;
 b=CHroPcwHUxdgyLEquwl7olfc+ywMFDvkw7kexRp+O9bQXp6TgE9ClaGC9LokXPkueRfj+CPw
 rFT188AFweQSyAtuW2nCFv8czbBRuNjoHb7dZYtiHS/Qg/RwfzUSmKv+m8eOBX91fGWtLv+BmwZ
 oDSAcQWbaZTpWnKDSzO14NT6RhbYF8yR+3Ul5yIa5LHvJu+0GjQyT8/IA2cXdmzMTXtedG5I1/k
 HcbatjtGVYQXYxpzKcOl77EMMsJETQgKPoaY2MGGEOUVwqvKVWxVcLVtlawsDHc8YB1viq3Z4hx
 DqtoFVOBNI3c5xNb8LdG/s+QStsupuKNg1lwz0Mq23SnQ==
Received-SPF: pass client-ip=46.105.58.60;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=3.mo575.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Ym9vdF9tYmkyLmMKaW5kZXggZTcxYjRkNTlmLi45YmQ0OGJmMzAgMTAwNjQ0Ci0tLSBhL2dydWIt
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
ICBzbHBhcmFtcy0+dHBtX2V2dF9sb2dfc2l6ZSk7CiAKQEAgLTEyNTcsNiArMTI1OSwxNiBAQCBn
cnViX211bHRpYm9vdDJfcGVyZm9ybV9zbGF1bmNoIChncnViX3VpbnQzMl90IG1iaV90YXJnZXQs
CiAgICAgICAgICAgICAgICAgICAgc2xwYXJhbXMtPnNscl90YWJsZV9tZW0sCiAgICAgICAgICAg
ICAgICAgICAgc2xwYXJhbXMtPnNscl90YWJsZV9zaXplKTsKICAgICB9CisgIGVsc2UgaWYgKHNs
cGFyYW1zLT5wbGF0Zm9ybV90eXBlID09IFNMUF9BTURfU0tJTklUKQorICAgIHsKKyAgICAgIGVy
ciA9IGdydWJfc2tsX3NldHVwX21vZHVsZSAoc2xwYXJhbXMpOworICAgICAgaWYgKGVyciAhPSBH
UlVCX0VSUl9OT05FKQorICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoZXJyLCAiRmFpbGVkIHRv
IHNldHVwIFNLTCBmb3IgTXVsdGlib290MiIpOworCisgICAgICBlcnIgPSBncnViX3NrbF9wcmVw
YXJlX2Jvb3Rsb2FkZXJfZGF0YSAoc2xwYXJhbXMpOworICAgICAgaWYgKGVyciAhPSBHUlVCX0VS
Ul9OT05FKQorICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoZXJyLCAiU0tMIHByZXBhcmF0aW9u
cyBoYXZlIGZhaWxlZCIpOworICAgIH0KICAgZWxzZQogICAgIHJldHVybiBncnViX2Vycm9yIChH
UlVCX0VSUl9CQURfREVWSUNFLAogICAgICAgICAgICAgICAgICAgICAgICBOXygiVW5rbm93biBz
ZWN1cmUgbGF1bmNoZXIgcGxhdGZvcm0gdHlwZTogJWRcbiIpLCBzbHBhcmFtcy0+cGxhdGZvcm1f
dHlwZSk7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2tsLmMgYi9ncnVi
LWNvcmUvbG9hZGVyL3NsYXVuY2gvc2tsLmMKaW5kZXggY2JhYmM2ODU0Li4zNGE4MDA1OTYgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvc2xhdW5jaC9za2wuYworKysgYi9ncnViLWNvcmUv
bG9hZGVyL3NsYXVuY2gvc2tsLmMKQEAgLTE0OSw3ICsxNDksNyBAQCBncnViX3NrbF9zZXR1cF9t
b2R1bGUgKHN0cnVjdCBncnViX3NsYXVuY2hfcGFyYW1zICpzbHBhcmFtcykKICAgZ3J1Yl9hZGRy
X3QgbWF4X2FkZHI7CiAjZW5kaWYKIAotICBpZiAoc2xwYXJhbXMtPmJvb3RfdHlwZSA9PSBHUlVC
X1NMX0JPT1RfVFlQRV9MSU5VWCkKKyAgaWYgKHNscGFyYW1zLT5ib290X3R5cGUgPT0gR1JVQl9T
TF9CT09UX1RZUEVfTElOVVggfHwgc2xwYXJhbXMtPmJvb3RfdHlwZSA9PSBHUlVCX1NMX0JPT1Rf
VFlQRV9NQjIpCiAgICAgewogICAgICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1bmtf
YWxpZ24gKHNscGFyYW1zLT5yZWxvY2F0b3IsICZjaCwKICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAwLCBVUF9UT19UT1AzMihTTEJfU0laRSksIFNMQl9TSVpF
LAotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
