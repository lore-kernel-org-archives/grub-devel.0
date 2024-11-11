Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B438D3ABEC
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 18:33:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAZE3-0005Oa-11; Mon, 11 Nov 2024 13:33:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZDv-0005JD-SM
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:16 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZDt-0007xr-O2
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:15 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4314b316495so39389455e9.2
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 10:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1731349992; x=1731954792; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=f0KPI/qcvMgf4hjljYxIGdc0a0MpGQbeVF6IPlEKDJ4=;
 b=cL5UwlS6K0Y/fPyzoPn2sDlDE6ZDXtJLcC3t2iR8Ubb4HSFMCV0yoe96S7mZeeDOJg
 iC/WaWpK+ZtDBPSgVBlBICHC6NSRQ9IRzo7fgWnGc9kWLqM/K6mLP49OHUCDO+qPUoCi
 yuW1ct4W5GQHkdkXvMsqJ9Q4AcEeqXKqc2GxJi/7xgK7VN9aQSsIW7YEfQFUBXLLDB4w
 v7hSwGsEo86eTG5bKRLoOHj1jPVA3P9Bd0SUOc7/q4TYSjqPUBUA1FoaTQeqwXhO+M29
 PEP0ACmwFKQByaIxWeViXvcPzk45+JGcNt6+SZzA8JN3q9sMUZKMMi+GsNE6wmdpZtvE
 UzGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731349992; x=1731954792;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=f0KPI/qcvMgf4hjljYxIGdc0a0MpGQbeVF6IPlEKDJ4=;
 b=OOPfC3tQLoZCvhnO2RUmUZurEH1FbBHoOs8x7QiG4Jm4taWfPnmobtak6ebyXKgosJ
 lgqu1ah4QtlsJrkYU18cnO0XMidlUdjmaHJP0HlRjTaLkpC/Hi3APpuuK6kiJUoPaBGK
 GEl/0W9xmxYo3cFlvI/t68rNQ5/N0HVdc6rQ3u+6sVH7h+5Qj0akZWW37PHvJ4CLd1V8
 OHcS8KkO6DWX8LfbHOwZx3CRuRn0947qWnuLGJOAtsN1NJws2Sk3cVn8zmBtSId7XS7D
 wOCQp+0eoJSR8GLEsFX+XjqCDKUvKnMndWNZy5CpCCvbIAmG6U5Cwhf8U3Ka4DdLmogP
 uwmg==
X-Forwarded-Encrypted: i=1;
 AJvYcCWtORs4+5vpzabmB5GqALJzidkBJOcZQIQ/biyFE60n/iv37zpmR79Q7sHPulGwEl5xGxZwONY7JE56@gnu.org
X-Gm-Message-State: AOJu0YzjLu2iZHF3QV2V74gsO6xBPuFc33skx0B+1N5PW75/IsU4e/A7
 ErFwinWolK4e+tp5X+zeboz+snCTk0essuSeD3sXvit0u4Co0ZmVBRcPTTL1xSksCRd6tLLy4th
 HxD6TKQT+TDOqdOOUCoKeyEYXxAA=
X-Google-Smtp-Source: AGHT+IGANv1p9I58oaE0VJsH41mZ0yUPp4whmInWPJlmtmj8FjLkODq8/rTeTMiLmXBz70roFn4N8hHNMd5y/2xRSTY=
X-Received: by 2002:a05:600c:1d1b:b0:42c:bd27:4c12 with SMTP id
 5b1f17b1804b1-432b7502712mr109351795e9.10.1731349991789; Mon, 11 Nov 2024
 10:33:11 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 11 Nov 2024 13:32:59 -0500
Message-ID: <CAOCpoWeMS6QiB8D5PmhG+Ssd6Gwz1FHL6-_Wq2kXFLa0cP-kBg@mail.gmail.com>
Subject: [PATCH 3/4 v11] lvm: Add support for integrity lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000003e3e2b0626a755db"
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x334.google.com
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

--0000000000003e3e2b0626a755db
Content-Type: text/plain; charset="UTF-8"

lv matching must be done after processing the ignored feature
indirections, as integrity volumes & caches may have several levels
of indirection that the segments must be shifted through.

pv matching must be completely finished before validating a
volume, otherwise referenced raid stripes may not have pv
data applied yet

This patch contains a change requested by Daniel Kiper to use
a null character instead of an integer zero to terminate strings

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/diskfilter.c |  6 ++-
 grub-core/disk/lvm.c        | 86 +++++++++++++++++++++++--------------
 2 files changed, 57 insertions(+), 35 deletions(-)

diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
index 21e239511..dc3bd943b 100644
--- a/grub-core/disk/diskfilter.c
+++ b/grub-core/disk/diskfilter.c
@@ -966,8 +966,6 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg *vg)

   for (lv = vg->lvs; lv; lv = lv->next)
     {
-      grub_err_t err;
-
       /* RAID 1 and single-disk RAID 0 don't use a chunksize but code
          assumes one so set one. */
       for (i = 0; i < lv->segment_count; i++)
@@ -979,6 +977,10 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg *vg)
           && lv->segments[i].stripe_size == 0)
         lv->segments[i].stripe_size = 64;
     }
+    }
+  for (lv = vg->lvs; lv; lv = lv->next)
+    {
+      grub_err_t err;

       err = validate_lv(lv);
       if (err)
diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 286132d74..abb5b12ae 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -805,13 +805,27 @@ grub_lvm_detect (grub_disk_t disk,
               seg->nodes[seg->node_count - 1].name = tmp;
             }
             }
-          else if (grub_memcmp (p, "cache\"",
-                   sizeof ("cache\"") - 1) == 0)
+          /*
+           * Cache and integrity LVs have extra parts that
+           * we can ignore for our read-only access
+           */
+          else if (grub_strncmp (p, "cache\"",
+                   sizeof ("cache\"") - 1) == 0
+                   || grub_strncmp (p, "integrity\"",
+                   sizeof ("integrity\"") - 1) == 0)
             {
               struct ignored_feature_lv *ignored_feature = NULL;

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
@@ -892,7 +906,7 @@ grub_lvm_detect (grub_disk_t disk,
               char *p2;
               p2 = grub_strchr (p, '"');
               if (p2)
-            *p2 = 0;
+            *p2 = '\0';
               grub_util_info ("unknown LVM type %s", p);
               if (p2)
             *p2 ='"';
@@ -936,36 +950,6 @@ grub_lvm_detect (grub_disk_t disk,
         }
     }

-      /* Match lvs.  */
-      {
-    struct grub_diskfilter_lv *lv1;
-    struct grub_diskfilter_lv *lv2;
-    for (lv1 = vg->lvs; lv1; lv1 = lv1->next)
-      for (i = 0; i < lv1->segment_count; i++)
-        for (j = 0; j < lv1->segments[i].node_count; j++)
-          {
-        if (vg->pvs)
-          for (pv = vg->pvs; pv; pv = pv->next)
-            {
-              if (! grub_strcmp (pv->name,
-                     lv1->segments[i].nodes[j].name))
-            {
-              lv1->segments[i].nodes[j].pv = pv;
-              break;
-            }
-            }
-        if (lv1->segments[i].nodes[j].pv == NULL)
-          for (lv2 = vg->lvs; lv2; lv2 = lv2->next)
-            {
-              if (lv1 == lv2)
-                continue;
-              if (grub_strcmp (lv2->name,
-                       lv1->segments[i].nodes[j].name) == 0)
-            lv1->segments[i].nodes[j].lv = lv2;
-            }
-          }
-
-      }

       {
     struct ignored_feature_lv *ignored_feature;
@@ -1014,9 +998,45 @@ grub_lvm_detect (grub_disk_t disk,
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

+      /* Match lvs. Must be done after cache and integrity are found  */
+      {
+    struct grub_diskfilter_lv *lv1;
+    struct grub_diskfilter_lv *lv2;
+    for (lv1 = vg->lvs; lv1; lv1 = lv1->next)
+      for (i = 0; i < lv1->segment_count; i++)
+        for (j = 0; j < lv1->segments[i].node_count; j++)
+          {
+        if (vg->pvs)
+          for (pv = vg->pvs; pv; pv = pv->next)
+            {
+              if (! grub_strcmp (pv->name,
+                     lv1->segments[i].nodes[j].name))
+            {
+              lv1->segments[i].nodes[j].pv = pv;
+              break;
+            }
+            }
+        if (lv1->segments[i].nodes[j].pv == NULL)
+          for (lv2 = vg->lvs; lv2; lv2 = lv2->next)
+            {
+              if (lv1 == lv2)
+                continue;
+              if (grub_strcmp (lv2->name,
+                       lv1->segments[i].nodes[j].name) == 0)
+            lv1->segments[i].nodes[j].lv = lv2;
+            }
+          }
+      }
+
       grub_lvm_free_ignored_feature_lvs (ignored_feature_lvs);
       if (grub_diskfilter_vg_register (vg))
     goto fail4;
-- 
2.39.5

--0000000000003e3e2b0626a755db
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0003-lvm-Add-support-for-integrity-lv.patch"
Content-Disposition: attachment; 
	filename="0003-lvm-Add-support-for-integrity-lv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m3dcwfdw0>
X-Attachment-Id: f_m3dcwfdw0

RnJvbSBkNjMzMTQ2M2Y1MjM1ZjQ5MDcwMDg1NjAwNWJkYTJhNGUwMWQ0YzYwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IE1vbiwgMTEgTm92IDIwMjQgMTM6MTU6MzUgLTA1MDAKU3ViamVjdDogW1BBVENI
IDMvNF0gbHZtOiBBZGQgc3VwcG9ydCBmb3IgaW50ZWdyaXR5IGx2CgpsdiBtYXRjaGluZyBtdXN0
IGJlIGRvbmUgYWZ0ZXIgcHJvY2Vzc2luZyB0aGUgaWdub3JlZCBmZWF0dXJlCmluZGlyZWN0aW9u
cywgYXMgaW50ZWdyaXR5IHZvbHVtZXMgJiBjYWNoZXMgbWF5IGhhdmUgc2V2ZXJhbCBsZXZlbHMK
b2YgaW5kaXJlY3Rpb24gdGhhdCB0aGUgc2VnbWVudHMgbXVzdCBiZSBzaGlmdGVkIHRocm91Z2gu
CgpwdiBtYXRjaGluZyBtdXN0IGJlIGNvbXBsZXRlbHkgZmluaXNoZWQgYmVmb3JlIHZhbGlkYXRp
bmcgYQp2b2x1bWUsIG90aGVyd2lzZSByZWZlcmVuY2VkIHJhaWQgc3RyaXBlcyBtYXkgbm90IGhh
dmUgcHYKZGF0YSBhcHBsaWVkIHlldAoKVGhpcyBwYXRjaCBjb250YWlucyBhIGNoYW5nZSByZXF1
ZXN0ZWQgYnkgRGFuaWVsIEtpcGVyIHRvIHVzZQphIG51bGwgY2hhcmFjdGVyIGluc3RlYWQgb2Yg
YW4gaW50ZWdlciB6ZXJvIHRvIHRlcm1pbmF0ZSBzdHJpbmdzCgpTaWduZWQtb2ZmLWJ5OiBQYXRy
aWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2sv
ZGlza2ZpbHRlci5jIHwgIDYgKystCiBncnViLWNvcmUvZGlzay9sdm0uYyAgICAgICAgfCA4NiAr
KysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tCiAyIGZpbGVzIGNoYW5nZWQsIDU3
IGluc2VydGlvbnMoKyksIDM1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9k
aXNrL2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwppbmRleCAyMWUy
Mzk1MTEuLmRjM2JkOTQzYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5j
CisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwpAQCAtOTY2LDggKzk2Niw2IEBAIGdy
dWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAoc3RydWN0IGdydWJfZGlza2ZpbHRlcl92ZyAqdmcp
CiAKICAgZm9yIChsdiA9IHZnLT5sdnM7IGx2OyBsdiA9IGx2LT5uZXh0KQogICAgIHsKLSAgICAg
IGdydWJfZXJyX3QgZXJyOwotCiAgICAgICAvKiBSQUlEIDEgYW5kIHNpbmdsZS1kaXNrIFJBSUQg
MCBkb24ndCB1c2UgYSBjaHVua3NpemUgYnV0IGNvZGUKICAgICAgICAgIGFzc3VtZXMgb25lIHNv
IHNldCBvbmUuICovCiAgICAgICBmb3IgKGkgPSAwOyBpIDwgbHYtPnNlZ21lbnRfY291bnQ7IGkr
KykKQEAgLTk3OSw2ICs5NzcsMTAgQEAgZ3J1Yl9kaXNrZmlsdGVyX3ZnX3JlZ2lzdGVyIChzdHJ1
Y3QgZ3J1Yl9kaXNrZmlsdGVyX3ZnICp2ZykKIAkgICAgICAmJiBsdi0+c2VnbWVudHNbaV0uc3Ry
aXBlX3NpemUgPT0gMCkKIAkgICAgbHYtPnNlZ21lbnRzW2ldLnN0cmlwZV9zaXplID0gNjQ7CiAJ
fQorICAgIH0KKyAgZm9yIChsdiA9IHZnLT5sdnM7IGx2OyBsdiA9IGx2LT5uZXh0KQorICAgIHsK
KyAgICAgIGdydWJfZXJyX3QgZXJyOwogCiAgICAgICBlcnIgPSB2YWxpZGF0ZV9sdihsdik7CiAg
ICAgICBpZiAoZXJyKQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNv
cmUvZGlzay9sdm0uYwppbmRleCAyODYxMzJkNzQuLmFiYjViMTJhZSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2Rpc2svbHZtLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKQEAgLTgwNSwxMyAr
ODA1LDI3IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJCSAgc2VnLT5u
b2Rlc1tzZWctPm5vZGVfY291bnQgLSAxXS5uYW1lID0gdG1wOwogCQkJfQogCQkgICAgfQotCQkg
IGVsc2UgaWYgKGdydWJfbWVtY21wIChwLCAiY2FjaGVcIiIsCi0JCQkJICAgc2l6ZW9mICgiY2Fj
aGVcIiIpIC0gMSkgPT0gMCkKKwkJICAvKgorCQkgICAqIENhY2hlIGFuZCBpbnRlZ3JpdHkgTFZz
IGhhdmUgZXh0cmEgcGFydHMgdGhhdAorCQkgICAqIHdlIGNhbiBpZ25vcmUgZm9yIG91ciByZWFk
LW9ubHkgYWNjZXNzCisJCSAgICovCisJCSAgZWxzZSBpZiAoZ3J1Yl9zdHJuY21wIChwLCAiY2Fj
aGVcIiIsCisJCQkJICAgc2l6ZW9mICgiY2FjaGVcIiIpIC0gMSkgPT0gMAorCQkJCSAgIHx8IGdy
dWJfc3RybmNtcCAocCwgImludGVncml0eVwiIiwKKwkJCQkgICBzaXplb2YgKCJpbnRlZ3JpdHlc
IiIpIC0gMSkgPT0gMCkKIAkJICAgIHsKIAkJICAgICAgc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9s
diAqaWdub3JlZF9mZWF0dXJlID0gTlVMTDsKIAogCQkgICAgICBjaGFyICpwMiwgKnAzOwogCQkg
ICAgICBncnViX3NpemVfdCBzejsKKyNpZmRlZiBHUlVCX1VUSUwKKwkJICAgICAgcDIgPSBncnVi
X3N0cmNociAocCwgJyInKTsKKwkJICAgICAgaWYgKHAyKQorCQkJKnAyID0gJ1wwJzsKKwkJICAg
ICAgZ3J1Yl91dGlsX2luZm8gKCJJZ25vcmluZyBleHRyYSBtZXRhZGF0YSB0eXBlICclcycgZm9y
ICVzIiwgcCwgbHYtPm5hbWUpOworCQkgICAgICBpZiAocDIpCisJCQkqcDIgPSciJzsKKyNlbmRp
ZgogCiAJCSAgICAgIGlnbm9yZWRfZmVhdHVyZSA9IGdydWJfemFsbG9jIChzaXplb2YgKCppZ25v
cmVkX2ZlYXR1cmUpKTsKIAkJICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUpCkBAIC04OTIsNyAr
OTA2LDcgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkgICAgICBjaGFy
ICpwMjsKIAkJICAgICAgcDIgPSBncnViX3N0cmNociAocCwgJyInKTsKIAkJICAgICAgaWYgKHAy
KQotCQkJKnAyID0gMDsKKwkJCSpwMiA9ICdcMCc7CiAJCSAgICAgIGdydWJfdXRpbF9pbmZvICgi
dW5rbm93biBMVk0gdHlwZSAlcyIsIHApOwogCQkgICAgICBpZiAocDIpCiAJCQkqcDIgPSciJzsK
QEAgLTkzNiwzNiArOTUwLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAog
CSAgICB9CiAJfQogCi0gICAgICAvKiBNYXRjaCBsdnMuICAqLwotICAgICAgewotCXN0cnVjdCBn
cnViX2Rpc2tmaWx0ZXJfbHYgKmx2MTsKLQlzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjI7
Ci0JZm9yIChsdjEgPSB2Zy0+bHZzOyBsdjE7IGx2MSA9IGx2MS0+bmV4dCkKLQkgIGZvciAoaSA9
IDA7IGkgPCBsdjEtPnNlZ21lbnRfY291bnQ7IGkrKykKLQkgICAgZm9yIChqID0gMDsgaiA8IGx2
MS0+c2VnbWVudHNbaV0ubm9kZV9jb3VudDsgaisrKQotCSAgICAgIHsKLQkJaWYgKHZnLT5wdnMp
Ci0JCSAgZm9yIChwdiA9IHZnLT5wdnM7IHB2OyBwdiA9IHB2LT5uZXh0KQotCQkgICAgewotCQkg
ICAgICBpZiAoISBncnViX3N0cmNtcCAocHYtPm5hbWUsCi0JCQkJCSBsdjEtPnNlZ21lbnRzW2ld
Lm5vZGVzW2pdLm5hbWUpKQotCQkJewotCQkJICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLnB2
ID0gcHY7Ci0JCQkgIGJyZWFrOwotCQkJfQotCQkgICAgfQotCQlpZiAobHYxLT5zZWdtZW50c1tp
XS5ub2Rlc1tqXS5wdiA9PSBOVUxMKQotCQkgIGZvciAobHYyID0gdmctPmx2czsgbHYyOyBsdjIg
PSBsdjItPm5leHQpCi0JCSAgICB7Ci0JCSAgICAgIGlmIChsdjEgPT0gbHYyKQotCQkgICAgICAg
IGNvbnRpbnVlOwotCQkgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGx2Mi0+bmFtZSwKLQkJCQkgICAg
ICAgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSA9PSAwKQotCQkJbHYxLT5zZWdtZW50
c1tpXS5ub2Rlc1tqXS5sdiA9IGx2MjsKLQkJICAgIH0KLQkgICAgICB9Ci0KLSAgICAgIH0KIAog
ICAgICAgewogCXN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVyZTsKQEAg
LTEwMTQsOSArOTk4LDQ1IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJ
ICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYgPSBOVUxMOwogCQkgIH0KIAkgICAgICB9CisJCSAgZWxz
ZQorCQkgIHsKKyNpZmRlZiBHUlVCX1VUSUwKKwkJICAgICAgZ3J1Yl91dGlsX2luZm8gKCJDb3Vs
ZG4ndCBmaW5kIExWTSBwYXJ0IG9mIGlnbm9yZWQgZmVhdHVyZSBvbiAlcyIsIGlnbm9yZWRfZmVh
dHVyZS0+b3JpZ2luKTsKKyNlbmRpZgorCQkgIH0KIAkgIH0KICAgICAgIH0KIAorICAgICAgLyog
TWF0Y2ggbHZzLiBNdXN0IGJlIGRvbmUgYWZ0ZXIgY2FjaGUgYW5kIGludGVncml0eSBhcmUgZm91
bmQgICovCisgICAgICB7CisJc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYxOworCXN0cnVj
dCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2MjsKKwlmb3IgKGx2MSA9IHZnLT5sdnM7IGx2MTsgbHYx
ID0gbHYxLT5uZXh0KQorCSAgZm9yIChpID0gMDsgaSA8IGx2MS0+c2VnbWVudF9jb3VudDsgaSsr
KQorCSAgICBmb3IgKGogPSAwOyBqIDwgbHYxLT5zZWdtZW50c1tpXS5ub2RlX2NvdW50OyBqKysp
CisJICAgICAgeworCQlpZiAodmctPnB2cykKKwkJICBmb3IgKHB2ID0gdmctPnB2czsgcHY7IHB2
ID0gcHYtPm5leHQpCisJCSAgICB7CisJCSAgICAgIGlmICghIGdydWJfc3RyY21wIChwdi0+bmFt
ZSwKKwkJCQkJIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ubmFtZSkpCisJCQl7CisJCQkgIGx2
MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ucHYgPSBwdjsKKwkJCSAgYnJlYWs7CisJCQl9CisJCSAg
ICB9CisJCWlmIChsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLnB2ID09IE5VTEwpCisJCSAgZm9y
IChsdjIgPSB2Zy0+bHZzOyBsdjI7IGx2MiA9IGx2Mi0+bmV4dCkKKwkJICAgIHsKKwkJICAgICAg
aWYgKGx2MSA9PSBsdjIpCisJCSAgICAgICAgY29udGludWU7CisJCSAgICAgIGlmIChncnViX3N0
cmNtcCAobHYyLT5uYW1lLAorCQkJCSAgICAgICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLm5h
bWUpID09IDApCisJCQlsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLmx2ID0gbHYyOworCQkgICAg
fQorCSAgICAgIH0KKyAgICAgIH0KKwogCSAgZ3J1Yl9sdm1fZnJlZV9pZ25vcmVkX2ZlYXR1cmVf
bHZzIChpZ25vcmVkX2ZlYXR1cmVfbHZzKTsKICAgICAgIGlmIChncnViX2Rpc2tmaWx0ZXJfdmdf
cmVnaXN0ZXIgKHZnKSkKIAlnb3RvIGZhaWw0OwotLSAKMi4zOS41Cgo=
--0000000000003e3e2b0626a755db
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000003e3e2b0626a755db--

