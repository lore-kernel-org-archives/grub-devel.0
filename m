Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA88ECF3973
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:04:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPEV-00023W-NY; Thu, 19 Sep 2024 18:02:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPES-00022g-RI
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:37 -0400
Received: from 12.mo582.mail-out.ovh.net ([178.32.125.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEQ-0006DJ-29
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:35 -0400
Received: from director3.ghost.mail-out.ovh.net (unknown [10.109.176.162])
 by mo582.mail-out.ovh.net (Postfix) with ESMTP id 4X8qJ72gdWz1DLf
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 22:02:31 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-sdsqc (unknown [10.110.178.161])
 by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E64361FD53;
 Thu, 19 Sep 2024 22:02:30 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
 by ghost-submission-55b549bf7b-sdsqc with ESMTPSA
 id WB8YLnaf7GYUPwAAu/tueQ
 (envelope-from <sergii.dmytruk@3mdeb.com>); Thu, 19 Sep 2024 22:02:30 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-105G006676011c7-4674-4ef3-a948-77ab1ad24777,
 99C041162C0C259C77A0020EFE842F0BAA4C6341) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v2 7/8] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
Date: Fri, 20 Sep 2024 01:02:11 +0300
Message-ID: <b9001cc430857d9fb8b86759d0e6ec54c5413277.1726782837.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11490652977523111068
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudelvddgtdeiucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddvhedtpdefjedrheelrddugedvrddutdehnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheekvddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=JKKQiqrZgjCwSfS9gsRbVvcuUCXHzaM8rO7r5aDdbiM=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1726783351; v=1;
 b=NM0iY9zjy1EcOsew1wTWixn/5Be/DjaAOiGxKncLmBxO8C1E9SRW7K/VfRZkgMt4+g73kGXc
 /m1CUxytis4Nz5WoNyfKgoJLTDfZ7dDIjrnbeN+w/4uNpFAbjtCqQW5Nd8ruoNAwvZIH3AcJOhz
 XUgZHpMKIwT5S81FsllNHL6fI7MZXeEYg3T3mfDOmroS9g+MwLEZpF1baY5N/Y1DUjAl8dZI9VI
 nPOtcOn+2JuYg2Qw3q33loPnFqWw6jbqvRLmbiGC3Q16ZZqBJfq+WMUnQWaN9q7Nx6Wjf3Nu/q3
 AD8wUmEIuNznzivgucDA71dmb6FIvBaoPvnsg2l0/0bBg==
Received-SPF: pass client-ip=178.32.125.228;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=12.mo582.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClRoZSBmdW5jdGlv
bnMgY2FsY3VsYXRlIGxvd2VzdCBhbmQgaGlnaGVzdCBhdmFpbGFibGUgUkFNCmFkZHJlc3NlcyBy
ZXNwZWN0aXZlbHkuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtA
M21kZWIuY29tPgotLS0KIGdydWItY29yZS9tbWFwL21tYXAuYyB8IDgzICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9tZW1vcnkuaCB8ICAz
ICsrCiAyIGZpbGVzIGNoYW5nZWQsIDg2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbW1hcC9tbWFwLmMgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKaW5kZXggYzhjODMxMmM1
Li44MGQ2YzYwYjggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9tbWFwL21tYXAuYworKysgYi9ncnVi
LWNvcmUvbW1hcC9tbWFwLmMKQEAgLTI2LDYgKzI2LDcgQEAKICNpbmNsdWRlIDxncnViL2NvbW1h
bmQuaD4KICNpbmNsdWRlIDxncnViL2RsLmg+CiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+CisjaW5j
bHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgogCiBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7CiAK
QEAgLTM0Myw2ICszNDQsODggQEAgZ3J1Yl9tbWFwX3VucmVnaXN0ZXIgKGludCBoYW5kbGUpCiAK
ICNlbmRpZiAvKiAhIEdSVUJfTU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRSAqLwogCit0eXBlZGVm
IHN0cnVjdAoreworICBncnViX3VpbnQ2NF90IGFkZHI7CisgIGdydWJfdWludDY0X3QgbGltaXQ7
Cit9IGFkZHJfbGltaXRfdDsKKworLyogSGVscGVyIGZvciBncnViX21tYXBfZ2V0X2xvd2VzdCgp
LiAqLworc3RhdGljIGludAorbG93ZXN0X2hvb2sgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91
aW50NjRfdCBzaXplLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKKyAgICAgICAgICAgICB2b2lk
ICpkYXRhKQoreworICBhZGRyX2xpbWl0X3QgKmFsID0gZGF0YTsKKyAgZ3J1Yl91aW50NjRfdCBl
bmQ7CisKKyAgaWYgKHR5cGUgIT0gR1JVQl9NRU1PUllfQVZBSUxBQkxFKQorICAgIHJldHVybiAw
OworCisgIGlmIChncnViX2FkZCAoYWRkciwgc2l6ZSwgJmVuZCkpCisgICAgcmV0dXJuIDA7CisK
KyAgaWYgKGFkZHIgPj0gYWwtPmxpbWl0KQorICAgIGFsLT5hZGRyID0gZ3J1Yl9taW4gKGFsLT5h
ZGRyLCBhZGRyKTsKKworICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYmIChlbmQgPiBhbC0+bGlt
aXQpKQorICAgIGFsLT5hZGRyID0gYWwtPmxpbWl0OworCisgIHJldHVybiAwOworfQorCisvKgor
ICogVGhpcyBmdW5jdGlvbiBjYWxjdWxhdGVzIGxvd2VzdCBhdmFpbGFibGUgUkFNIGFkZHJlc3Mg
dGhhdCBpcyBhdCBvciBhYm92ZQorICogdGhlIHBhc3NlZCBsaW1pdC4gIElmIG5vIFJBTSBleGlz
dHMgYWJvdmUgdGhlIGxpbWl0LCB+MCBpcyByZXR1cm5lZC4KKyAqLworZ3J1Yl91aW50NjRfdAor
Z3J1Yl9tbWFwX2dldF9sb3dlc3QgKGdydWJfdWludDY0X3QgbGltaXQpCit7CisgIGFkZHJfbGlt
aXRfdCBhbCA9IHt+MCwgbGltaXR9OworCisgIGdydWJfbW1hcF9pdGVyYXRlIChsb3dlc3RfaG9v
aywgJmFsKTsKKworICByZXR1cm4gYWwuYWRkcjsKK30KKworLyogSGVscGVyIGZvciBncnViX21t
YXBfZ2V0X2hpZ2hlc3QoKS4gKi8KK3N0YXRpYyBpbnQKK2hpZ2hlc3RfaG9vayAoZ3J1Yl91aW50
NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IHNpemUsIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAor
ICAgICAgICAgICAgICB2b2lkICpkYXRhKQoreworICBhZGRyX2xpbWl0X3QgKmFsID0gZGF0YTsK
KyAgZ3J1Yl91aW50NjRfdCBlbmQ7CisKKyAgaWYgKHR5cGUgIT0gR1JVQl9NRU1PUllfQVZBSUxB
QkxFKQorICAgIHJldHVybiAwOworCisgIGlmIChncnViX2FkZCAoYWRkciwgc2l6ZSwgJmVuZCkp
CisgICAgcmV0dXJuIDA7CisKKyAgaWYgKGVuZCA8IGFsLT5saW1pdCkKKyAgICBhbC0+YWRkciA9
IGdydWJfbWF4IChhbC0+YWRkciwgZW5kKTsKKworICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYm
IChlbmQgPj0gYWwtPmxpbWl0KSkKKyAgICBhbC0+YWRkciA9IGFsLT5saW1pdDsKKworICByZXR1
cm4gMDsKK30KKworLyoKKyAqIFRoaXMgZnVuY3Rpb24gY2FsY3VsYXRlcyBoaWdoZXN0IGF2YWls
YWJsZSBSQU0gYWRkcmVzcyB0aGF0IGlzIGJlbG93IHRoZQorICogcGFzc2VkIGxpbWl0LiAgUmV0
dXJuZWQgYWRkcmVzcyBpcyBlaXRoZXIgb25lIGJ5dGUgYWZ0ZXIgbGFzdCBieXRlIG9mIFJBTSBv
cgorICogZXF1YWwgdG8gbGltaXQsIHdoaWNoZXZlciBpcyBsb3dlci4gIElmIG5vIFJBTSBleGlz
dHMgYmVsb3cgbGltaXQsIDAgaXMKKyAqIHJldHVybmVkLgorICovCitncnViX3VpbnQ2NF90Citn
cnViX21tYXBfZ2V0X2hpZ2hlc3QgKGdydWJfdWludDY0X3QgbGltaXQpCit7CisgIGFkZHJfbGlt
aXRfdCBhbCA9IHswLCBsaW1pdH07CisKKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGhpZ2hlc3RfaG9v
aywgJmFsKTsKKworICByZXR1cm4gYWwuYWRkcjsKK30KKwogI2RlZmluZSBDSFVOS19TSVpFCTB4
NDAwCiAKIHN0cnVjdCBiYWRyYW1fZW50cnkgewpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21l
bW9yeS5oIGIvaW5jbHVkZS9ncnViL21lbW9yeS5oCmluZGV4IDZkYTExNGExYi4uOGYyMmY3NTI1
IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvbWVtb3J5LmgKKysrIGIvaW5jbHVkZS9ncnViL21l
bW9yeS5oCkBAIC02OSw2ICs2OSw5IEBAIHZvaWQgKmdydWJfbW1hcF9tYWxpZ25fYW5kX3JlZ2lz
dGVyIChncnViX3VpbnQ2NF90IGFsaWduLCBncnViX3VpbnQ2NF90IHNpemUsCiAKIHZvaWQgZ3J1
Yl9tbWFwX2ZyZWVfYW5kX3VucmVnaXN0ZXIgKGludCBoYW5kbGUpOwogCitleHRlcm4gZ3J1Yl91
aW50NjRfdCBncnViX21tYXBfZ2V0X2xvd2VzdCAoZ3J1Yl91aW50NjRfdCBsaW1pdCk7CitleHRl
cm4gZ3J1Yl91aW50NjRfdCBncnViX21tYXBfZ2V0X2hpZ2hlc3QgKGdydWJfdWludDY0X3QgbGlt
aXQpOworCiAjaWZuZGVmIEdSVUJfTU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRQogCiBzdHJ1Y3Qg
Z3J1Yl9tbWFwX3JlZ2lvbgotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
