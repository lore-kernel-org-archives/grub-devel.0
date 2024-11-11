Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1070DD3ABEA
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 18:33:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAZEE-0005hS-JO; Mon, 11 Nov 2024 13:33:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZEC-0005fu-Vy
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:33 -0500
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZEB-0007yw-AN
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:32 -0500
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-539f6e1f756so5198553e87.0
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 10:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1731350010; x=1731954810; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=0x5phtw0vwePM6zaqFbuLDODzKt7ngC3Y3fDb4Gz/nc=;
 b=lAyvFNxOH8iHT1wRuQS4n1SslPWm35OSKDO4avi9i2HdemFafL+c3E44cmH7YGhdt5
 744whvyjC77k9ZPeVUXgNE8LIktBS7NFe2fQEVDrao/Tfw2JnIJVLdmnJJeBxXNUPcEM
 fvSdBOMNYCdV0VhKUbc+nkMTqGmNGemnYx+c7e7z5rJq/bf8UAZAS0tNkr0aBb5vm3jB
 h/EBD+khvQ7hsUPkdVIrt/dAdf/DiW0DmRT9WvjqBelo8YN9RRB7q4OazNvb31f1311K
 whqZZ/TJD1KS6mI9Ep2GgiVwVqFL8DayuFxicNusfQOEh77NRZteur5+8WdCvEgTuQhu
 B56w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731350010; x=1731954810;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=0x5phtw0vwePM6zaqFbuLDODzKt7ngC3Y3fDb4Gz/nc=;
 b=OI8NQzVT2x0fxtQUobEghRkmgA81944Cf6vXVNLCAAmytHdedgsSpFwX2oz+a/OE6J
 PlIfIsq2D3TgqljWOJZjMpBI5eCEKcGMFKYICY1SEYJruLD2AS/zmdbZg5TPesVH4P7L
 sNYkqIHcnWyvCsegmC22AoYyfcCDO1GoWiJUyMuP2aO1rJ+zEovc2BLt3BfeaITltFBU
 bkQZGI2mFlXcwZ45mpKWVWStX9bpxtq6ctkAbCAnfZXXIx/Qeb324J493LOBSA/2Zx3P
 ehttQxlJin0wtS9L7LSEhFlkp3sL3wS6r0F00ORwTpFBppjDa03McIMtunWFQQqAxuES
 AwbA==
X-Forwarded-Encrypted: i=1;
 AJvYcCX1AFC6qmtf2Q6c7DoDi7O9R/2dTcUvQ9httTj0x6xRPPFb0qEgJzdbhnqg7eEkUjDXBGPV/kqjwEwj@gnu.org
X-Gm-Message-State: AOJu0YzUwmFU3oYFvWiOFuD8O2i1uh7V8WFDMlgFYeUQY+mfdR6Z/ctn
 tC37/ROetomu/Ty3aTgrX34hqPdujhVi8RXz8BsN8s58GYSsYbeJfoJcKCeuEepJqxdJZxlRo0c
 DoWsyjwlYeLZW3RhqtRv8sSgYNWcpvQcP
X-Google-Smtp-Source: AGHT+IFEMhSM3Y5931WqHmu8DBOuKyPvSUCtUwHofPq58VwPlSRuTbajhFELAG5df4yBQVU4V8v5FrITggbwQYlHudE=
X-Received: by 2002:a05:6512:1042:b0:539:e60a:6dd0 with SMTP id
 2adb3069b0e04-53d862f8170mr6537619e87.51.1731350009441; Mon, 11 Nov 2024
 10:33:29 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 11 Nov 2024 13:33:18 -0500
Message-ID: <CAOCpoWdvSJ8MmLq41Q_JjMv8c-3b9N5D8kNVk5s1n+om3gvQbA@mail.gmail.com>
Subject: [PATCH 2/4 v11] disk/lvm: Remove unused cache_pool
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000004c3a9d0626a756d8"
Received-SPF: pass client-ip=2a00:1450:4864:20::133;
 envelope-from=simonpatp@gmail.com; helo=mail-lf1-x133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000004c3a9d0626a756d8
Content-Type: text/plain; charset="UTF-8"

cache_pool is never read or used, remove it

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 36023279f..286132d74 100644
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
@@ -844,28 +842,6 @@ grub_lvm_detect (grub_disk_t disk,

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
@@ -898,7 +874,6 @@ grub_lvm_detect (grub_disk_t disk,
               if (ignored_feature)
             {
               grub_free (ignored_feature->origin);
-              grub_free (ignored_feature->cache_pool);
               if (ignored_feature->lv)
                 {
                   grub_free (ignored_feature->lv->fullname);
-- 
2.39.5

--0000000000004c3a9d0626a756d8
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Disposition: attachment; 
	filename="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m3dcz3kx0>
X-Attachment-Id: f_m3dcz3kx0

RnJvbSBkYjkxYTJhMmE1NjVkYzRjYjFkOWU5MDIyMWRmM2VlMjFkZjE4MWIyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6MTU6MzcgLTA0MDAKU3ViamVjdDogW1BBVENI
IDIvNF0gZGlzay9sdm06IFJlbW92ZSB1bnVzZWQgY2FjaGVfcG9vbAoKY2FjaGVfcG9vbCBpcyBu
ZXZlciByZWFkIG9yIHVzZWQsIHJlbW92ZSBpdAoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVu
ZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwg
MjUgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI1IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2sv
bHZtLmMKaW5kZXggMzYwMjMyNzlmLi4yODYxMzJkNzQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9k
aXNrL2x2bS5jCisrKyBiL2dydWItY29yZS9kaXNrL2x2bS5jCkBAIC0zNyw3ICszNyw2IEBAIEdS
VUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKIHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYKIHsK
ICAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHY7Ci0gIGNoYXIgKmNhY2hlX3Bvb2w7CiAg
IGNoYXIgKm9yaWdpbjsKICAgc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAqbmV4dDsKIH07CkBA
IC0xMjcsNyArMTI2LDYgQEAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVfbHZzIChzdHJ1
Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmVfbHYKIAl9CiAgICAgICBncnVi
X2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+bHYpOwogICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2Zl
YXR1cmUtPm9yaWdpbik7Ci0gICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVf
cG9vbCk7CiAgICAgICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZSk7CiAgICAgfQogfQpAQCAt
ODQ0LDI4ICs4NDIsNiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAKIAkJ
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
cnN0ciAocCwgIm9yaWdpbiA9IFwiIik7CiAJCSAgICAgIGlmICghcDIpCkBAIC04OTgsNyArODc0
LDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkgICAgICBpZiAoaWdu
b3JlZF9mZWF0dXJlKQogCQkJewogCQkJICBncnViX2ZyZWUgKGlnbm9yZWRfZmVhdHVyZS0+b3Jp
Z2luKTsKLQkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wpOwogCQkJ
ICBpZiAoaWdub3JlZF9mZWF0dXJlLT5sdikKIAkJCSAgICB7CiAJCQkgICAgICBncnViX2ZyZWUg
KGlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lKTsKLS0gCjIuMzkuNQoK
--0000000000004c3a9d0626a756d8
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000004c3a9d0626a756d8--

