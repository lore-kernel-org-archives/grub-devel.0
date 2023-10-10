Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 017C2CD8CAE
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:30:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqHUL-0006FD-5P; Tue, 10 Oct 2023 14:29:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHUJ-0006Eg-7a
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:29:47 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHU8-00028D-3J
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:29:46 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 82590DE3957
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 21:29:32 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696962572; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=ZDb85AEMOhVVyolxNTjkJfuiY2QHNWsOCnl00utdcio=;
 b=w33hu57emOJBfGJzeHbZvDOAyZyjYzdV749evelmb4D5WvT8SDmA/1uQzvuVbiflJ+NfQA
 NZnWnOJmGF58AbG+U+BX/2pQcP20Tuaf9ybq/2qGUmvmYKRyM8g2TiqDCcQ/ggibnlRhJl
 Xldj2voMDkeF8u9J9CilAPfZ1YD5qz+NWsKx/g9GC/Jr0mBJ8Z3/sSPnjI6s4UfbmZ7v0T
 9zBTumF98W+xFhzvh/0cPF1A2j1/bdYALDo6+QRQNI29xJ/7UQoTaD9XGPwIxmDXGLRFAC
 AnXycntK2G9luhoqF3GJah/Z7VnI4gCJ8CUVuagQ1tayg3D+ULsIpd3631BZ/A==
To: grub-devel@gnu.org
Subject: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
Date: Tue, 10 Oct 2023 21:28:45 +0300
Message-ID: <20231010182906.18846-3-iam@valdikss.org.ru>
In-Reply-To: <20231010182906.18846-1-iam@valdikss.org.ru>
References: <20231010182906.18846-1-iam@valdikss.org.ru>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=2a02:e00:ffe7:c::2;
 envelope-from=iam@valdikss.org.ru; helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW5jcmVhc2UgdGhlIHZhbHVlIGZyb20gNjMgdG8gc3BlZWQgdXAgcmVhZGluZyBwcm9jZXNzLgoK
VGhpcyBjb21taXQgaW5jcmVhc2VzIHR3byBsaW1pdHM6IHRoZSBsb3ctbGV2ZWwgaW50IDEzaCBy
ZWFkaW5nIGNvZGUKYW5kIGEgaGlnaC1sZXZlbCByZWFkaW5nIGNvZGUgd2l0aCBkaXNrIGNhY2hl
LgpUaGUgZGlzayBjYWNoZSBpbXBvc2VzIGFuIG92ZXJhbGwgbGltaXRhdGlvbiBvZiBhIGhpZ2hl
ci1sYXllciByZWFkaW5nCmNvZGUuIFRoZSBvcmlnaW5hbCBjb21tZW50IHJlZ2FyZGluZyAxNksg
aXMgaW5jb3JyZWN0LCBpdCB3YXMKNTEyPDw2ID0gMzI3NjgsIGFuZCBub3cgaXQgaXMgNTEyPDw3
ID0gNjU1MzYuCgpBY2NvcmRpbmcgdG8gW1dpa2lwZWRpYV1bMV0gYW5kIFtPU0Rldl1bMl0sIHRo
ZSB1cHBlciBzYWZlIHZhbHVlIGZvciBMQkEKcmVhZCB1c2luZyBJQk0vTVMgSU5UMTMgRXh0ZW5z
aW9ucyBpcyAxMjcgc2VjdG9ycyBkdWUgdG8gdGhlCmxpbWl0YXRpb25zIG9mIHNvbWUgQklPU2Vz
LgpHUlVCIFthbHJlYWR5IGVuZm9yY2VkXVszXSB0aGUgbGltaXQsIGJ1dCBpdCB3YXMgbm8tb3Ag
ZHVlIHRvIG90aGVyCmNvbnN0cmFpbnRzLiBUaGlzIHZhbHVlIGlzIGFsc28gdXNlZCBpbiBbc3lz
bGludXhdWzRdLgoKQXMgd2UncmUgbm93IHJlYWRpbmcgdXAgdG8gMTI3IHNlY3RvcnMgb2YgNTEy
IGJ5dGVzLCB3ZSBuZWVkIHRvIGJlIGFibGUKdG8gc3RvcmUgaW4gdGhlIGNhY2hlIHVwIHRvIDY1
MDI0IGJ5dGVzLiBXaXRob3V0IHRoaXMgY2hhbmdlLCBHUlVCCndvdWxkbid0IHRyeSB0byByZWFk
IG1vcmUgdGhhbiA2NCBzZWN0b3JzIGF0IG9uY2UKKGV2ZW4gaWYgdGhlIGxvd2VyIHJlYWRpbmcg
bGF5ZXIgYWxsb3dzIGl0KS4KClsxXTogaHR0cHM6Ly9lbi53aWtpcGVkaWEub3JnL3dpa2kvSU5U
XzEzSCNJTlRfMTNoX0FIPTQyaDpfRXh0ZW5kZWRfUmVhZF9TZWN0b3JzX0Zyb21fRHJpdmUKWzJd
OiBodHRwczovL3dpa2kub3NkZXYub3JnL0Rpc2tfYWNjZXNzX3VzaW5nX3RoZV9CSU9TXyhJTlRf
MTNoKSNMQkFfaW5fRXh0ZW5kZWRfTW9kZQpbM106IGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5v
cmcvY2dpdC9ncnViLmdpdC90cmVlL2dydWItY29yZS9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYz9o
PWdydWItMi4xMi1yYzEjbjQzMApbNF06IGh0dHBzOi8vcmVwby5vci5jei9zeXNsaW51eC5naXQv
YmxvYi9yZWZzL3RhZ3Mvc3lzbGludXgtNi4wMzovY29yZS9mcy9kaXNraW9fYmlvcy5jI2wzNDkK
ClNpZ25lZC1vZmYtYnk6IFZhbGRpa1NTIDxpYW1AdmFsZGlrc3Mub3JnLnJ1PgotLS0KIGluY2x1
ZGUvZ3J1Yi9kaXNrLmggfCA2ICsrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGlzay5oIGIvaW5j
bHVkZS9ncnViL2Rpc2suaAppbmRleCBiZTAzMmE3MmMuLjYwOGRlYjAzNCAxMDA2NDQKLS0tIGEv
aW5jbHVkZS9ncnViL2Rpc2suaAorKysgYi9pbmNsdWRlL2dydWIvZGlzay5oCkBAIC0xODQsMTQg
KzE4NCwxNCBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2Rpc2tfbWVtYmVybGlzdCAqZ3J1Yl9kaXNr
X21lbWJlcmxpc3RfdDsKICNkZWZpbmUgR1JVQl9NRFJBSURfTUFYX0RJU0tTCTQwOTYKIAogLyog
VGhlIHNpemUgb2YgYSBkaXNrIGNhY2hlIGluIDUxMkIgdW5pdHMuIE11c3QgYmUgYXQgbGVhc3Qg
YXMgYmlnIGFzIHRoZQotICAgbGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9yIHNpemUsIGN1cnJlbnRs
eSAxNksuICAqLwotI2RlZmluZSBHUlVCX0RJU0tfQ0FDSEVfQklUUwk2CisgICBsYXJnZXN0IHN1
cHBvcnRlZCBzZWN0b3Igc2l6ZSwgY3VycmVudGx5IDY0Sy4gICovCisjZGVmaW5lIEdSVUJfRElT
S19DQUNIRV9CSVRTCTcKICNkZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX1NJWkUJKDEgPDwgR1JVQl9E
SVNLX0NBQ0hFX0JJVFMpCiAKICNkZWZpbmUgR1JVQl9ESVNLX01BWF9NQVhfQUdHTE9NRVJBVEUg
KCgxIDw8ICgzMCAtIEdSVUJfRElTS19DQUNIRV9CSVRTIC0gR1JVQl9ESVNLX1NFQ1RPUl9CSVRT
KSkgLSAxKQogCiAvKiBNYXhpbXVtIG51bWJlciBvZiBzZWN0b3JzIHRvIHJlYWQgaW4gTEJBIG1v
ZGUgYXQgb25jZSAqLwotI2RlZmluZSBHUlVCX0RJU0tfTUFYX0xCQV9TRUNUT1JTIDYzCisjZGVm
aW5lIEdSVUJfRElTS19NQVhfTEJBX1NFQ1RPUlMgMTI3CiAKIC8qIFJldHVybiB2YWx1ZSBvZiBn
cnViX2Rpc2tfbmF0aXZlX3NlY3RvcnMoKSBpbiBjYXNlIGRpc2sgc2l6ZSBpcyB1bmtub3duLiAq
LwogI2RlZmluZSBHUlVCX0RJU0tfU0laRV9VTktOT1dOCSAweGZmZmZmZmZmZmZmZmZmZmZVTEwK
LS0gCjIuNDEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
