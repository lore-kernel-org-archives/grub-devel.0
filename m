Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21B68C52D7C
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 00:51:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1se2E4-0001ny-UW; Tue, 13 Aug 2024 20:50:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se2E3-0001nm-94
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:50:55 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se2E1-0003NI-1O
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:50:55 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-52f04b4abdcso8322087e87.2
 for <grub-devel@gnu.org>; Tue, 13 Aug 2024 17:50:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723596651; x=1724201451; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=tX8eMYRzc58TsbGi/o487B3VL/W3Qky42L2+ZcfwYzE=;
 b=fs6iVYzfQ83PYRjwjcilNU5gLVAkQB25y6x4PEwwOztemDf1HIazfrHV2vLzbsGEUG
 saRMeBNBH/I5wNLVxbA0CQT2R0NeyFF0DLfIAS0+ULUqJ015u6iYVXWerK4rJgpWh0FF
 I2XecfuaqSOoHrwG7Cs0G1F+6/awsv1odWzr0IGm8JG6ldmLhJEboJdYo9xIMCSignwD
 bJuZ7CpLMtFD6KPozgiyeYZhM93psQC5QJuq5FWxcaKjlJTGylaQa7s4rPbNBgf0F3Oi
 EgBP/Aq4NSsrz5s//C+sKZXvfsVezdcSaOsSSt7DmJNtg3ftgqtHu7vRLPvlu2wt+Qgy
 SMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723596651; x=1724201451;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=tX8eMYRzc58TsbGi/o487B3VL/W3Qky42L2+ZcfwYzE=;
 b=L7l7UZKgt/T1+cZsEEiEKHUJ/McGtahiyZbaF1x/YiQDgM/Js5rUeYduYkKCuxsV0C
 wj7mxW9EVg56ULxxCoOMOBnIXWTcbsw4fD5vJIZJAAaIILtQuFcD/jemkOcajKPCEcjK
 wm9IYchSIoDiTyXTj6trFEq+1JJCej5uFzPj/Nn6I/MsViGJfHJ1IMgga8pnzgeVGOOY
 tmSFaaUkW+WEt2ICks4sOUsxLJqMNcqK7N8o91skMZwORMugjknzvQSwGjiiBkiwt/eI
 2prul2zNhWPHVcrvunNQEZaPLXnEDM1ACnQgaGfOUnaztqqaLaUTzif0/86zs8Gx6FB8
 WNuA==
X-Gm-Message-State: AOJu0YwXppDhH1UXlcmiA0QTYLJAGB6P3neVPMXfZUHIYrpm3k/wHoq7
 FXCe809t1NElN8w9YZ/Ybxo9HhX5eJEvz1WdOImacsplOZOPbwbP6MT1GIKsev9HZn/tNGemuJ+
 xS2tD4x1CcyXOf4IBGHh0Hrvde6N6pv4y
X-Google-Smtp-Source: AGHT+IEtezEI8fSrMRr6BrIxS45ritPQEe/bfa/UQbqO4/TU/BFvjK9GM1EKXGM9i8sb6gAIvPD2m3hbzzVc/1JL6Sc=
X-Received: by 2002:a05:6512:3b06:b0:52e:934f:bda5 with SMTP id
 2adb3069b0e04-532eda7051amr674139e87.21.1723596650358; Tue, 13 Aug 2024
 17:50:50 -0700 (PDT)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Tue, 13 Aug 2024 20:50:39 -0400
Message-ID: <CAOCpoWdPN964KqcVsZVOFOeoPjjJpfCGJeP7pnh_5tUzd-ASGA@mail.gmail.com>
Subject: [PATCH 3/3 v8] lvm: Add support for cachevol and integrity lv
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000015981d061f9a1ed8"
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=simonpatp@gmail.com; helo=mail-lf1-x129.google.com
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

--00000000000015981d061f9a1ed8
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
 grub-core/disk/lvm.c        | 88 +++++++++++++++++++++++--------------
 2 files changed, 59 insertions(+), 35 deletions(-)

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
index 10bc965a4..02208907d 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -805,13 +805,29 @@ grub_lvm_detect (grub_disk_t disk,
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
+                   || grub_strncmp (p, "cache+CACHE_USES_CACHEVOL\"",
+                   sizeof ("cache+CACHE_USES_CACHEVOL\"") - 1) == 0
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
@@ -892,7 +908,7 @@ grub_lvm_detect (grub_disk_t disk,
               char *p2;
               p2 = grub_strchr (p, '"');
               if (p2)
-            *p2 = 0;
+            *p2 = '\0';
               grub_util_info ("unknown LVM type %s", p);
               if (p2)
             *p2 ='"';
@@ -936,36 +952,6 @@ grub_lvm_detect (grub_disk_t disk,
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
@@ -1014,9 +1000,45 @@ grub_lvm_detect (grub_disk_t disk,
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
2.39.2

--00000000000015981d061f9a1ed8
Content-Type: text/x-patch; charset="US-ASCII"; name="delta.diff"
Content-Disposition: attachment; filename="delta.diff"
Content-Transfer-Encoding: base64
Content-ID: <f_lzt4vpfq0>
X-Attachment-Id: f_lzt4vpfq0

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMK
aW5kZXggMTdlMjI1NTk2Li4wMjIwODkwN2QgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2x2
bS5jCisrKyBiL2dydWItY29yZS9kaXNrL2x2bS5jCkBAIC04MDUsMTMgKzgwNSwxNSBAQCBncnVi
X2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAJCQkgIHNlZy0+bm9kZXNbc2VnLT5ub2Rl
X2NvdW50IC0gMV0ubmFtZSA9IHRtcDsKIAkJCX0KIAkJICAgIH0KLQkJICAvKiBDYWNoZSBhbmQg
aW50ZWdyaXR5IExWcyBoYXZlIGV4dHJhIHBhcnRzIHRoYXQKLQkJICAgKiB3ZSBjYW4gaWdub3Jl
IGZvciBvdXIgcmVhZC1vbmx5IGFjY2VzcyAqLwotCQkgIGVsc2UgaWYgKGdydWJfbWVtY21wIChw
LCAiY2FjaGVcIiIsCisJCSAgLyoKKwkJICAgKiBDYWNoZSBhbmQgaW50ZWdyaXR5IExWcyBoYXZl
IGV4dHJhIHBhcnRzIHRoYXQKKwkJICAgKiB3ZSBjYW4gaWdub3JlIGZvciBvdXIgcmVhZC1vbmx5
IGFjY2VzcworCQkgICAqLworCQkgIGVsc2UgaWYgKGdydWJfc3RybmNtcCAocCwgImNhY2hlXCIi
LAogCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDAKLQkJCQkgICB8fCBncnViX21l
bWNtcCAocCwgImNhY2hlK0NBQ0hFX1VTRVNfQ0FDSEVWT0xcIiIsCisJCQkJICAgfHwgZ3J1Yl9z
dHJuY21wIChwLCAiY2FjaGUrQ0FDSEVfVVNFU19DQUNIRVZPTFwiIiwKIAkJCQkgICBzaXplb2Yg
KCJjYWNoZStDQUNIRV9VU0VTX0NBQ0hFVk9MXCIiKSAtIDEpID09IDAKLQkJCQkgICB8fCBncnVi
X21lbWNtcCAocCwgImludGVncml0eVwiIiwKKwkJCQkgICB8fCBncnViX3N0cm5jbXAgKHAsICJp
bnRlZ3JpdHlcIiIsCiAJCQkJICAgc2l6ZW9mICgiaW50ZWdyaXR5XCIiKSAtIDEpID09IDApCiAJ
CSAgICB7CiAJCSAgICAgIHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9yZWRfZmVhdHVy
ZSA9IE5VTEw7CkBAIC0xMDAwLDcgKzEwMDIsNiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlz
a190IGRpc2ssCiAJICAgICAgfQogCQkgIGVsc2UKIAkJICB7Ci0KICNpZmRlZiBHUlVCX1VUSUwK
IAkJICAgICAgZ3J1Yl91dGlsX2luZm8gKCJDb3VsZG4ndCBmaW5kIExWTSBwYXJ0IG9mIGlnbm9y
ZWQgZmVhdHVyZSBvbiAlcyIsIGlnbm9yZWRfZmVhdHVyZS0+b3JpZ2luKTsKICNlbmRpZgo=
--00000000000015981d061f9a1ed8
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0003-lvm-Add-support-for-cachevol-and-integrity-lv.patch"
Content-Disposition: attachment; 
	filename="0003-lvm-Add-support-for-cachevol-and-integrity-lv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lzt4vu9h1>
X-Attachment-Id: f_lzt4vu9h1

RnJvbSAwNWZkZjFiOWI3YTc2OGFiMWYwZjU0MjhhMjEyZmQyZWViYjY5ZjM5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6NDM6NTUgLTA0MDAKU3ViamVjdDogW1BBVENI
IDMvM10gbHZtOiBBZGQgc3VwcG9ydCBmb3IgY2FjaGV2b2wgYW5kIGludGVncml0eSBsdgoKbHYg
bWF0Y2hpbmcgbXVzdCBiZSBkb25lIGFmdGVyIHByb2Nlc3NpbmcgdGhlIGlnbm9yZWQgZmVhdHVy
ZQppbmRpcmVjdGlvbnMsIGFzIGludGVncml0eSB2b2x1bWVzICYgY2FjaGVzIG1heSBoYXZlIHNl
dmVyYWwgbGV2ZWxzCm9mIGluZGlyZWN0aW9uIHRoYXQgdGhlIHNlZ21lbnRzIG11c3QgYmUgc2hp
ZnRlZCB0aHJvdWdoLgoKcHYgbWF0Y2hpbmcgbXVzdCBiZSBjb21wbGV0ZWx5IGZpbmlzaGVkIGJl
Zm9yZSB2YWxpZGF0aW5nIGEKdm9sdW1lLCBvdGhlcndpc2UgcmVmZXJlbmNlZCByYWlkIHN0cmlw
ZXMgbWF5IG5vdCBoYXZlIHB2CmRhdGEgYXBwbGllZCB5ZXQKClRoaXMgcGF0Y2ggY29udGFpbnMg
YSBjaGFuZ2UgcmVxdWVzdGVkIGJ5IERhbmllbCBLaXBlciB0byB1c2UKYSBudWxsIGNoYXJhY3Rl
ciBpbnN0ZWFkIG9mIGFuIGludGVnZXIgemVybyB0byB0ZXJtaW5hdGUgc3RyaW5ncwoKU2lnbmVk
LW9mZi1ieTogUGF0cmljayBQbGVuZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyB8ICA2ICsrLQogZ3J1Yi1jb3JlL2Rpc2svbHZtLmMg
ICAgICAgIHwgODggKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLQogMiBmaWxl
cyBjaGFuZ2VkLCA1OSBpbnNlcnRpb25zKCspLCAzNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVy
LmMKaW5kZXggMjFlMjM5NTExLi5kYzNiZDk0M2IgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNr
L2Rpc2tmaWx0ZXIuYworKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKQEAgLTk2Niw4
ICs5NjYsNiBAQCBncnViX2Rpc2tmaWx0ZXJfdmdfcmVnaXN0ZXIgKHN0cnVjdCBncnViX2Rpc2tm
aWx0ZXJfdmcgKnZnKQogCiAgIGZvciAobHYgPSB2Zy0+bHZzOyBsdjsgbHYgPSBsdi0+bmV4dCkK
ICAgICB7Ci0gICAgICBncnViX2Vycl90IGVycjsKLQogICAgICAgLyogUkFJRCAxIGFuZCBzaW5n
bGUtZGlzayBSQUlEIDAgZG9uJ3QgdXNlIGEgY2h1bmtzaXplIGJ1dCBjb2RlCiAgICAgICAgICBh
c3N1bWVzIG9uZSBzbyBzZXQgb25lLiAqLwogICAgICAgZm9yIChpID0gMDsgaSA8IGx2LT5zZWdt
ZW50X2NvdW50OyBpKyspCkBAIC05NzksNiArOTc3LDEwIEBAIGdydWJfZGlza2ZpbHRlcl92Z19y
ZWdpc3RlciAoc3RydWN0IGdydWJfZGlza2ZpbHRlcl92ZyAqdmcpCiAJICAgICAgJiYgbHYtPnNl
Z21lbnRzW2ldLnN0cmlwZV9zaXplID09IDApCiAJICAgIGx2LT5zZWdtZW50c1tpXS5zdHJpcGVf
c2l6ZSA9IDY0OwogCX0KKyAgICB9CisgIGZvciAobHYgPSB2Zy0+bHZzOyBsdjsgbHYgPSBsdi0+
bmV4dCkKKyAgICB7CisgICAgICBncnViX2Vycl90IGVycjsKIAogICAgICAgZXJyID0gdmFsaWRh
dGVfbHYobHYpOwogICAgICAgaWYgKGVycikKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2
bS5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKaW5kZXggMTBiYzk2NWE0Li4wMjIwODkwN2QgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2x2bS5jCisrKyBiL2dydWItY29yZS9kaXNrL2x2bS5j
CkBAIC04MDUsMTMgKzgwNSwyOSBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ss
CiAJCQkgIHNlZy0+bm9kZXNbc2VnLT5ub2RlX2NvdW50IC0gMV0ubmFtZSA9IHRtcDsKIAkJCX0K
IAkJICAgIH0KLQkJICBlbHNlIGlmIChncnViX21lbWNtcCAocCwgImNhY2hlXCIiLAotCQkJCSAg
IHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDApCisJCSAgLyoKKwkJICAgKiBDYWNoZSBhbmQg
aW50ZWdyaXR5IExWcyBoYXZlIGV4dHJhIHBhcnRzIHRoYXQKKwkJICAgKiB3ZSBjYW4gaWdub3Jl
IGZvciBvdXIgcmVhZC1vbmx5IGFjY2VzcworCQkgICAqLworCQkgIGVsc2UgaWYgKGdydWJfc3Ry
bmNtcCAocCwgImNhY2hlXCIiLAorCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDAK
KwkJCQkgICB8fCBncnViX3N0cm5jbXAgKHAsICJjYWNoZStDQUNIRV9VU0VTX0NBQ0hFVk9MXCIi
LAorCQkJCSAgIHNpemVvZiAoImNhY2hlK0NBQ0hFX1VTRVNfQ0FDSEVWT0xcIiIpIC0gMSkgPT0g
MAorCQkJCSAgIHx8IGdydWJfc3RybmNtcCAocCwgImludGVncml0eVwiIiwKKwkJCQkgICBzaXpl
b2YgKCJpbnRlZ3JpdHlcIiIpIC0gMSkgPT0gMCkKIAkJICAgIHsKIAkJICAgICAgc3RydWN0IGln
bm9yZWRfZmVhdHVyZV9sdiAqaWdub3JlZF9mZWF0dXJlID0gTlVMTDsKIAogCQkgICAgICBjaGFy
ICpwMiwgKnAzOwogCQkgICAgICBncnViX3NpemVfdCBzejsKKyNpZmRlZiBHUlVCX1VUSUwKKwkJ
ICAgICAgcDIgPSBncnViX3N0cmNociAocCwgJyInKTsKKwkJICAgICAgaWYgKHAyKQorCQkJKnAy
ID0gJ1wwJzsKKwkJICAgICAgZ3J1Yl91dGlsX2luZm8gKCJJZ25vcmluZyBleHRyYSBtZXRhZGF0
YSB0eXBlICclcycgZm9yICVzIiwgcCwgbHYtPm5hbWUpOworCQkgICAgICBpZiAocDIpCisJCQkq
cDIgPSciJzsKKyNlbmRpZgogCiAJCSAgICAgIGlnbm9yZWRfZmVhdHVyZSA9IGdydWJfemFsbG9j
IChzaXplb2YgKCppZ25vcmVkX2ZlYXR1cmUpKTsKIAkJICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1
cmUpCkBAIC04OTIsNyArOTA4LDcgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNr
LAogCQkgICAgICBjaGFyICpwMjsKIAkJICAgICAgcDIgPSBncnViX3N0cmNociAocCwgJyInKTsK
IAkJICAgICAgaWYgKHAyKQotCQkJKnAyID0gMDsKKwkJCSpwMiA9ICdcMCc7CiAJCSAgICAgIGdy
dWJfdXRpbF9pbmZvICgidW5rbm93biBMVk0gdHlwZSAlcyIsIHApOwogCQkgICAgICBpZiAocDIp
CiAJCQkqcDIgPSciJzsKQEAgLTkzNiwzNiArOTUyLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnVi
X2Rpc2tfdCBkaXNrLAogCSAgICB9CiAJfQogCi0gICAgICAvKiBNYXRjaCBsdnMuICAqLwotICAg
ICAgewotCXN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2MTsKLQlzdHJ1Y3QgZ3J1Yl9kaXNr
ZmlsdGVyX2x2ICpsdjI7Ci0JZm9yIChsdjEgPSB2Zy0+bHZzOyBsdjE7IGx2MSA9IGx2MS0+bmV4
dCkKLQkgIGZvciAoaSA9IDA7IGkgPCBsdjEtPnNlZ21lbnRfY291bnQ7IGkrKykKLQkgICAgZm9y
IChqID0gMDsgaiA8IGx2MS0+c2VnbWVudHNbaV0ubm9kZV9jb3VudDsgaisrKQotCSAgICAgIHsK
LQkJaWYgKHZnLT5wdnMpCi0JCSAgZm9yIChwdiA9IHZnLT5wdnM7IHB2OyBwdiA9IHB2LT5uZXh0
KQotCQkgICAgewotCQkgICAgICBpZiAoISBncnViX3N0cmNtcCAocHYtPm5hbWUsCi0JCQkJCSBs
djEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLm5hbWUpKQotCQkJewotCQkJICBsdjEtPnNlZ21lbnRz
W2ldLm5vZGVzW2pdLnB2ID0gcHY7Ci0JCQkgIGJyZWFrOwotCQkJfQotCQkgICAgfQotCQlpZiAo
bHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9PSBOVUxMKQotCQkgIGZvciAobHYyID0gdmct
Pmx2czsgbHYyOyBsdjIgPSBsdjItPm5leHQpCi0JCSAgICB7Ci0JCSAgICAgIGlmIChsdjEgPT0g
bHYyKQotCQkgICAgICAgIGNvbnRpbnVlOwotCQkgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGx2Mi0+
bmFtZSwKLQkJCQkgICAgICAgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSA9PSAwKQot
CQkJbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5sdiA9IGx2MjsKLQkJICAgIH0KLQkgICAgICB9
Ci0KLSAgICAgIH0KIAogICAgICAgewogCXN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKmlnbm9y
ZWRfZmVhdHVyZTsKQEAgLTEwMTQsOSArMTAwMCw0NSBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJf
ZGlza190IGRpc2ssCiAJCSAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2ID0gTlVMTDsKIAkJICB9CiAJ
ICAgICAgfQorCQkgIGVsc2UKKwkJICB7CisjaWZkZWYgR1JVQl9VVElMCisJCSAgICAgIGdydWJf
dXRpbF9pbmZvICgiQ291bGRuJ3QgZmluZCBMVk0gcGFydCBvZiBpZ25vcmVkIGZlYXR1cmUgb24g
JXMiLCBpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbik7CisjZW5kaWYKKwkJICB9CiAJICB9CiAgICAg
ICB9CiAKKyAgICAgIC8qIE1hdGNoIGx2cy4gTXVzdCBiZSBkb25lIGFmdGVyIGNhY2hlIGFuZCBp
bnRlZ3JpdHkgYXJlIGZvdW5kICAqLworICAgICAgeworCXN0cnVjdCBncnViX2Rpc2tmaWx0ZXJf
bHYgKmx2MTsKKwlzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjI7CisJZm9yIChsdjEgPSB2
Zy0+bHZzOyBsdjE7IGx2MSA9IGx2MS0+bmV4dCkKKwkgIGZvciAoaSA9IDA7IGkgPCBsdjEtPnNl
Z21lbnRfY291bnQ7IGkrKykKKwkgICAgZm9yIChqID0gMDsgaiA8IGx2MS0+c2VnbWVudHNbaV0u
bm9kZV9jb3VudDsgaisrKQorCSAgICAgIHsKKwkJaWYgKHZnLT5wdnMpCisJCSAgZm9yIChwdiA9
IHZnLT5wdnM7IHB2OyBwdiA9IHB2LT5uZXh0KQorCQkgICAgeworCQkgICAgICBpZiAoISBncnVi
X3N0cmNtcCAocHYtPm5hbWUsCisJCQkJCSBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLm5hbWUp
KQorCQkJeworCQkJICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLnB2ID0gcHY7CisJCQkgIGJy
ZWFrOworCQkJfQorCQkgICAgfQorCQlpZiAobHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9
PSBOVUxMKQorCQkgIGZvciAobHYyID0gdmctPmx2czsgbHYyOyBsdjIgPSBsdjItPm5leHQpCisJ
CSAgICB7CisJCSAgICAgIGlmIChsdjEgPT0gbHYyKQorCQkgICAgICAgIGNvbnRpbnVlOworCQkg
ICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGx2Mi0+bmFtZSwKKwkJCQkgICAgICAgbHYxLT5zZWdtZW50
c1tpXS5ub2Rlc1tqXS5uYW1lKSA9PSAwKQorCQkJbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5s
diA9IGx2MjsKKwkJICAgIH0KKwkgICAgICB9CisgICAgICB9CisKIAkgIGdydWJfbHZtX2ZyZWVf
aWdub3JlZF9mZWF0dXJlX2x2cyAoaWdub3JlZF9mZWF0dXJlX2x2cyk7CiAgICAgICBpZiAoZ3J1
Yl9kaXNrZmlsdGVyX3ZnX3JlZ2lzdGVyICh2ZykpCiAJZ290byBmYWlsNDsKLS0gCjIuMzkuMgoK
--00000000000015981d061f9a1ed8
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000015981d061f9a1ed8--

