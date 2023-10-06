Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D04A9E81E1B
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 17:12:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qooNG-0003LG-HT; Fri, 06 Oct 2023 13:12:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qooN1-0003KB-LJ
 for grub-devel@gnu.org; Fri, 06 Oct 2023 13:12:12 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qooMz-0001Ih-3G
 for grub-devel@gnu.org; Fri, 06 Oct 2023 13:12:11 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 95E23DCEB8F
 for <grub-devel@gnu.org>; Fri,  6 Oct 2023 20:12:06 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696612327; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=iGGHk1E2CPSUuPCP7Wlt/ukC/c6ZBAXdNFPgTptjKtE=;
 b=jXzsYsrAR9HO6andsImgJX6PProyXly3apnxjJtrQQ2SgegsCihqaUdMzwTEW4LDQW4AOK
 YZOg+J3QNQ3x33nuWq4WBy+vp74qOvPQZ0fg/3u2wM+S/2WHSCOR/+fm99fkYUkgDKTKHG
 PqbZE6gIgM2lPjdpTc0aNT/XGqxb+GnLtZzynZuLMaxveB5/31/Ehcf4hLH8S7ITzKokHP
 lJsIv6zhVjDzF5SYRpoj3YuxerrpQJ+Ks4zCcIASVoLvl7ihLu/fgb9uyxCNWGXMFmuXVz
 F7hdHQA5OTwyY+RvUUKMKFQpdNjqUGGZHEZH4+0joUEzTx3hJW2N/QZXcIKomg==
To: grub-devel@gnu.org
Subject: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
Date: Fri,  6 Oct 2023 20:10:13 +0300
Message-ID: <20231006171142.14846-3-iam@valdikss.org.ru>
In-Reply-To: <20231006171142.14846-1-iam@valdikss.org.ru>
References: <20231006171142.14846-1-iam@valdikss.org.ru>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
ID0gNjU1MzYuCgpBY2NvcmRpbmcgdG8gV2lraXBlZGlhIGFuZCBPU0RldiwgdGhlIHVwcGVyIHNh
ZmUgdmFsdWUgZm9yIExCQQpyZWFkIHVzaW5nIElCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGlzIDEy
NyBzZWN0b3JzIGR1ZSB0byB0aGUKbGltaXRhdGlvbnMgb2Ygc29tZSBCSU9TZXMuCkdSVUIgYWxy
ZWFkeSBlbmZvcmNlZCB0aGUgbGltaXQsIGJ1dCBpdCB3YXMgbm8tb3AgZHVlIHRvIG90aGVyCmNv
bnN0cmFpbnRzLiBUaGlzIHZhbHVlIGlzIGFsc28gdXNlZCBpbiBzeXNsaW51eC4KCkFzIHdlJ3Jl
IG5vdyByZWFkaW5nIHVwIHRvIDEyNyBzZWN0b3JzIG9mIDUxMiBieXRlcywgd2UgbmVlZCB0byBi
ZSBhYmxlCnRvIHN0b3JlIGluIHRoZSBjYWNoZSB1cCB0byA2NTAyNCBieXRlcy4gV2l0aG91dCB0
aGlzIGNoYW5nZSwgR1JVQgp3b3VsZG4ndCB0cnkgdG8gcmVhZCBtb3JlIHRoYW4gNjQgc2VjdG9y
cyBhdCBvbmNlCihldmVuIGlmIHRoZSBsb3dlciByZWFkaW5nIGxheWVyIGFsbG93cyBpdCkuCgpT
ZWU6IGh0dHBzOi8vZW4ud2lraXBlZGlhLm9yZy93aWtpL0lOVF8xM0gjSU5UXzEzaF9BSD00Mmg6
X0V4dGVuZGVkX1JlYWRfU2VjdG9yc19Gcm9tX0RyaXZlClNlZTogaHR0cHM6Ly93aWtpLm9zZGV2
Lm9yZy9EaXNrX2FjY2Vzc191c2luZ190aGVfQklPU18oSU5UXzEzaCkjTEJBX2luX0V4dGVuZGVk
X01vZGUKU2VlOiBodHRwczovL2dpdGh1Yi5jb20vcmhib290L2dydWIyL2Jsb2IvMTBmOGZmYzEz
MzU1MzIwOWVjMWRkYWFkYzZmNGE4YTI1ZDNkZWE0ZS9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jp
b3NkaXNrLmMjTDQzNApTZWU6IGh0dHBzOi8vZ2l0aHViLmNvbS9nZW5lQy9zeXNsaW51eC9ibG9i
LzVlNDI2NTMyMjEwYmI4MzBkMmQ3NDI2ZWI4ZDhjMTU0ZDlkZmNiYTYvY29yZS9mcy9kaXNraW9f
Ymlvcy5jI0wzNDkKClNpZ25lZC1vZmYtYnk6IFZhbGRpa1NTIDxpYW1AdmFsZGlrc3Mub3JnLnJ1
PgotLS0KIGluY2x1ZGUvZ3J1Yi9kaXNrLmggfCA2ICsrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
ZGlzay5oIGIvaW5jbHVkZS9ncnViL2Rpc2suaAppbmRleCBiZTAzMmE3MmMuLjYwOGRlYjAzNCAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Rpc2suaAorKysgYi9pbmNsdWRlL2dydWIvZGlzay5o
CkBAIC0xODQsMTQgKzE4NCwxNCBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2Rpc2tfbWVtYmVybGlz
dCAqZ3J1Yl9kaXNrX21lbWJlcmxpc3RfdDsKICNkZWZpbmUgR1JVQl9NRFJBSURfTUFYX0RJU0tT
CTQwOTYKIAogLyogVGhlIHNpemUgb2YgYSBkaXNrIGNhY2hlIGluIDUxMkIgdW5pdHMuIE11c3Qg
YmUgYXQgbGVhc3QgYXMgYmlnIGFzIHRoZQotICAgbGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9yIHNp
emUsIGN1cnJlbnRseSAxNksuICAqLwotI2RlZmluZSBHUlVCX0RJU0tfQ0FDSEVfQklUUwk2Cisg
ICBsYXJnZXN0IHN1cHBvcnRlZCBzZWN0b3Igc2l6ZSwgY3VycmVudGx5IDY0Sy4gICovCisjZGVm
aW5lIEdSVUJfRElTS19DQUNIRV9CSVRTCTcKICNkZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX1NJWkUJ
KDEgPDwgR1JVQl9ESVNLX0NBQ0hFX0JJVFMpCiAKICNkZWZpbmUgR1JVQl9ESVNLX01BWF9NQVhf
QUdHTE9NRVJBVEUgKCgxIDw8ICgzMCAtIEdSVUJfRElTS19DQUNIRV9CSVRTIC0gR1JVQl9ESVNL
X1NFQ1RPUl9CSVRTKSkgLSAxKQogCiAvKiBNYXhpbXVtIG51bWJlciBvZiBzZWN0b3JzIHRvIHJl
YWQgaW4gTEJBIG1vZGUgYXQgb25jZSAqLwotI2RlZmluZSBHUlVCX0RJU0tfTUFYX0xCQV9TRUNU
T1JTIDYzCisjZGVmaW5lIEdSVUJfRElTS19NQVhfTEJBX1NFQ1RPUlMgMTI3CiAKIC8qIFJldHVy
biB2YWx1ZSBvZiBncnViX2Rpc2tfbmF0aXZlX3NlY3RvcnMoKSBpbiBjYXNlIGRpc2sgc2l6ZSBp
cyB1bmtub3duLiAqLwogI2RlZmluZSBHUlVCX0RJU0tfU0laRV9VTktOT1dOCSAweGZmZmZmZmZm
ZmZmZmZmZmZVTEwKLS0gCjIuNDEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
