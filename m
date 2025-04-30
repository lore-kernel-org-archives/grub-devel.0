Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C80EDC3ABAD
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 22:45:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAG9s-0001qW-7z; Wed, 30 Apr 2025 18:44:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAG9o-0001nQ-TI
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:44:00 -0400
Received: from 3.mo575.mail-out.ovh.net ([46.105.58.60])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAG9j-0002Un-Q7
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:44:00 -0400
Received: from director6.ghost.mail-out.ovh.net (unknown [10.109.139.163])
 by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4Znsfm0H4Rz1q7M
 for <grub-devel@gnu.org>; Wed, 30 Apr 2025 22:43:44 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-qdjbc (unknown [10.110.168.242])
 by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B03C21FE00;
 Wed, 30 Apr 2025 22:43:43 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.114])
 by ghost-submission-5b5ff79f4f-qdjbc with ESMTPSA
 id HdpZGZ+nEmjsJAoAnUtAxw
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 30 Apr 2025 22:43:43 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-114S008405b75ea-664d-4d58-aa4a-68e3b2a19839,
 7FFE21389DDF989CCD6FB7268846A7FDE11993D7) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [RFC PATCH v2 1/7] i386: Extra x86 definitions needed by AMD SKINIT
 Secure Launch
Date: Thu,  1 May 2025 01:43:19 +0300
Message-ID: <0a0df60164e68443f1c5094dc5a998d4cf0c5d7b.1746051504.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1746051504.git.sergii.dmytruk@3mdeb.com>
References: <cover.1746051504.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 12078654203643344028
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefvddrtddtgddvieejleefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrdduudegnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheejhegmpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=SlEO/4j3AsOMOfz4coubmN7DnHkwoGeqRs6MNmmDlf8=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1746053024; v=1;
 b=YmbvZAZqEWJAt6ElYIXWcOoMNxiZua7oDjaw36RqxcZxUXVSxlw5aVEebj+G6pV6WTEgdzt+
 WFzA7XTA4yh5zjT5RDX6CmEiVELPLY8UUXgjHsQ1U+ebCoGEWX1A8nsLpjTN+eKk3tnp+RK5PCv
 2c2MVGFXcmYykFNZqvPYquCiSxAz0GG1Cq23JWK/75DZLSqW+DOUULwMRsQYh4HcAzMZwA7rV8a
 69SJPUux2BMGgn3As6C7OYXF3jd1DHSz+9lcpJxYFCWCqwvL/2ennaNAKaDmctbcHtj+4njA2fI
 Y5lSVj9hCklKGazhD23Q3HywWpSl97dhXB7V4k/QVwc6w==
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

RnJvbTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+CgpBIGZldyBN
U1IvQ1BVSUQvUENJIHg4NiBkZWZpbml0aW9ucyBhZGRlZC4KClNpZ25lZC1vZmYtYnk6IFJvc3Mg
UGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJn
aWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9p
Mzg2L2NwdWlkLmggfCA3ICsrKystLS0KIGluY2x1ZGUvZ3J1Yi9pMzg2L21zci5oICAgfCA2ICsr
KysrKwogaW5jbHVkZS9ncnViL2kzODYvcGNpLmggICB8IDEgKwogMyBmaWxlcyBjaGFuZ2VkLCAx
MSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9pMzg2L2NwdWlkLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9jcHVpZC5oCmluZGV4IDk4MGJmMDg3
NS4uMDIzYWI5NDMxIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9jcHVpZC5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9pMzg2L2NwdWlkLmgKQEAgLTI4LDkgKzI4LDEwIEBACiAjZGVmaW5lIEdS
VUJfU01YX0NQVUlEX0ZFQVRVUkUgICgxPDw2KQogCiAvKiBBTUQgKi8KLSNkZWZpbmUgR1JVQl9B
TURfQ1BVSURfRkVBVFVSRVMgMHg4MDAwMDAwMQotI2RlZmluZSBHUlVCX1NWTV9DUFVJRF9GRUFU
VVJFICAoMTw8MikKLSNkZWZpbmUgR1JVQl9BTURfQ1BVSURfRlVOQyAgICAgMHg4MDAwMDAwYQor
I2RlZmluZSBHUlVCX0FNRF9DUFVJRF9GRUFUVVJFUyAgIDB4ODAwMDAwMDEKKyNkZWZpbmUgR1JV
Ql9TVk1fQ1BVSURfRkVBVFVSRSAgICAoMTw8MikKKyNkZWZpbmUgR1JVQl9BTURfQ1BVSURfRlVO
QyAgICAgICAweDgwMDAwMDBhCisjZGVmaW5lIEdSVUJfU0tJTklUX0NQVUlEX0ZFQVRVUkUgKDE8
PDEyKQogCiBleHRlcm4gdW5zaWduZWQgY2hhciBncnViX2NwdWlkX2hhc19sb25nbW9kZTsKIGV4
dGVybiB1bnNpZ25lZCBjaGFyIGdydWJfY3B1aWRfaGFzX3BhZTsKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9pMzg2L21zci5oIGIvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKaW5kZXggNDQ4N2Zl
NGMyLi45YWRiNDRjZDQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCkBAIC0zMCw2ICszMCwxMiBAQAogI2RlZmluZSBHUlVC
X01TUl9YODZfQVBJQ0JBU0VfRU5BQkxFICAgICgxPDwxMSkKICNkZWZpbmUgR1JVQl9NU1JfWDg2
X0FQSUNCQVNFX0JBU0UgICAgICAoMHhmZmZmZjw8MTIpIC8qIE1hc2sgZm9yIEFQSUMgYmFzZSBh
ZGRyZXNzICovCiAKKyNkZWZpbmUgR1JVQl9NU1JfWDg2X1gyQVBJQ0JBU0VfRU5BQkxFICAgICAo
MTw8MTApCisjZGVmaW5lIEdSVUJfTVNSX1g4Nl9YMkFQSUNCQVNFX0lDUiAgICAgICAgMHg4MzAK
KyNkZWZpbmUgR1JVQl9NU1JfWDg2X0xBUElDX0lDUl9MTyAgICAgICAgICAweDMwMAorI2RlZmlu
ZSBHUlVCX01TUl9YODZfSUNSX01PREVfSU5JVCAgICAgICAgICg1PDw4KQorI2RlZmluZSBHUlVC
X01TUl9YODZfSUNSX0RFTElWRVJfRVhDTF9TRUxGICgzPDwxOCkKKwogI2RlZmluZSBHUlVCX01T
Ul9YODZfRkVBVFVSRV9DT05UUk9MICAgIDB4MDAwMDAwM2EKICNkZWZpbmUgR1JVQl9NU1JfWDg2
X0ZFQVRVUkVfQ1RSTF9MT0NLICAoMTw8MCkgICAgIC8qIExvY2sgdGhpcyAoZmVhdHVyZSBjb250
cm9sKSBNU1IgKi8KICNkZWZpbmUgR1JVQl9NU1JfWDg2X0VOQUJMRV9WTVhfSU5fU01YICAoMTw8
MSkgICAgIC8qIEVuYWJsZSBWTVggaW5zaWRlIFNNWCAqLwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2kzODYvcGNpLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9wY2kuaAppbmRleCBkZmZlYjU2OTUu
Ljk1MmU4YmNjYSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvcGNpLmgKKysrIGIvaW5j
bHVkZS9ncnViL2kzODYvcGNpLmgKQEAgLTI3LDYgKzI3LDcgQEAKICNkZWZpbmUgR1JVQl9QQ0lf
REFUQV9SRUcJMHhjZmMKICNkZWZpbmUgR1JVQl9QQ0lfTlVNX0JVUyAgICAgICAgMjU2CiAjZGVm
aW5lIEdSVUJfUENJX05VTV9ERVZJQ0VTICAgIDMyCisjZGVmaW5lIEdSVUJfUENJX05VTV9GVU5D
VElPTlMgIDgKIAogc3RhdGljIGlubGluZSBncnViX3VpbnQzMl90CiBncnViX3BjaV9yZWFkIChn
cnViX3BjaV9hZGRyZXNzX3QgYWRkcikKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
