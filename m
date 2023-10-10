Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95693CD8CAC
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:30:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqHUD-0005xj-Ow; Tue, 10 Oct 2023 14:29:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHUC-0005wB-EQ
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:29:40 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHU7-00027y-Ow
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:29:40 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1D5F7DE3956
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 21:29:30 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696962571; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=K66fUzNeus5Q6HjuQPOnHWipTSyvwuTmq6E3nXUzrQ8=;
 b=1oSwUiP0UK9RYz11IRitDxvLZcwmuqsYc9Dq45TorK+0J0leaYtpDhD9AtUcOsSBct5Fm0
 gWkLc8AuKYCqG7BY4/gk2MIdn0vtx5pAymracB7PSQSy4KiJVRBlbbC5zvkuJPOVPS+3c0
 I5SxcjTKXWh42ozj71OEQInSouGejZrY/RfueCShuW1kTuJqzAV2F7dKcusZNS+SA0Jqxu
 mUWfPB8UUBTRSnN7mwRYeFl9942tjv1cgemcTkDNmKqSbwX5TPlYnPSu3iQhnoXPy/T7Hg
 50SQOwcsjvSY4anMjzg6U+J6TRobJKFos76LzqOJghVaBlxKdiHDawRwQS7Y/A==
To: grub-devel@gnu.org
Subject: [PATCH v3 1/2] disk: read up to 63 sectors in LBA mode
Date: Tue, 10 Oct 2023 21:28:44 +0300
Message-ID: <20231010182906.18846-2-iam@valdikss.org.ru>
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

Q3VycmVudCBjb2RlIGltcG9zZSBsaW1pdGF0aW9ucyBvbiB0aGUgYW1vdW50IG9mIHNlY3RvcnMg
cmVhZAppbiBhIHNpbmdsZSBjYWxsIGFjY29yZGluZyB0byBDSFMgbGF5b3V0IG9mIHRoZSBkaXNr
LCBldmVuIGluIExCQQpyZWFkIG1vZGUuCgpUaGVyZSdzIG5vIG5lZWQgdG8gb2JleSBDSFMgbGF5
b3V0IHJlc3RyaWN0aW9ucyBmb3IgTEJBIHJlYWRzCm9uIExCQSBkaXNrcywgaXQgb25seSBzbG93
cyBkb3duIGJvb3RpbmcgcHJvY2Vzcy4KClNlZTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1
Yi1kZXZlbC9kNDJhMTFmYS0yYTU5LWI1ZTctMDhiMS1kMmM2MDQ0NGJiOTlAdmFsZGlrc3Mub3Jn
LnJ1LwoKU2lnbmVkLW9mZi1ieTogVmFsZGlrU1MgPGlhbUB2YWxkaWtzcy5vcmcucnU+Ci0tLQog
Z3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jIHwgNSArKysrLQogaW5jbHVkZS9ncnVi
L2Rpc2suaCAgICAgICAgICAgICAgIHwgMyArKysKIDIgZmlsZXMgY2hhbmdlZCwgNyBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9w
Yy9iaW9zZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jCmluZGV4IGY5
MzYyZDE3Yy4uMWQ2Nzg4OTUwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jp
b3NkaXNrLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jCkBAIC00NzEs
NyArNDcxLDcgQEAgZ3J1Yl9iaW9zZGlza19ydyAoaW50IGNtZCwgZ3J1Yl9kaXNrX3QgZGlzaywK
ICAgICAgIHN0cnVjdCBncnViX2Jpb3NkaXNrX2RhcCAqZGFwOwogCiAgICAgICBkYXAgPSAoc3Ry
dWN0IGdydWJfYmlvc2Rpc2tfZGFwICopIChHUlVCX01FTU9SWV9NQUNISU5FX1NDUkFUQ0hfQURE
UgotCQkJCQkgICsgKGRhdGEtPnNlY3RvcnMKKwkJCQkJICArIChHUlVCX0RJU0tfTUFYX0xCQV9T
RUNUT1JTCiAJCQkJCSAgICAgPDwgZGlzay0+bG9nX3NlY3Rvcl9zaXplKSk7CiAgICAgICBkYXAt
Pmxlbmd0aCA9IHNpemVvZiAoKmRhcCk7CiAgICAgICBkYXAtPnJlc2VydmVkID0gMDsKQEAgLTU2
MSw2ICs1NjEsOSBAQCBnZXRfc2FmZV9zZWN0b3JzIChncnViX2Rpc2tfdCBkaXNrLCBncnViX2Rp
c2tfYWRkcl90IHNlY3RvcikKICAgc3RydWN0IGdydWJfYmlvc2Rpc2tfZGF0YSAqZGF0YSA9IGRp
c2stPmRhdGE7CiAgIGdydWJfdWludDMyX3Qgc2VjdG9ycyA9IGRhdGEtPnNlY3RvcnM7CiAKKyAg
aWYgKGRhdGEtPmZsYWdzICYgR1JVQl9CSU9TRElTS19GTEFHX0xCQSkKKyAgICBzZWN0b3JzID0g
R1JVQl9ESVNLX01BWF9MQkFfU0VDVE9SUzsKKwogICAvKiBPRkZTRVQgPSBTRUNUT1IgJSBTRUNU
T1JTICovCiAgIGdydWJfZGl2bW9kNjQgKHNlY3Rvciwgc2VjdG9ycywgJm9mZnNldCk7CiAKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kaXNrLmggYi9pbmNsdWRlL2dydWIvZGlzay5oCmluZGV4
IGE0YjVkMTNmMy4uYmUwMzJhNzJjIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZGlzay5oCisr
KyBiL2luY2x1ZGUvZ3J1Yi9kaXNrLmgKQEAgLTE5MCw2ICsxOTAsOSBAQCB0eXBlZGVmIHN0cnVj
dCBncnViX2Rpc2tfbWVtYmVybGlzdCAqZ3J1Yl9kaXNrX21lbWJlcmxpc3RfdDsKIAogI2RlZmlu
ZSBHUlVCX0RJU0tfTUFYX01BWF9BR0dMT01FUkFURSAoKDEgPDwgKDMwIC0gR1JVQl9ESVNLX0NB
Q0hFX0JJVFMgLSBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpKSAtIDEpCiAKKy8qIE1heGltdW0gbnVt
YmVyIG9mIHNlY3RvcnMgdG8gcmVhZCBpbiBMQkEgbW9kZSBhdCBvbmNlICovCisjZGVmaW5lIEdS
VUJfRElTS19NQVhfTEJBX1NFQ1RPUlMgNjMKKwogLyogUmV0dXJuIHZhbHVlIG9mIGdydWJfZGlz
a19uYXRpdmVfc2VjdG9ycygpIGluIGNhc2UgZGlzayBzaXplIGlzIHVua25vd24uICovCiAjZGVm
aW5lIEdSVUJfRElTS19TSVpFX1VOS05PV04JIDB4ZmZmZmZmZmZmZmZmZmZmZlVMTAogCi0tIAoy
LjQxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
