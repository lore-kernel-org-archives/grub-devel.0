Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C238E7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 05:53:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN41y-0000sA-Ud; Mon, 16 Dec 2024 00:52:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lrh2000@pku.edu.cn>)
 id 1tN2jP-0003XV-Pg
 for grub-devel@gnu.org; Sun, 15 Dec 2024 23:29:19 -0500
Received: from mx16.pku.edu.cn ([162.105.129.179] helo=pku.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lrh2000@pku.edu.cn>) id 1tN2jJ-0001yg-4D
 for grub-devel@gnu.org; Sun, 15 Dec 2024 23:29:19 -0500
Received: from pku.edu.cn (unknown [212.64.13.188])
 by mtasvr (Coremail) with SMTP id _____7DwH_SKrF9nHXU_AA--.56492S3;
 Mon, 16 Dec 2024 12:28:59 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pku.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:Content-Transfer-Encoding; bh=v3p77O+Z/I
 +YJEavrPiMO70HtFEcOzw6N/KLzSY/RK8=; b=YE0Kg3JcVc5ghcEIiv65oSeKvy
 QGiAUj1niYLH5scHW/8upBsu+AKFhFeDXW21zsAjhHITYdz6YEqC7VR8n6EwVydJ
 spOCbDxIt+Oj+TvI2kt84PONTJxZJNx0FzbMDRmAzOZ05oTHc1sDAQxclO8J7kuJ
 btghvoOr/ANHrT64I=
Received: from localhost.localdomain (unknown [212.64.13.188])
 by front02 (Coremail) with SMTP id 54FpogBngqiErF9nG6svAA--.26919S2;
 Mon, 16 Dec 2024 12:28:57 +0800 (CST)
From: Ruihan Li <lrh2000@pku.edu.cn>
To: grub-devel@gnu.org, Mate Kukri <mate.kukri@canonical.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Cc: Ruihan Li <lrh2000@pku.edu.cn>
Subject: [PATCH] Reset grub_mm_add_region_fn after exiting EFI services
Date: Mon, 16 Dec 2024 12:26:58 +0800
Message-ID: <20241216042708.749547-2-lrh2000@pku.edu.cn>
X-Mailer: git-send-email 2.47.1
MIME-Version: 1.0
X-CM-TRANSID: 54FpogBngqiErF9nG6svAA--.26919S2
X-CM-SenderInfo: yssqiiarrvmko6sn3hxhgxhubq/1tbiAgENBWdfE4kG4AABsO
X-CM-DELIVERINFO: =?B?Fwj3ZqaAH6dYjNjDbLdWX9VB7ttaQFyXTaecYZzOeDisy/krtsX5TsLkpeAzENeCPc
 0+BEJBtd8zlDItI6NJdoFBKXMkGpsiKPh7TAbDOxreT9kj2iWNcFm4TFeopjxHDVV/mvBY
 a6c6/KiALHhPDRiNeB6tJsnqFgWCaTOYbIcdG8VwWto71l6Z6dhYxxGuIrMH9w==
X-Coremail-Antispam: 1Uk129KBj93XoWxXr48Kw4DKF1Dtw43XFyktFc_yoW5Zw1Dpr
 48Gr1UKr48tr17Ar18Jw17JrWUZr1UuFyUJF1UAr17Gr13Ar1UJr15tF1ktryDAr48JF1Y
 vry8Jw10qrn8JagCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUU9014x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJV
 Cq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl84x0c7CEw4AK67xGY2AK021l84AC
 jcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM2
 8EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVWxJr0_GcWl
 nxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa02
 0Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4l
 Yx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrw
 ACjI8F5VA0II8E6IAqYI8I648v4I1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
 Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
 AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
 cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
 IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
 vjDU0xZFpf9x0JUq-erUUUUU=
Received-SPF: pass client-ip=162.105.129.179; envelope-from=lrh2000@pku.edu.cn;
 helo=pku.edu.cn
X-Spam_score_int: -32
X-Spam_score: -3.3
X-Spam_bar: ---
X-Spam_report: (-3.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-1.168, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 16 Dec 2024 00:52:30 -0500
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

Q3VycmVudGx5LCBFRkkgc2VydmljZXMgY2FuIGJlIHVzZWQgYWZ0ZXIgdGhleSBhcmUgZXhpdGVk
IGJlY2F1c2Ugd2UKYWxsb2NhdGUgbWVtb3J5IGFmdGVyIGV4aXRpbmcgRUZJIHNlcnZpY2VzLgoK
QW4gZXhhbXBsZSBjYWxsIHN0YWNrIGlzOgoKICBncnViX211bHRpYm9vdF9ib290CiAgICBncnVi
X211bHRpYm9vdDJfbWFrZV9tYmkKICAgICAgZ3J1Yl9lZmlfZmluaXNoX2Jvb3Rfc2VydmljZXMK
ICAgICAgICBiLT5leGl0X2Jvb3Rfc2VydmljZXMKICAgIG5vcm1hbF9ib290CiAgICAgIGdydWJf
cmVsb2NhdG9yMzJfYm9vdAogICAgICAgIGdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5rX2FsaWdu
X3NhZmUKICAgICAgICAgIGdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5rX2FsaWduCiAgICAgICAg
ICAgIGdydWJfbWFsbG9jCiAgICAgICAgICAgICAgZ3J1Yl9tZW1hbGlnbgogICAgICAgICAgICAg
ICAgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuCiAgICAgICAgICAgICAgICBbPSBncnViX2VmaV9tbV9h
ZGRfcmVnaW9uc10KICAgICAgICAgICAgICAgICAgZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2Vz
CiAgICAgICAgICAgICAgICAgICAgZ3J1Yl9lZmlfYWxsb2NhdGVfcGFnZXNfcmVhbAogICAgICAg
ICAgICAgICAgICAgICAgYi0+YWxsb2NhdGVfcGFnZXMKClRoaXMgY2FuIGxlYWQgdG8gY29uZnVz
aW5nIGVycm9ycy4gQWZ0ZXIgZXhpdGluZyBFRkkgc2VydmljZXMsCmItPmFsbG9jYXRlX3BhZ2Vz
IG1heSBwb2ludCB0byB0aGUgTlVMTCBhZGRyZXNzLCByZXN1bHRpbmcgaW4gc29tZXRoaW5nCmxp
a2U6CgohISEhIFg2NCBFeGNlcHRpb24gVHlwZSAtIDAxKCNEQiAtIERlYnVnKSAgQ1BVIEFwaWMg
SUQgLSAwMDAwMDAwMCAhISEhClJJUCAgLSAwMDAwMDAwMDAwMDAyMDFGLCBDUyAgLSAwMDAwMDAw
MDAwMDAwMDM4LCBSRkxBR1MgLSAwMDAwMDAwMDAwMjAwMDAyClJBWCAgLSAwMDAwMDAwMDdGOUVF
MDEwLCBSQ1ggLSAwMDAwMDAwMDAwMDAwMDAxLCBSRFggLSAwMDAwMDAwMDAwMDAwMDAyClJCWCAg
LSAwMDAwMDAwMDAwMDAwMDA2LCBSU1AgLSAwMDAwMDAwMDAwMUNGQkVDLCBSQlAgLSAwMDAwMDAw
MDAwMDAwMDAwClJTSSAgLSAwMDAwMDAwMDAwMDAwMDAwLCBSREkgLSAwMDAwMDAwMEZGRkZGRkZG
ClI4ICAgLSAwMDAwMDAwMDAwMDAwMDA2LCBSOSAgLSAwMDAwMDAwMDdGRURGRkI4LCBSMTAgLSAw
MDAwMDAwMDAwMDAwMDAwClIxMSAgLSAwMDAwMDAwMDAwMDAwNDc1LCBSMTIgLSAwMDAwMDAwMDAw
MDAwMDAxLCBSMTMgLSAwMDAwMDAwMDAwMDAwMDAyClIxNCAgLSAwMDAwMDAwMEZGRkZGRkZGLCBS
MTUgLSAwMDAwMDAwMDdFNDMyQzA4CkRTICAgLSAwMDAwMDAwMDAwMDAwMDMwLCBFUyAgLSAwMDAw
MDAwMDAwMDAwMDMwLCBGUyAgLSAwMDAwMDAwMDAwMDAwMDMwCkdTICAgLSAwMDAwMDAwMDAwMDAw
MDMwLCBTUyAgLSAwMDAwMDAwMDAwMDAwMDMwCkNSMCAgLSAwMDAwMDAwMDgwMDEwMDMzLCBDUjIg
LSAwMDAwMDAwMDAwMDAwMDAwLCBDUjMgLSAwMDAwMDAwMDdGQzAxMDAwCkNSNCAgLSAwMDAwMDAw
MDAwMDAwNjY4LCBDUjggLSAwMDAwMDAwMDAwMDAwMDAwCkRSMCAgLSAwMDAwMDAwMDAwMDAwMDAw
LCBEUjEgLSAwMDAwMDAwMDAwMDAwMDAwLCBEUjIgLSAwMDAwMDAwMDAwMDAwMDAwCkRSMyAgLSAw
MDAwMDAwMDAwMDAwMDAwLCBEUjYgLSAwMDAwMDAwMEZGRkYwRkYwLCBEUjcgLSAwMDAwMDAwMDAw
MDAwNDAwCkdEVFIgLSAwMDAwMDAwMDdGOURFMDAwIDAwMDAwMDAwMDAwMDAwNDcsIExEVFIgLSAw
MDAwMDAwMDAwMDAwMDAwCklEVFIgLSAwMDAwMDAwMDdGNDcwMDE4IDAwMDAwMDAwMDAwMDBGRkYs
ICAgVFIgLSAwMDAwMDAwMDAwMDAwMDAwCkZYU0FWRV9TVEFURSAtIDAwMDAwMDAwMDAxQ0Y4NDAK
CklkZWFsbHksIHdlIHdvdWxkIGxpa2UgdG8gYXZvaWQgYWxsIG1lbW9yeSBhbGxvY2F0aW9ucyBh
ZnRlciBleGl0aW5nIEVGSQpzZXJ2aWNlcyBhbHRvZ2V0aGVyLCBidXQgdGhhdCByZXF1aXJlcyBz
aWduaWZpY2FudCBjb2RlIGNoYW5nZXMuIFRoaXMKcGF0Y2ggc3VnZ2VzdHMgYSBzaW1wbGUgd29y
a2Fyb3VuZCB0aGF0IHJlc2V0cyBncnViX21tX2FkZF9yZWdpb25fZm4KYWZ0ZXIgZXhpdGluZyBF
Rkkgc2VydmljZXMsIHNvOgoKIC0gTWVtb3J5IGFsbG9jYXRpb25zIGFmdGVyIGV4aXRpbmcgRUZJ
IHNlcnZpY2VzIGhhdmUgYSBiZXR0ZXIgY2hhbmNlIG9mCiAgIHN1Y2Nlc3MgYmVjYXVzZSBncnVi
X21lbWFsaWduIHdpbGwgdHJ5IHRvIHJlY2xhaW0gdGhlIGRpc2sgY2FjaGUgaWYKICAgaXQgc2Vl
cyBhIE5VTEwgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuLgoKIC0gQXQgd29yc3QsIGl0IHdpbGwgZmFp
bCB0byBhbGxvY2F0ZSBtZW1vcnkgYWZ0ZXIgZXhpdGluZyBFRkkgc2VydmljZXMsCiAgIGJ1dCBp
dCB3aWxsIGV4cGxpY2l0bHkgdGVsbCB1c2VycyB0aGF0IGl0J3Mgb3V0IG9mIG1lbW9yeSwgd2hp
Y2ggaXMKICAgc3RpbGwgbXVjaCBiZXR0ZXIgdGhhbiB0aGUgY3VycmVudCBzaXR1YXRpb24gd2hl
cmUgaXQgZmFpbHMgaW4gYQogICBmYWlybHkgcmFuZG9tIHdheSBhbmQgdHJpZ2dlcnMgYSBDUFUg
ZXhjZXB0aW9uLgoKU2lnbmVkLW9mZi1ieTogUnVpaGFuIExpIDxscmgyMDAwQHBrdS5lZHUuY24+
Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgfCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQs
IDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5jIGIv
Z3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKaW5kZXggYmM5N2VjZDQ3Li4xNWMzNWUwY2UgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9t
bS5jCkBAIC0yOTcsNiArMjk3LDEyIEBAIGdydWJfZWZpX2ZpbmlzaF9ib290X3NlcnZpY2VzIChn
cnViX2VmaV91aW50bl90ICpvdXRidWZfc2l6ZSwgdm9pZCAqb3V0YnVmLAogICBpZiAoZWZpX2Rl
c2NfdmVyc2lvbikKICAgICAqZWZpX2Rlc2NfdmVyc2lvbiA9IGZpbmlzaF9kZXNjX3ZlcnNpb247
CiAKKyAgLyoKKyAgICogV2UgY2Fubm90IHJlcXVlc3QgbmV3IG1lbW9yeSByZWdpb25zIGZyb20g
dGhlIEVGSSBzZXJ2aWNlcyBhbnltb3JlLgorICAgKiBGSVhNRTogQ2FuIHdlIGNvbXBsZXRlbHkg
YXZvaWQgbWVtb3J5IGFsbG9jYXRpb25zIGFmdGVyIHRoaXM/CisgICAqLworICBncnViX21tX2Fk
ZF9yZWdpb25fZm4gPSBOVUxMOworCiAjaWYgZGVmaW5lZCAoX19pMzg2X18pIHx8IGRlZmluZWQg
KF9feDg2XzY0X18pCiAgIGlmIChpc19hcHBsZSkKICAgICBzdG9wX2Jyb2FkY29tICgpOwotLSAK
Mi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
