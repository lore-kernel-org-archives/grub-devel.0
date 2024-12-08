Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0DF80E7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:37:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK7B4-0003iu-Uo; Sat, 07 Dec 2024 21:37:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7Ax-0003ih-QP
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:37:41 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7Aw-0006Cp-08
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:37:39 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-434a742481aso31288835e9.3
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625456; x=1734230256; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=EPm+mtopBqSxL+HaduSCXXYHk/Vx4IEpMA27ijlHRM8=;
 b=S1/XB6wgpYb/irgWOO7iQOTdSVgA+6rrc3ajBDRMpPa83K0hu3yPoHYTxDUYTn9nA3
 jzM/FLGJEvKRp57vz40Geo7rMuItPgckPlqAi+FM6XJ75Ed1o5qs+HzX8NqDfLU6Ok/c
 4un3I+gqo6FaPYf0lmz0WNRVAmP8M9OGpPlP/mCOWqOrlqebLCpEXjoZJ9uqQt5CuC1L
 AjkuLQpj5ALmYev+dVv/ypV6P+ua42YgbPqzUFPLQyWaq+ogECDRYlOlPgz8UEXOwQfl
 BXF6yn6FsIL1ZkoCZfgC+PUqRtqOlPwDfUBTupBUeRwtZSn9k19SAbEAF3fbj7aae/O2
 HKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625456; x=1734230256;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=EPm+mtopBqSxL+HaduSCXXYHk/Vx4IEpMA27ijlHRM8=;
 b=SldU2wC96QRl8ahRBwOvPPCvfmWeoulVZXHRgmsfJBNXKO1REywnzr9AkZs9TflzO9
 wc8LNvlSnB28W69Nxl9NPABY4YqVajEvkf5h0v1Jy2f+Njx9NaBIC7/n/D+/m1iHVHIT
 NqEnxj1nL9HS/nx1jP4/lHP//F0b/4qRBpDl6bju6ULeR50ABe0z2JfnoPruy08tcxoU
 a3us6FzDWMVEkVDqHITgdpSVoD3g5FV8rn6oJpI9n8GeqjDMj5Gz55GArQuamVYi0C6H
 Zd1ajUF+BLjK+qSzgW5/KB/2chuhL+H9epc2r9u2ev59+R8+Ah6bjnJHWlBdk9vmCvxL
 vHhQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCW24tQ/osvUjfXWdcQOIdTRSXvRS86Krz0slm3PwbWfPoTUAqE3NqhCAXkTs12e7jQ3ceJRekM7XJlP@gnu.org
X-Gm-Message-State: AOJu0Ywm8zUL/F3F5oRdnkExB0Sc9YKIj/HmttTuLMhUst4J9+zJ2qHt
 rJY2VXlJv31Lv83WSuFQkxTVNDht90Zq3jabckGjljB0q2OIa+NvPuLQykpuM+W7GRWiLG0nulv
 vlG0pPSX/brnSGKETWW+dwAhc4E8qd8UY
X-Gm-Gg: ASbGncvMH6ylNjI2N9LW4cU4JP1q5LEpoRY6pUneACPGNmXm5MWZ5ztBxllCi96P3gA
 klxllufiUP+TZn2n2VVoLrhJJwGCWIswaYgf7PtvtwDjyMh5ZgG79NTgBC6mGeg==
X-Google-Smtp-Source: AGHT+IH9EVx8RFkv5xJiLgUcodDXbybzdcdClHuEcS8Cbzy1z0Ya5yh3aGewkb4q8gkvx1mO3frB5OIKN5rLaSUrHsM=
X-Received: by 2002:a05:600c:cc8:b0:434:9be8:6cb5 with SMTP id
 5b1f17b1804b1-434ddebaacemr75213465e9.17.1733625456209; Sat, 07 Dec 2024
 18:37:36 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:37:24 -0500
Message-ID: <CAOCpoWfz+2B2m-Uqoyx7gPBEnqZ-o0=b7w3mhV-=jKEF7hWW8w@mail.gmail.com>
Subject: [PATCH 2/6 v12] disk/lvm: Remove unused cache_pool
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007dce4d0628b921be"
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x335.google.com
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

--0000000000007dce4d0628b921be
Content-Type: text/plain; charset="UTF-8"

cache_pool is never read or used, remove it

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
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

-      p2 = grub_strstr (p, "cache_pool = \"");
-      if (!p2)
- goto ignored_feature_lv_fail;
-
-      p2 = grub_strchr (p2, '"');
-      if (!p2)
- goto ignored_feature_lv_fail;
-
-      p3 = ++p2;
-      if (p3 == mda_end)
- goto ignored_feature_lv_fail;
-      p3 = grub_strchr (p3, '"');
-      if (!p3)
- goto ignored_feature_lv_fail;
-
-      sz = p3 - p2;
-
-      ignored_feature->cache_pool = grub_malloc (sz + 1);
-      if (!ignored_feature->cache_pool)
- goto ignored_feature_lv_fail;
-      grub_memcpy (ignored_feature->cache_pool, p2, sz);
-      ignored_feature->cache_pool[sz] = '\0';

       p2 = grub_strstr (p, "origin = \"");
       if (!p2)
@@ -898,7 +874,6 @@ grub_lvm_detect (grub_disk_t disk,
       if (ignored_feature)
  {
   grub_free (ignored_feature->origin);
-  grub_free (ignored_feature->cache_pool);
   if (ignored_feature->lv)
     {
       grub_free (ignored_feature->lv->fullname);
-- 
2.39.5

--0000000000007dce4d0628b921be
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Disposition: attachment; 
	filename="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4ezrw8k0>
X-Attachment-Id: f_m4ezrw8k0

RnJvbSAzMTkwYWUzMzJiMTk0YjkyZTJmYjdkMGU1YTgwMzNmNTE5ZDdiMTc3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6MTU6MzcgLTA0MDAKU3ViamVjdDogW1BBVENI
IDIvNl0gZGlzay9sdm06IFJlbW92ZSB1bnVzZWQgY2FjaGVfcG9vbAoKY2FjaGVfcG9vbCBpcyBu
ZXZlciByZWFkIG9yIHVzZWQsIHJlbW92ZSBpdAoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVu
ZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9sdm0uYyB8IDI1IC0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyNSBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sdm0uYyBiL2dydWItY29yZS9kaXNrL2x2bS5j
CmluZGV4IDM2MDIzMjc5Zi4uMjg2MTMyZDc0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9s
dm0uYworKysgYi9ncnViLWNvcmUvZGlzay9sdm0uYwpAQCAtMzcsNyArMzcsNiBAQCBHUlVCX01P
RF9MSUNFTlNFICgiR1BMdjMrIik7CiBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2CiB7CiAgIHN0
cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2OwotICBjaGFyICpjYWNoZV9wb29sOwogICBjaGFy
ICpvcmlnaW47CiAgIHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKm5leHQ7CiB9OwpAQCAtMTI3
LDcgKzEyNiw2IEBAIGdydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2cyAoc3RydWN0IGln
bm9yZWRfZmVhdHVyZV9sdiAqaWdub3JlZF9mZWF0dXJlX2x2CiAJfQogICAgICAgZ3J1Yl9mcmVl
IChpZ25vcmVkX2ZlYXR1cmUtPmx2KTsKICAgICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJl
LT5vcmlnaW4pOwotICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wp
OwogICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUpOwogICAgIH0KIH0KQEAgLTg0NCwy
OCArODQyLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCiAJCSAgICAg
IHNraXBfbHYgPSAxOwogCi0JCSAgICAgIHAyID0gZ3J1Yl9zdHJzdHIgKHAsICJjYWNoZV9wb29s
ID0gXCIiKTsKLQkJICAgICAgaWYgKCFwMikKLQkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2Zh
aWw7Ci0KLQkJICAgICAgcDIgPSBncnViX3N0cmNociAocDIsICciJyk7Ci0JCSAgICAgIGlmICgh
cDIpCi0JCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwotCi0JCSAgICAgIHAzID0gKytw
MjsKLQkJICAgICAgaWYgKHAzID09IG1kYV9lbmQpCi0JCQlnb3RvIGlnbm9yZWRfZmVhdHVyZV9s
dl9mYWlsOwotCQkgICAgICBwMyA9IGdydWJfc3RyY2hyIChwMywgJyInKTsKLQkJICAgICAgaWYg
KCFwMykKLQkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7Ci0KLQkJICAgICAgc3ogPSBw
MyAtIHAyOwotCi0JCSAgICAgIGlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVfcG9vbCA9IGdydWJfbWFs
bG9jIChzeiArIDEpOwotCQkgICAgICBpZiAoIWlnbm9yZWRfZmVhdHVyZS0+Y2FjaGVfcG9vbCkK
LQkJCWdvdG8gaWdub3JlZF9mZWF0dXJlX2x2X2ZhaWw7Ci0JCSAgICAgIGdydWJfbWVtY3B5IChp
Z25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wsIHAyLCBzeik7Ci0JCSAgICAgIGlnbm9yZWRfZmVh
dHVyZS0+Y2FjaGVfcG9vbFtzel0gPSAnXDAnOwogCiAJCSAgICAgIHAyID0gZ3J1Yl9zdHJzdHIg
KHAsICJvcmlnaW4gPSBcIiIpOwogCQkgICAgICBpZiAoIXAyKQpAQCAtODk4LDcgKzg3NCw2IEBA
IGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJICAgICAgaWYgKGlnbm9yZWRf
ZmVhdHVyZSkKIAkJCXsKIAkJCSAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbik7
Ci0JCQkgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9wb29sKTsKIAkJCSAgaWYg
KGlnbm9yZWRfZmVhdHVyZS0+bHYpCiAJCQkgICAgewogCQkJICAgICAgZ3J1Yl9mcmVlIChpZ25v
cmVkX2ZlYXR1cmUtPmx2LT5mdWxsbmFtZSk7Ci0tIAoyLjM5LjUKCg==
--0000000000007dce4d0628b921be
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000007dce4d0628b921be--

