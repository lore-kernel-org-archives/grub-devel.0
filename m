Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A3D9CF9C69
	for <grub-devel@archiver.kernel.org>; Sun, 22 Sep 2024 17:19:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssQE6-0006Ka-PP; Sun, 22 Sep 2024 13:18:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQE3-0006Jl-KV
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:23 -0400
Received: from 1.mo584.mail-out.ovh.net ([178.33.248.196])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQE1-00065T-Dm
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:23 -0400
Received: from director8.ghost.mail-out.ovh.net (unknown [10.108.17.93])
 by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4XBXrh3GQGz1MDc
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 17:18:12 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-tccp4 (unknown [10.111.182.11])
 by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E2B6D1FE83;
 Sun, 22 Sep 2024 17:18:11 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.110])
 by ghost-submission-55b549bf7b-tccp4 with ESMTPSA
 id k1hrH1NR8GbgWAAAssNmIg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 22 Sep 2024 17:18:11 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-110S00482d6dbd6-c5be-4f01-a036-492b68f474af,
 42501FF02652386ED8AA2C6B2BC40F06723C6EF6) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v3 2/8] i386/msr: Rename grub_msr_read() and grub_msr_write()
Date: Sun, 22 Sep 2024 20:17:48 +0300
Message-ID: <6fea6d1858df60172ac8f14fe7a0423c4fc259fc.1727025231.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 5860309017843578012
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudeljedgudduvdcutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfqggfjpdevjffgvefmvefgnecuuegrihhlohhuthemucehtddtnecunecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpefhheefheduieelieekfffgfffgfedutdevleevvdfhfffgledvgfdtuddtheefieenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddutdenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkeegpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=dDTMy2Pe2VQ+sJ08dw9Q3MqMoxTQ2NJpAOnyWcfJ1mA=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1727025492; v=1;
 b=HneKTtyKrChwGXIBI6BFEKQ1Cnz334s0AwA4JmHXK5CjF7ov0M9HBP4oeZD9f5g5TEhTjyiH
 PD90Zru95aTECAxWrwzWD/WK7c0TyUVEsCzdo4afNLW8Yc7c+0tmF0M25BGx0NrYDEa1VSodFhI
 5MgyRpUa16Xv9vGUnM1r763sF6zHVOvdbsxAfloUHqeHW49o9vJBq03isJ/FuPqlegildNS+ysQ
 swTcYMtqkqoAUjdI/RHp5g13QE9wS4K4lMKuYgBWf2Cn0K0LrICZAA3TwKoNkhunjVreklqHcE8
 gwgnPt/kTPQrEzRGLYll4eTVO469A+OnceQBKjemSF2tQ==
Received-SPF: pass client-ip=178.33.248.196;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=1.mo584.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClVzZSBtb3JlIG9i
dmlvdXMgbmFtZXMgd2hpY2ggbWF0Y2ggY29ycmVzcG9uZGluZyBpbnN0cnVjdGlvbnM6CiAqIGdy
dWJfbXNyX3JlYWQoKSAgPT4gZ3J1Yl9yZG1zcigpCiAqIGdydWJfbXNyX3dyaXRlKCkgPT4gZ3J1
Yl93cm1zcigpCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21k
ZWIuY29tPgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNs
ZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYyB8IDIgKy0KIGdydWIt
Y29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMgfCAyICstCiBpbmNsdWRlL2dydWIvaTM4Ni9tc3Iu
aCAgICAgICAgIHwgNCArKy0tCiAzIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1zci5j
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYwppbmRleCBmYTQ2MjJmOWUuLjg5ZWNl
NzY1NyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYworKysgYi9n
cnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1zci5jCkBAIC03Niw3ICs3Niw3IEBAIGdydWJfY21k
X21zcl9yZWFkIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiph
cmd2KQogICBpZiAoKnB0ciAhPSAnXDAnKQogICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfQVJHVU1FTlQsIE5fKCJpbnZhbGlkIGFyZ3VtZW50IikpOwogCi0gIHZhbHVlID0gZ3J1
Yl9tc3JfcmVhZCAoYWRkcik7CisgIHZhbHVlID0gZ3J1Yl9yZG1zciAoYWRkcik7CiAKICAgaWYg
KGN0eHQtPnN0YXRlWzBdLnNldCkKICAgICB7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFu
ZHMvaTM4Ni93cm1zci5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYwppbmRleCA4
ZjM1MmYyMDUuLmNmNmJmNmM4ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYv
d3Jtc3IuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jCkBAIC03Nyw3ICs3
Nyw3IEBAIGdydWJfY21kX21zcl93cml0ZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRl
X18gKCh1bnVzZWQpKSwgaW50IGFyZ2MsIGNoYXIKICAgaWYgKCpwdHIgIT0gJ1wwJykKICAgICBy
ZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiaW52YWxpZCBhcmd1
bWVudCIpKTsKIAotICBncnViX21zcl93cml0ZSAoYWRkciwgdmFsdWUpOworICBncnViX3dybXNy
IChhZGRyLCB2YWx1ZSk7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CmRpZmYgLS1naXQg
YS9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCmluZGV4
IDdiNTJiNWQ2MS4uNGZiYTFiOGUwIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9tc3Iu
aAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaApAQCAtMjUsNyArMjUsNyBAQAogICovCiAK
IHN0YXRpYyBpbmxpbmUgZ3J1Yl91aW50NjRfdAotZ3J1Yl9tc3JfcmVhZCAoZ3J1Yl91aW50MzJf
dCBtc3JfaWQpCitncnViX3JkbXNyIChncnViX3VpbnQzMl90IG1zcl9pZCkKIHsKICAgZ3J1Yl91
aW50MzJfdCBsb3csIGhpZ2g7CiAKQEAgLTM1LDcgKzM1LDcgQEAgZ3J1Yl9tc3JfcmVhZCAoZ3J1
Yl91aW50MzJfdCBtc3JfaWQpCiB9CiAKIHN0YXRpYyBpbmxpbmUgdm9pZAotZ3J1Yl9tc3Jfd3Jp
dGUoZ3J1Yl91aW50MzJfdCBtc3JfaWQsIGdydWJfdWludDY0X3QgbXNyX3ZhbHVlKQorZ3J1Yl93
cm1zciAoZ3J1Yl91aW50MzJfdCBtc3JfaWQsIGdydWJfdWludDY0X3QgbXNyX3ZhbHVlKQogewog
ICBncnViX3VpbnQzMl90IGxvdyA9IG1zcl92YWx1ZSwgaGlnaCA9IG1zcl92YWx1ZSA+PiAzMjsK
IAotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
