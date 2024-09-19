Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92961CF3975
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:04:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPEU-000235-6r; Thu, 19 Sep 2024 18:02:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEP-000228-5F
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:33 -0400
Received: from 17.mo581.mail-out.ovh.net ([188.165.35.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEM-0006Bl-Jb
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:32 -0400
Received: from director4.ghost.mail-out.ovh.net (unknown [10.108.25.12])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4X8qHt6Cwtz1PT0
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 22:02:18 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-kdxfb (unknown [10.111.182.119])
 by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 639241FD55;
 Thu, 19 Sep 2024 22:02:17 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.106])
 by ghost-submission-55b549bf7b-kdxfb with ESMTPSA
 id tiXfLGmf7GZ3EQIA2WCZpg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Thu, 19 Sep 2024 22:02:17 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-106R0060e6b2e06-98be-4fee-b146-4f12b3e56125,
 99C041162C0C259C77A0020EFE842F0BAA4C6341) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v2 0/8] i386: memory/MSR/CR code updates
Date: Fri, 20 Sep 2024 01:02:04 +0300
Message-ID: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11486993801040016540
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudelvddgtdeiucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffoggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhepudeuheduiedufeetvdekteefvdeuvefhhfdtteffjeefheegjeehleejffdutddtnecuffhomhgrihhnpehgnhhurdhorhhgpdhgihhthhhusgdrtghomhenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddtieenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkedupdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=gcJ4VsF33WD5aMTcte2F48ewWA/JgQ/uNodeeUG7zlo=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1726783338; v=1;
 b=baevVDrdu2k9UcCFgK69pmJlASYFvCHjzuRt9uUQjtbv2bI2BC46C+qU82B1iZoNjiAvqknU
 6lszl6imiQy12dlfxj1lLI0tN+luKFmMUk1GV485E5JsG7Lda9u7h54owrCzqbTpN6YAzaTv+Xn
 dvW9B2R7tiAWq9gTQVh+LC5nWim+VYzahabzVYW520tHFSxSp2+41guqgI72Cq9+TIb75ackaM0
 UHZjZWcfLd1higRht9FHaY6MYyVSwNu2QDMdgAV0C97qL1FOZOPSXS8K7DQFAFW3skkDXM/+hxj
 Ksx4gXM8jLNh1deP6GdKH0+GgygTgTACDbE4ELNNCN+xA==
Received-SPF: pass client-ip=188.165.35.227;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=17.mo581.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGksCgpUaGVzZSBhcmUgZ2VuZXJhbGx5IHVzZWZ1bCB4ODYtcmVsYXRlZCBjaGFuZ2VzIHdoaWNo
IHdlcmUgb3JpZ2luYWxseSBwb3N0ZWQgYXMKcGFydCBvZiBEUlRNIHBhdGNoc2V0IFswXS4gIFRo
aXMgdmVyc2lvbiB0b29rIGNvbW1lbnRzIHRoZXJlIGludG8gYWNjb3VudCwKaGVuY2UgdjIuICBU
aGUgY2hhbmdlcyBjYW4gYWxzbyBiZSB2aWV3ZWQgb24gR2l0SHViIFsxXS4KCkJlc3QgcmVnYXJk
cywKU2VyZ2lpCgpbMF06IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC8yMDI0LTA4L21zZzAwMDg4Lmh0bWwKWzFdOiBodHRwczovL2dpdGh1Yi5jb20vVHJlbmNo
Qm9vdC9ncnViL2NvbXBhcmUvZTFiZWUxNS4uLnRiLWdlbmVyaWMtMi4xMi03Mi12MgoKRGFuaWVs
IEtpcGVyICg2KToKICBpMzg2L21zcjogTWVyZ2UgcmRtc3IuaCBhbmQgd3Jtc3IuaCBpbnRvIG1z
ci5oCiAgaTM4Ni9tc3I6IFJlbmFtZSBncnViX21zcl9yZWFkKCkgYW5kIGdydWJfbXNyX3dyaXRl
KCkKICBpMzg2L21zcjogRXh0cmFjdCBhbmQgaW1wcm92ZSBNU1Igc3VwcG9ydCBkZXRlY3Rpb24g
Y29kZQogIGkzODYvbWVtb3J5OiBSZW5hbWUgUEFHRV9TSElGVCB0byBHUlVCX1BBR0VfU0hJRlQK
ICBpMzg2L21lbW9yeTogUmVuYW1lIFBBR0VfU0laRSB0byBHUlVCX1BBR0VfU0laRSBhbmQgbWFr
ZSBpdCBnbG9iYWwKICBtbWFwOiBBZGQgZ3J1Yl9tbWFwX2dldF9sb3dlc3QoKSBhbmQgZ3J1Yl9t
bWFwX2dldF9oaWdoZXN0KCkKCktyeXN0aWFuIEhlYmVsICgxKToKICBpMzg2L21lbW9yeTogRGVm
aW5lIEdSVUJfUEFHRV9NQVNLIGNvbnN0YW50IGFuZCBHUlVCX1BBR0Vfe1VQLERPV059CiAgICBt
YWNyb3MKClJvc3MgUGhpbGlwc29uICgxKToKICBpMzg2OiBBZGQgQ1J4LCBNTUlPLCBNU1IgYW5k
IGV4dGVuZCBDUFVJRCBkZWZpbml0aW9ucwoKIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNy
LmMgICAgICB8ICAyNSArKy0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYyAgICAg
IHwgIDI1ICsrLS0tCiBncnViLWNvcmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TICAgfCAgIDYg
Ky0KIGdydWItY29yZS9saWIveDg2XzY0L3hlbi9yZWxvY2F0b3IuUyB8ICAgNCArLQogZ3J1Yi1j
b3JlL2xvYWRlci9pMzg2L3hlbi5jICAgICAgICAgIHwgIDYxICsrKysrKy0tLS0tLQogZ3J1Yi1j
b3JlL21tYXAvbW1hcC5jICAgICAgICAgICAgICAgIHwgIDgzICsrKysrKysrKysrKysrKysKIGlu
Y2x1ZGUvZ3J1Yi9pMzg2L2NwdWlkLmggICAgICAgICAgICB8ICAxMSArKysKIGluY2x1ZGUvZ3J1
Yi9pMzg2L2NyZnIuaCAgICAgICAgICAgICB8IDEyNyArKysrKysrKysrKysrKysrKysrKysrKysr
CiBpbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaCAgICAgICAgICAgfCAgIDggKy0KIGluY2x1ZGUv
Z3J1Yi9pMzg2L21taW8uaCAgICAgICAgICAgICB8ICA3MiArKysrKysrKysrKysrKwogaW5jbHVk
ZS9ncnViL2kzODYvbXNyLmggICAgICAgICAgICAgIHwgMTM3ICsrKysrKysrKysrKysrKysrKysr
KysrKysrKwogaW5jbHVkZS9ncnViL2kzODYvcmRtc3IuaCAgICAgICAgICAgIHwgIDM3IC0tLS0t
LS0tCiBpbmNsdWRlL2dydWIvaTM4Ni93cm1zci5oICAgICAgICAgICAgfCAgMzUgLS0tLS0tLQog
aW5jbHVkZS9ncnViL21lbW9yeS5oICAgICAgICAgICAgICAgIHwgICAzICsKIDE0IGZpbGVzIGNo
YW5nZWQsIDQ4OSBpbnNlcnRpb25zKCspLCAxNDUgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAx
MDA2NDQgaW5jbHVkZS9ncnViL2kzODYvY3Jmci5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL2kzODYvbW1pby5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2kzODYv
bXNyLmgKIGRlbGV0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvaTM4Ni9yZG1zci5oCiBkZWxl
dGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2kzODYvd3Jtc3IuaAoKLS0gCjIuNDYuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
