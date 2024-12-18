Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3F3AE77188
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 19:10:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNzPK-0001Qu-Kf; Wed, 18 Dec 2024 14:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tNzPE-0001Ni-HY
 for grub-devel@gnu.org; Wed, 18 Dec 2024 14:08:24 -0500
Received: from 9.mo581.mail-out.ovh.net ([46.105.60.248])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tNzPA-0006g6-Am
 for grub-devel@gnu.org; Wed, 18 Dec 2024 14:08:23 -0500
Received: from director10.ghost.mail-out.ovh.net (unknown [10.109.139.54])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4YD39P1knjz1L8Q
 for <grub-devel@gnu.org>; Wed, 18 Dec 2024 19:08:09 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-vjzw6 (unknown [10.110.118.75])
 by director10.ghost.mail-out.ovh.net (Postfix) with ESMTPS id AF3F71FE4F;
 Wed, 18 Dec 2024 19:08:08 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.99])
 by ghost-submission-5b5ff79f4f-vjzw6 with ESMTPSA
 id 28apG5gdY2eKDg4A+E3aqg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 18 Dec 2024 19:08:08 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-99G00367de8565-cb16-46ff-be7b-2388da92b208,
 BE36F71DF600A58C1BDEB9397ED7B8F5979ECC63) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [RFC PATCH 1/7] i386: Extra x86 definitions needed by AMD SKINIT
 Secure Launch
Date: Wed, 18 Dec 2024 21:07:57 +0200
Message-ID: <d24735975baea585c9e3933e1a481bcf0a0b962b.1734548711.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1734548711.git.sergii.dmytruk@3mdeb.com>
References: <cover.1734548711.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 2132735901680645276
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefuddrleekgdduvddtucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrdelleenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkedumgdpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=mts5PBJxFKkyxA89eGJqa0cOf0H8W3rHps8UrCZRvSI=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1734548889; v=1;
 b=nVIpUnGXjiVTRcLSZoO9SHD1Vh/pAbOHip58dLABg4i/L7IBZNdcPn1TO7ZZ+G2PSuFHj184
 6oKrcY0sFtrNvYoQAzuk3/Y1vGU4uv1MMlIVwoJ3+bJTy67AvfCKn7uZWplZCznOaCKiGjeAQ69
 /Tk7f1Y1Frg7l35y0wPE62cejSmYJhO86OPCsWmEhxXRHQbf9LAGI8GPTyalUnkbxzHEY1PZNEg
 9hnIjtLAgoB/udAU1KCx41d6L1KllhPUAvnJIzs9V/IX18AnBu2ohbE3gZuJtx8KqZzKC4zVHAZ
 5U8+k3naLFtJbH+PVL7mjPiPjdiO61ehrpW02XTvda4Qg==
Received-SPF: pass client-ip=46.105.60.248;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=9.mo581.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+CgpBIGZldyBN
U1IvQ1BVSUQvUENJIHg4NiBkZWZpbml0aW9ucyBhZGRlZC4KClNpZ25lZC1vZmYtYnk6IFJvc3Mg
UGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJn
aWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9p
Mzg2L2NwdWlkLmggfCA3ICsrKystLS0KIGluY2x1ZGUvZ3J1Yi9pMzg2L21zci5oICAgfCA2ICsr
KysrKwogaW5jbHVkZS9ncnViL2kzODYvcGNpLmggICB8IDEgKwogMyBmaWxlcyBjaGFuZ2VkLCAx
MSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9pMzg2L2NwdWlkLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9jcHVpZC5oCmluZGV4IGUxYzQ1ZGZj
Mi4uMzZlNGVlMDVlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9jcHVpZC5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9pMzg2L2NwdWlkLmgKQEAgLTI4LDkgKzI4LDEwIEBACiAjZGVmaW5lIEdS
VUJfU01YX0NQVUlEX0ZFQVRVUkUgICgxPDw2KQogCiAvKiBBTUQgKi8KLSNkZWZpbmUgR1JVQl9B
TURfQ1BVSURfRkVBVFVSRVMgMHg4MDAwMDAwMQotI2RlZmluZSBHUlVCX1NWTV9DUFVJRF9GRUFU
VVJFICAoMTw8MikKLSNkZWZpbmUgR1JVQl9BTURfQ1BVSURfRlVOQyAgICAgMHg4MDAwMDAwYQor
I2RlZmluZSBHUlVCX0FNRF9DUFVJRF9GRUFUVVJFUyAgIDB4ODAwMDAwMDEKKyNkZWZpbmUgR1JV
Ql9TVk1fQ1BVSURfRkVBVFVSRSAgICAoMTw8MikKKyNkZWZpbmUgR1JVQl9BTURfQ1BVSURfRlVO
QyAgICAgICAweDgwMDAwMDBhCisjZGVmaW5lIEdSVUJfU0tJTklUX0NQVUlEX0ZFQVRVUkUgKDE8
PDEyKQogCiBleHRlcm4gdW5zaWduZWQgY2hhciBncnViX2NwdWlkX2hhc19sb25nbW9kZTsKIGV4
dGVybiB1bnNpZ25lZCBjaGFyIGdydWJfY3B1aWRfaGFzX3BhZTsKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9pMzg2L21zci5oIGIvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKaW5kZXggOWYyOWM2
ZWIyLi43MjZhYmE5ZDQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCkBAIC0zMCw2ICszMCwxMiBAQAogI2RlZmluZSBHUlVC
X01TUl9YODZfQVBJQ0JBU0VfRU5BQkxFICAgICgxPDwxMSkKICNkZWZpbmUgR1JVQl9NU1JfWDg2
X0FQSUNCQVNFX0JBU0UgICAgICAoMHhmZmZmZjw8MTIpIC8qIE1hc2sgZm9yIEFQSUMgYmFzZSBh
ZGRyZXNzICovCiAKKyNkZWZpbmUgR1JVQl9NU1JfWDg2X1gyQVBJQ0JBU0VfRU5BQkxFICAgICAo
MTw8MTApCisjZGVmaW5lIEdSVUJfTVNSX1g4Nl9YMkFQSUNCQVNFX0lDUiAgICAgICAgMHg4MzAK
KyNkZWZpbmUgR1JVQl9NU1JfWDg2X0xBUElDX0lDUl9MTyAgICAgICAgICAweDMwMAorI2RlZmlu
ZSBHUlVCX01TUl9YODZfSUNSX01PREVfSU5JVCAgICAgICAgICg1PDw4KQorI2RlZmluZSBHUlVC
X01TUl9YODZfSUNSX0RFTElWRVJfRVhDTF9TRUxGICgzPDwxOCkKKwogI2RlZmluZSBHUlVCX01T
Ul9YODZfRkVBVFVSRV9DT05UUk9MICAgIDB4MDAwMDAwM2EKICNkZWZpbmUgR1JVQl9NU1JfWDg2
X0VOQUJMRV9WTVhfSU5fU01YICAoMTw8MSkgICAgIC8qIEVuYWJsZSBWTVggaW5zaWRlIFNNWCAq
LwogI2RlZmluZSBHUlVCX01TUl9YODZfU0VOVEVSX0ZVTkNUSU9OUyAgICgweDdmPDw4KSAgLyog
Qml0bWFwIG9mIFNFTlRFUiBmdW5jdGlvbiBlbmFibGVzICovCmRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvaTM4Ni9wY2kuaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3BjaS5oCmluZGV4IGRmZmViNTY5
NS4uOTUyZThiY2NhIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9wY2kuaAorKysgYi9p
bmNsdWRlL2dydWIvaTM4Ni9wY2kuaApAQCAtMjcsNiArMjcsNyBAQAogI2RlZmluZSBHUlVCX1BD
SV9EQVRBX1JFRwkweGNmYwogI2RlZmluZSBHUlVCX1BDSV9OVU1fQlVTICAgICAgICAyNTYKICNk
ZWZpbmUgR1JVQl9QQ0lfTlVNX0RFVklDRVMgICAgMzIKKyNkZWZpbmUgR1JVQl9QQ0lfTlVNX0ZV
TkNUSU9OUyAgOAogCiBzdGF0aWMgaW5saW5lIGdydWJfdWludDMyX3QKIGdydWJfcGNpX3JlYWQg
KGdydWJfcGNpX2FkZHJlc3NfdCBhZGRyKQotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
