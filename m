Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB477C52D7B
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 00:31:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1se1v4-0003cL-JX; Tue, 13 Aug 2024 20:31:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se1uq-0003ba-Pd
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:31:05 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se1un-0000Ph-Hb
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:31:04 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4281faefea9so44972295e9.2
 for <grub-devel@gnu.org>; Tue, 13 Aug 2024 17:31:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723595459; x=1724200259; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ijiAdCFglx9g/hg4SWja6QfuBfxYK9/fedqg6WG+XyI=;
 b=BLXi5SMCVjKKWGQraG+aziHWcs+VMGjOnABpYhbgijh/mqpIosMBgJzdhUywv8d55h
 f/qDTvWu6ieFWju/Zyms26pqxVxQyZWC067saXaXi2fgUmLWhGAqAUf3b0J/3JHdH7Ip
 HaLGwYAjyZwe+SfIrB4Qd+7a5AtGFtsX4zlk5MgHf5MHXwyJzvbu05ogWFtUaR/4RF1u
 tiiz5wZfHQwhv8lD09wpbkLKs60usVMdbu4iqAdWzpj7i8JSc25OqDtyXMu9ls/sDr1w
 TDbJmDdDkCdmrqoAzuHjNdrDy72BcP66KWI+mqStZzTrlhua5cLzY4Li7KxqQP8cp7i0
 G+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723595459; x=1724200259;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ijiAdCFglx9g/hg4SWja6QfuBfxYK9/fedqg6WG+XyI=;
 b=K2v9aevkGSkp+RZtBfcwXqn13+y2t6dlONJ92Mmqw+IUzz9oDQ/7/aa1hiqko79F8A
 BSBStX32PRGBsauNm9k16jt27JieWSeJm8Ll9YQG751Sof4/Qs0wFedBiUzF8iwGdsqS
 uRow9PMUomPilK0B0GgKUQGt5mkXXvj/fAOwH1j4luo0dubGQ9CyEydeGDlGBWWVwjOZ
 JgvFOqMQ26mNQem3WpH9XiNAG5Zt3RDNLnn5SNbkiSGLKypYOrX8bmsgUGE3MJ0IOQBw
 qDo+TYBFy7lAHF+0o5WeVsP0oEbjSwbwT6buabZR24cFte3yQnyi8pP10t9Ut53GnEmb
 b88A==
X-Gm-Message-State: AOJu0Yx6xVkyCZkASDciHz00+/4Hui7OKdr8qqNiOdP/vamUnKh7PE2Y
 WHiuTMZTUE9ECGfrdtUB0bE694SjRMlkcYvcg4L7ExXTsk7BiduJK1USzle+0qX1se0EIspmQdt
 OmEymM52stoZBztt0KBFJp5WaPSfpNw==
X-Google-Smtp-Source: AGHT+IH2xCBt81/CELFKrd/n9PjCraykwoMFAgeDTDTDwVNdXzxuBGaN2hWQzfyegjjzTq37isUMTSGrep5GwvrCUbA=
X-Received: by 2002:a05:600c:3491:b0:426:6e9a:7a1c with SMTP id
 5b1f17b1804b1-429dd25f5eamr6432425e9.25.1723595459048; Tue, 13 Aug 2024
 17:30:59 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWdmAZfTEjwwFUHOwjoQGALc7Ju8yMgQ3Jab7ukTamPXkQ@mail.gmail.com>
In-Reply-To: <CAOCpoWdmAZfTEjwwFUHOwjoQGALc7Ju8yMgQ3Jab7ukTamPXkQ@mail.gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Tue, 13 Aug 2024 20:30:47 -0400
Message-ID: <CAOCpoWe0KfUMynTP_KDsWAMAQ=jEmOa0ZXcjrdL+GgVjZW79dg@mail.gmail.com>
Subject: [PATCH 2/3] disk/lvm: Remove unused cache_pool
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000012ce04061f99d791"
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000012ce04061f99d791
Content-Type: text/plain; charset="UTF-8"

cache_pool is never read or used, remove it

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 3d226fad5..17e225596 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -37,7 +37,6 @@ GRUB_MOD_LICENSE ("GPLv3+");
 struct ignored_feature_lv
 {
   struct grub_diskfilter_lv *lv;
-  char *cache_pool;
   char *origin;
   struct ignored_feature_lv *next;
 };
@@ -127,7 +126,6 @@ grub_lvm_free_ignored_feature_lvs (struct
ignored_feature_lv *ignored_feature_lv
     }
       grub_free (ignored_feature->lv);
       grub_free (ignored_feature->origin);
-      grub_free (ignored_feature->cache_pool);
       grub_free (ignored_feature);
     }
 }
@@ -858,28 +856,6 @@ grub_lvm_detect (grub_disk_t disk,

               skip_lv = 1;

-              p2 = grub_strstr (p, "cache_pool = \"");
-              if (!p2)
-            goto ignored_feature_lv_fail;
-
-              p2 = grub_strchr (p2, '"');
-              if (!p2)
-            goto ignored_feature_lv_fail;
-
-              p3 = ++p2;
-              if (p3 == mda_end)
-            goto ignored_feature_lv_fail;
-              p3 = grub_strchr (p3, '"');
-              if (!p3)
-            goto ignored_feature_lv_fail;
-
-              sz = p3 - p2;
-
-              ignored_feature->cache_pool = grub_malloc (sz + 1);
-              if (!ignored_feature->cache_pool)
-            goto ignored_feature_lv_fail;
-              grub_memcpy (ignored_feature->cache_pool, p2, sz);
-              ignored_feature->cache_pool[sz] = '\0';

               p2 = grub_strstr (p, "origin = \"");
               if (!p2)
@@ -912,7 +888,6 @@ grub_lvm_detect (grub_disk_t disk,
               if (ignored_feature)
             {
               grub_free (ignored_feature->origin);
-              grub_free (ignored_feature->cache_pool);
               if (ignored_feature->lv)
                 {
                   grub_free (ignored_feature->lv->fullname);
-- 
2.39.2

--00000000000012ce04061f99d791
Content-Type: application/x-patch; 
	name="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Disposition: attachment; 
	filename="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lzt47odf0>
X-Attachment-Id: f_lzt47odf0

RnJvbSAxNzUxNGExNDYyZDZjNjRlMTZlNmQ2NzEzM2IwNzU5YzA5NzQ2Y2JiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6MTU6MzcgLTA0MDAKU3ViamVjdDogW1BBVENI
IDIvM10gZGlzay9sdm06IFJlbW92ZSB1bnVzZWQgY2FjaGVfcG9vbAoKY2FjaGVfcG9vbCBpcyBu
ZXZlciByZWFkIG9yIHVzZWQsIHJlbW92ZSBpdAoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVu
ZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwg
MjUgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI1IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2sv
bHZtLmMKaW5kZXggM2QyMjZmYWQ1Li4xN2UyMjU1OTYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9k
aXNrL2x2bS5jCisrKyBiL2dydWItY29yZS9kaXNrL2x2bS5jCkBAIC0zNyw3ICszNyw2IEBAIEdS
VUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKIHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYKIHsK
ICAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHY7Ci0gIGNoYXIgKmNhY2hlX3Bvb2w7CiAg
IGNoYXIgKm9yaWdpbjsKICAgc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAqbmV4dDsKIH07CkBA
IC0xMjcsNyArMTI2LDYgQEAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVfbHZzIChzdHJ1
Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmVfbHYKIAl9CiAgICAgICBncnVi
X2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYpOwogICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2Zl
YXR1cmUtPm9yaWdpbik7Ci0gICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVf
cG9vbCk7CiAgICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZSk7CiAgICAgfQogfQpAQCAt
ODU4LDI4ICs4NTYsNiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAKIAkJ
ICAgICAgc2tpcF9sdiA9IDE7CiAKLQkJICAgICAgcDIgPSBncnViX3N0cnN0ciAocCwgImNhY2hl
X3Bvb2wgPSBcIiIpOwotCQkgICAgICBpZiAoIXAyKQotCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVf
bHZfZmFpbDsKLQotCQkgICAgICBwMiA9IGdydWJfc3RyY2hyIChwMiwgJyInKTsKLQkJICAgICAg
aWYgKCFwMikKLQkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7Ci0KLQkJICAgICAgcDMg
PSArK3AyOwotCQkgICAgICBpZiAocDMgPT0gbWRhX2VuZCkKLQkJCWdvdG8gaWdub3JlZF9mZWF0
dXJlX2x2X2ZhaWw7Ci0JCSAgICAgIHAzID0gZ3J1Yl9zdHJjaHIgKHAzLCAnIicpOwotCQkgICAg
ICBpZiAoIXAzKQotCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKLQotCQkgICAgICBz
eiA9IHAzIC0gcDI7Ci0KLQkJICAgICAgaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9wb29sID0gZ3J1
Yl9tYWxsb2MgKHN6ICsgMSk7Ci0JCSAgICAgIGlmICghaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9w
b29sKQotCQkJZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKLQkJICAgICAgZ3J1Yl9tZW1j
cHkgKGlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVfcG9vbCwgcDIsIHN6KTsKLQkJICAgICAgaWdub3Jl
ZF9mZWF0dXJlLT5jYWNoZV9wb29sW3N6XSA9ICdcMCc7CiAKIAkJICAgICAgcDIgPSBncnViX3N0
cnN0ciAocCwgIm9yaWdpbiA9IFwiIik7CiAJCSAgICAgIGlmICghcDIpCkBAIC05MTIsNyArODg4
LDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkgICAgICBpZiAoaWdu
b3JlZF9mZWF0dXJlKQogCQkJewogCQkJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+b3Jp
Z2luKTsKLQkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wpOwogCQkJ
ICBpZiAoaWdub3JlZF9mZWF0dXJlLT5sdikKIAkJCSAgICB7CiAJCQkgICAgICBncnViX2ZyZWUg
KGlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lKTsKLS0gCjIuMzkuMgoK
--00000000000012ce04061f99d791
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000012ce04061f99d791--

