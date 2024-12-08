Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85786E7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:40:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK7DD-0004Xq-MA; Sat, 07 Dec 2024 21:40:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7DA-0004XN-NO
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:39:56 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7D8-0006MH-Hu
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:39:55 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-434f09d18e2so5651175e9.0
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625593; x=1734230393; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=XpY6qXVQ8Gxk7JdgZr5yKhrtqahKvRAMwpyNP/BajwA=;
 b=YHZizk+wqOFlbgZzUMgsZb5sSD7u5bMxRWRn9+EV3KAfT5KP75XBKYLzddHEyoeABa
 a0zRMOBpHLTp9AhHTnHi9O2ygXGD8km07svBqUZv2ZAoq3N2wNWPWhlV02EEAQHFAuXw
 8AFPjnPQuv4/RuGuy/HvEBL48ESY9J8HblSsNEq8VBGZUC4J3me+kYtD5K33vPETYNGT
 jMIgy1Y1oOI9lyc7D+QjMaA/OVGVRQCE3Dw+mfAwS4yAcX6QkQz5K/sq1EkXW2o1dyMH
 ZZtSfGmadCKEwqIpfJ8AuZx5LtVLe3JwuzH7VT1wn+lFKiBrVAQQMvGdTy9VxU0Dis6f
 +O3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625593; x=1734230393;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=XpY6qXVQ8Gxk7JdgZr5yKhrtqahKvRAMwpyNP/BajwA=;
 b=WhC/YWWwHNrnKwfkQcU1hMMR/pjNHzoDLBg49jKu4iaP8ja0y0r2NhJ4p3WJMBrctA
 hK9W0lq9uJCVsLFK7zJP7vOfDLOBHUfHqz8o72GJZIniEeQN0Y1cH/HNsB9t4+u8Yjt4
 JpZseb79KrXw6zSj0yIo4UyDdiePumlS8Krvg4IVbBhSwizZUO5g3gj5572SjkriQSOV
 Whf7V1VNy5v3jhizkeIcO0xECuCIqpudw5cEec8LFCL9QrGILqoiuple1FAF0lVmEtor
 PYjwHb+GZ/iEmVJM8xl2BXKsB9JbDAtu3kI9oZIAUAkgnpa6BEPe/y41Kq1dF1FOZA92
 ytAA==
X-Forwarded-Encrypted: i=1;
 AJvYcCWVYPQ++ELdVVeRITljVkt5EZpRaolYnewSnSjlAJ4gaUTUmZFpsOHR+3nRrKY4Y8v5Q9IvuiTyH7UU@gnu.org
X-Gm-Message-State: AOJu0YwPvmoQy2sgALmCpCKo18y+jEEclpDL42QeMqR66NQxm19F5HhT
 +9Yo5Itr5CexRGppkBs0OKRHJrNFfgpOnaoXHyaKr7FkJ3s3cC96wjMtOz+J42EMLmVJbmiKGn1
 knKkmGpB4fK3jUMYxfNaVk+FcrRch02Qm
X-Gm-Gg: ASbGncsgcu4G05l2r3ooMUtu8zrAnWGfWCivLvdm0aY/3xBO3Au2um/Pvm/f91rSYTx
 eG/bYP6ApBjHWAgTl5mrw5VwHTkbqgq/3yYzyD8HJKLrNeWWaN8gmIJ0ixp3XjA==
X-Google-Smtp-Source: AGHT+IGe0HWp8WzgMIw0mbLUFldlqyIWnUSh7LKmRVZsHG9gTo4kEaL53r4i3wNFpVTGYV2XDNZfabF9VkS5EQFF2mE=
X-Received: by 2002:a05:600c:4587:b0:434:f396:525e with SMTP id
 5b1f17b1804b1-434f39653f2mr3727425e9.9.1733625592754; Sat, 07 Dec 2024
 18:39:52 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:39:41 -0500
Message-ID: <CAOCpoWcjNc9JyW5uOwiR3o2Bzv7Dm_aXswon1Yw-YKqU89P8Gw@mail.gmail.com>
Subject: [PATCH 5/6 v12] lvm: add informational messages in error cases of
 ignored features
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a14e8e0628b9295d"
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x329.google.com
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

--000000000000a14e8e0628b9295d
Content-Type: text/plain; charset="UTF-8"

This patch contains a change requested by Daniel Kiper to use
a null character instead of an integer zero to terminate strings

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 9c9386751..abb5b12ae 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -818,6 +818,14 @@ grub_lvm_detect (grub_disk_t disk,

               char *p2, *p3;
               grub_size_t sz;
+#ifdef GRUB_UTIL
+              p2 = grub_strchr (p, '"');
+              if (p2)
+            *p2 = '\0';
+              grub_util_info ("Ignoring extra metadata type '%s' for
%s", p, lv->name);
+              if (p2)
+            *p2 ='"';
+#endif

               ignored_feature = grub_zalloc (sizeof (*ignored_feature));
               if (!ignored_feature)
@@ -898,7 +906,7 @@ grub_lvm_detect (grub_disk_t disk,
               char *p2;
               p2 = grub_strchr (p, '"');
               if (p2)
-            *p2 = 0;
+            *p2 = '\0';
               grub_util_info ("unknown LVM type %s", p);
               if (p2)
             *p2 ='"';
@@ -990,6 +998,12 @@ grub_lvm_detect (grub_disk_t disk,
             ignored_feature->lv = NULL;
           }
           }
+          else
+          {
+#ifdef GRUB_UTIL
+              grub_util_info ("Couldn't find LVM part of ignored
feature on %s", ignored_feature->origin);
+#endif
+          }
       }
       }

-- 
2.39.5

--000000000000a14e8e0628b9295d
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0005-lvm-add-informational-messages-in-error-cases-of-ign.patch"
Content-Disposition: attachment; 
	filename="0005-lvm-add-informational-messages-in-error-cases-of-ign.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4ezvemg0>
X-Attachment-Id: f_m4ezvemg0

RnJvbSAyMDRhYzExZDA3NjljMGUyOWYwZTEyNjAyM2Q5MTI2OGI1N2Q3YmUxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFNhdCwgNyBEZWMgMjAyNCAyMToxOToyMyAtMDUwMApTdWJqZWN0OiBbUEFUQ0gg
NS82XSBsdm06IGFkZCBpbmZvcm1hdGlvbmFsIG1lc3NhZ2VzIGluIGVycm9yIGNhc2VzIG9mIGln
bm9yZWQKIGZlYXR1cmVzCgpUaGlzIHBhdGNoIGNvbnRhaW5zIGEgY2hhbmdlIHJlcXVlc3RlZCBi
eSBEYW5pZWwgS2lwZXIgdG8gdXNlCmEgbnVsbCBjaGFyYWN0ZXIgaW5zdGVhZCBvZiBhbiBpbnRl
Z2VyIHplcm8gdG8gdGVybWluYXRlIHN0cmluZ3MKClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgUGxl
bmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9sdm0uYyB8
IDE2ICsrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNv
cmUvZGlzay9sdm0uYwppbmRleCA5YzkzODY3NTEuLmFiYjViMTJhZSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2Rpc2svbHZtLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKQEAgLTgxOCw2ICs4
MTgsMTQgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCiAJCSAgICAgIGNo
YXIgKnAyLCAqcDM7CiAJCSAgICAgIGdydWJfc2l6ZV90IHN6OworI2lmZGVmIEdSVUJfVVRJTAor
CQkgICAgICBwMiA9IGdydWJfc3RyY2hyIChwLCAnIicpOworCQkgICAgICBpZiAocDIpCisJCQkq
cDIgPSAnXDAnOworCQkgICAgICBncnViX3V0aWxfaW5mbyAoIklnbm9yaW5nIGV4dHJhIG1ldGFk
YXRhIHR5cGUgJyVzJyBmb3IgJXMiLCBwLCBsdi0+bmFtZSk7CisJCSAgICAgIGlmIChwMikKKwkJ
CSpwMiA9JyInOworI2VuZGlmCiAKIAkJICAgICAgaWdub3JlZF9mZWF0dXJlID0gZ3J1Yl96YWxs
b2MgKHNpemVvZiAoKmlnbm9yZWRfZmVhdHVyZSkpOwogCQkgICAgICBpZiAoIWlnbm9yZWRfZmVh
dHVyZSkKQEAgLTg5OCw3ICs5MDYsNyBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRp
c2ssCiAJCSAgICAgIGNoYXIgKnAyOwogCQkgICAgICBwMiA9IGdydWJfc3RyY2hyIChwLCAnIicp
OwogCQkgICAgICBpZiAocDIpCi0JCQkqcDIgPSAwOworCQkJKnAyID0gJ1wwJzsKIAkJICAgICAg
Z3J1Yl91dGlsX2luZm8gKCJ1bmtub3duIExWTSB0eXBlICVzIiwgcCk7CiAJCSAgICAgIGlmIChw
MikKIAkJCSpwMiA9JyInOwpAQCAtOTkwLDYgKzk5OCwxMiBAQCBncnViX2x2bV9kZXRlY3QgKGdy
dWJfZGlza190IGRpc2ssCiAJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2ID0gTlVMTDsKIAkJICB9
CiAJICAgICAgfQorCQkgIGVsc2UKKwkJICB7CisjaWZkZWYgR1JVQl9VVElMCisJCSAgICAgIGdy
dWJfdXRpbF9pbmZvICgiQ291bGRuJ3QgZmluZCBMVk0gcGFydCBvZiBpZ25vcmVkIGZlYXR1cmUg
b24gJXMiLCBpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbik7CisjZW5kaWYKKwkJICB9CiAJICB9CiAg
ICAgICB9CiAKLS0gCjIuMzkuNQoK
--000000000000a14e8e0628b9295d
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a14e8e0628b9295d--

