Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01063C27C53
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 19:35:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGOK4-0008Dy-Bn; Sun, 09 Jun 2024 15:35:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1sGOK2-0008Da-8u
 for grub-devel@gnu.org; Sun, 09 Jun 2024 15:35:22 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1sGOK0-0003L0-4W
 for grub-devel@gnu.org; Sun, 09 Jun 2024 15:35:22 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2ebe3bac675so3863141fa.1
 for <grub-devel@gnu.org>; Sun, 09 Jun 2024 12:35:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1717961718; x=1718566518; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rAzzKv0p3VisoCN+rLgRhxNY/Tg1yHNs3wmddvKkm8I=;
 b=ju6uqJxIzquLTAjbdGCa3LvQNd+ATqLJYzLEHPpjnqudu4uXxpdrQvYTerRqRsKWwj
 9ACTBp1uwibRKP7BUbLgSENlY6WajZQarHG2NyrGggbZjDKf0PG+IzxXeHcIDPCQqPW4
 0BErEKUNW7WcZwXSnD/qXT0uwSmSaKBVZfzYTR021KQJ2cmTOFNyqQ9kJ8Qcyjpoptyg
 a1x4RyFXBDwtKGDk2G43L1E9F/Dk2qycSwvvlGKD+Os8kgGxeJq8IGevNqEqa/9NYZcc
 0Wec50OTWQW/SFMUweIAPSwAtTJNKudKsgB5Xix8AGldNugkGRX1bN16Y/wjx+Xa6/rk
 C8dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717961718; x=1718566518;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rAzzKv0p3VisoCN+rLgRhxNY/Tg1yHNs3wmddvKkm8I=;
 b=KVXyD2fCgG6L39IMh27JzgsDWSoRogUODZuOBYshlVfZqD7Ei65NRR1cG8PiHXTl2S
 J9KNOyPDY5Zsnrk4k/odg3vMqXmXPNs5w4/WUZ8ToOHPH9V5lPT66+q3gmYvnC5W1ZZR
 hnaCY2xnZn48YLoz5ZQSc+qInT8ghKrWNADPmTBR1NVbegtjCCJkONBzcAErBb/9JWBV
 0kTJH3JKXpDiPdPwhIAHHCMyGQALENHov4gRW0u4jKju4brzt8W/yXCqm9+NEMT2SYnC
 rj2he0gpAlUTUCE4DGSVx4u58ZGYteVrL+uUbGtMtD4mXMNLbGG+DtbDYnlsnutHXAB1
 +YNQ==
X-Gm-Message-State: AOJu0Yx32vLCBEyYb7EAUXf9vquJyLlQHGehQPEcfnt8HP8D/VxGbfQ1
 VArFwT5wtvRJnFDaWDRCTZfrZmGg3e9Hi6Pek7zISRRFjzZh0MTqdT4gT4n+XcUf9Vb9YoZ3t1h
 iMiuamV7/kpp8eQy6zkd2IxVpFSj7cTUE
X-Google-Smtp-Source: AGHT+IE/lTTS1DKL8moiru6ioazPS6MsNNdwzYy8l/FX5BQbffUT0a/FIA2TgH4hPOosBlV47s1WqWFb0f2su8pPmaQ=
X-Received: by 2002:a2e:9805:0:b0:2ea:eb3f:5ebe with SMTP id
 38308e7fff4ca-2eaeb3f6152mr18062241fa.19.1717961717511; Sun, 09 Jun 2024
 12:35:17 -0700 (PDT)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sun, 9 Jun 2024 15:35:06 -0400
Message-ID: <CAOCpoWfRbjWZwsNHKNJuq86GDp7VrQfOxU0ECYwvEYwH0m=exA@mail.gmail.com>
Subject: [PATCH 2/2] lvm: Add support for cachevol and integrity lv
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000e91051061a7a21f2"
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x22f.google.com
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

--000000000000e91051061a7a21f2
Content-Type: text/plain; charset="UTF-8"

lv matching must be done after processing the ignored feature
indirections, as integrity volumes & caches may have several levels
of indirection that the segments must be shifted through.

pv matching must be completely finished before validating a
volume, otherwise referenced raid stripes may not have pv
data applied yet

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/diskfilter.c |  6 ++-
 grub-core/disk/lvm.c        | 85 +++++++++++++++++++++++--------------
 2 files changed, 57 insertions(+), 34 deletions(-)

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
index 10bc965a4..17e225596 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -805,13 +805,27 @@ grub_lvm_detect (grub_disk_t disk,
               seg->nodes[seg->node_count - 1].name = tmp;
             }
             }
+          /* Cache and integrity LVs have extra parts that
+           * we can ignore for our read-only access */
           else if (grub_memcmp (p, "cache\"",
-                   sizeof ("cache\"") - 1) == 0)
+                   sizeof ("cache\"") - 1) == 0
+                   || grub_memcmp (p, "cache+CACHE_USES_CACHEVOL\"",
+                   sizeof ("cache+CACHE_USES_CACHEVOL\"") - 1) == 0
+                   || grub_memcmp (p, "integrity\"",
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
@@ -1014,9 +998,46 @@ grub_lvm_detect (grub_disk_t disk,
             ignored_feature->lv = NULL;
           }
           }
+          else
+          {
+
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

--000000000000e91051061a7a21f2
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-lvm-Add-support-for-cachevol-and-integrity-lv.patch"
Content-Disposition: attachment; 
	filename="0002-lvm-Add-support-for-cachevol-and-integrity-lv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lx7xzxuf0>
X-Attachment-Id: f_lx7xzxuf0

RnJvbSBjZWY4ZTA3MWQzZGRiOGE0MDllNTMwMjNiOWZjOTg2NWFhNzdlN2NlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFN1biwgMTggRmViIDIwMjQgMTg6MzY6MDUgLTA1MDAKU3ViamVjdDogW1BBVENI
IDIvMl0gbHZtOiBBZGQgc3VwcG9ydCBmb3IgY2FjaGV2b2wgYW5kIGludGVncml0eSBsdgoKbHYg
bWF0Y2hpbmcgbXVzdCBiZSBkb25lIGFmdGVyIHByb2Nlc3NpbmcgdGhlIGlnbm9yZWQgZmVhdHVy
ZQppbmRpcmVjdGlvbnMsIGFzIGludGVncml0eSB2b2x1bWVzICYgY2FjaGVzIG1heSBoYXZlIHNl
dmVyYWwgbGV2ZWxzCm9mIGluZGlyZWN0aW9uIHRoYXQgdGhlIHNlZ21lbnRzIG11c3QgYmUgc2hp
ZnRlZCB0aHJvdWdoLgoKcHYgbWF0Y2hpbmcgbXVzdCBiZSBjb21wbGV0ZWx5IGZpbmlzaGVkIGJl
Zm9yZSB2YWxpZGF0aW5nIGEKdm9sdW1lLCBvdGhlcndpc2UgcmVmZXJlbmNlZCByYWlkIHN0cmlw
ZXMgbWF5IG5vdCBoYXZlIHB2CmRhdGEgYXBwbGllZCB5ZXQKClNpZ25lZC1vZmYtYnk6IFBhdHJp
Y2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9k
aXNrZmlsdGVyLmMgfCAgNiArKy0KIGdydWItY29yZS9kaXNrL2x2bS5jICAgICAgICB8IDg1ICsr
KysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgNTcg
aW5zZXJ0aW9ucygrKSwgMzQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rp
c2svZGlza2ZpbHRlci5jIGIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCmluZGV4IDIxZTIz
OTUxMS4uZGMzYmQ5NDNiIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMK
KysrIGIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCkBAIC05NjYsOCArOTY2LDYgQEAgZ3J1
Yl9kaXNrZmlsdGVyX3ZnX3JlZ2lzdGVyIChzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX3ZnICp2ZykK
IAogICBmb3IgKGx2ID0gdmctPmx2czsgbHY7IGx2ID0gbHYtPm5leHQpCiAgICAgewotICAgICAg
Z3J1Yl9lcnJfdCBlcnI7Ci0KICAgICAgIC8qIFJBSUQgMSBhbmQgc2luZ2xlLWRpc2sgUkFJRCAw
IGRvbid0IHVzZSBhIGNodW5rc2l6ZSBidXQgY29kZQogICAgICAgICAgYXNzdW1lcyBvbmUgc28g
c2V0IG9uZS4gKi8KICAgICAgIGZvciAoaSA9IDA7IGkgPCBsdi0+c2VnbWVudF9jb3VudDsgaSsr
KQpAQCAtOTc5LDYgKzk3NywxMCBAQCBncnViX2Rpc2tmaWx0ZXJfdmdfcmVnaXN0ZXIgKHN0cnVj
dCBncnViX2Rpc2tmaWx0ZXJfdmcgKnZnKQogCSAgICAgICYmIGx2LT5zZWdtZW50c1tpXS5zdHJp
cGVfc2l6ZSA9PSAwKQogCSAgICBsdi0+c2VnbWVudHNbaV0uc3RyaXBlX3NpemUgPSA2NDsKIAl9
CisgICAgfQorICBmb3IgKGx2ID0gdmctPmx2czsgbHY7IGx2ID0gbHYtPm5leHQpCisgICAgewor
ICAgICAgZ3J1Yl9lcnJfdCBlcnI7CiAKICAgICAgIGVyciA9IHZhbGlkYXRlX2x2KGx2KTsKICAg
ICAgIGlmIChlcnIpCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sdm0uYyBiL2dydWItY29y
ZS9kaXNrL2x2bS5jCmluZGV4IDEwYmM5NjVhNC4uMTdlMjI1NTk2IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvZGlzay9sdm0uYworKysgYi9ncnViLWNvcmUvZGlzay9sdm0uYwpAQCAtODA1LDEzICs4
MDUsMjcgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkJICBzZWctPm5v
ZGVzW3NlZy0+bm9kZV9jb3VudCAtIDFdLm5hbWUgPSB0bXA7CiAJCQl9CiAJCSAgICB9CisJCSAg
LyogQ2FjaGUgYW5kIGludGVncml0eSBMVnMgaGF2ZSBleHRyYSBwYXJ0cyB0aGF0CisJCSAgICog
d2UgY2FuIGlnbm9yZSBmb3Igb3VyIHJlYWQtb25seSBhY2Nlc3MgKi8KIAkJICBlbHNlIGlmIChn
cnViX21lbWNtcCAocCwgImNhY2hlXCIiLAotCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEp
ID09IDApCisJCQkJICAgc2l6ZW9mICgiY2FjaGVcIiIpIC0gMSkgPT0gMAorCQkJCSAgIHx8IGdy
dWJfbWVtY21wIChwLCAiY2FjaGUrQ0FDSEVfVVNFU19DQUNIRVZPTFwiIiwKKwkJCQkgICBzaXpl
b2YgKCJjYWNoZStDQUNIRV9VU0VTX0NBQ0hFVk9MXCIiKSAtIDEpID09IDAKKwkJCQkgICB8fCBn
cnViX21lbWNtcCAocCwgImludGVncml0eVwiIiwKKwkJCQkgICBzaXplb2YgKCJpbnRlZ3JpdHlc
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
LTEwMTQsOSArOTk4LDQ2IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJ
ICAgIGlnbm9yZWRfZmVhdHVyZS0+bHYgPSBOVUxMOwogCQkgIH0KIAkgICAgICB9CisJCSAgZWxz
ZQorCQkgIHsKKworI2lmZGVmIEdSVUJfVVRJTAorCQkgICAgICBncnViX3V0aWxfaW5mbyAoIkNv
dWxkbid0IGZpbmQgTFZNIHBhcnQgb2YgaWdub3JlZCBmZWF0dXJlIG9uICVzIiwgaWdub3JlZF9m
ZWF0dXJlLT5vcmlnaW4pOworI2VuZGlmCisJCSAgfQogCSAgfQogICAgICAgfQogCisgICAgICAv
KiBNYXRjaCBsdnMuIE11c3QgYmUgZG9uZSBhZnRlciBjYWNoZSBhbmQgaW50ZWdyaXR5IGFyZSBm
b3VuZCAgKi8KKyAgICAgIHsKKwlzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjE7CisJc3Ry
dWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYyOworCWZvciAobHYxID0gdmctPmx2czsgbHYxOyBs
djEgPSBsdjEtPm5leHQpCisJICBmb3IgKGkgPSAwOyBpIDwgbHYxLT5zZWdtZW50X2NvdW50OyBp
KyspCisJICAgIGZvciAoaiA9IDA7IGogPCBsdjEtPnNlZ21lbnRzW2ldLm5vZGVfY291bnQ7IGor
KykKKwkgICAgICB7CisJCWlmICh2Zy0+cHZzKQorCQkgIGZvciAocHYgPSB2Zy0+cHZzOyBwdjsg
cHYgPSBwdi0+bmV4dCkKKwkJICAgIHsKKwkJICAgICAgaWYgKCEgZ3J1Yl9zdHJjbXAgKHB2LT5u
YW1lLAorCQkJCQkgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSkKKwkJCXsKKwkJCSAg
bHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9IHB2OworCQkJICBicmVhazsKKwkJCX0KKwkJ
ICAgIH0KKwkJaWYgKGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ucHYgPT0gTlVMTCkKKwkJICBm
b3IgKGx2MiA9IHZnLT5sdnM7IGx2MjsgbHYyID0gbHYyLT5uZXh0KQorCQkgICAgeworCQkgICAg
ICBpZiAobHYxID09IGx2MikKKwkJICAgICAgICBjb250aW51ZTsKKwkJICAgICAgaWYgKGdydWJf
c3RyY21wIChsdjItPm5hbWUsCisJCQkJICAgICAgIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0u
bmFtZSkgPT0gMCkKKwkJCWx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ubHYgPSBsdjI7CisJCSAg
ICB9CisJICAgICAgfQorICAgICAgfQorCiAJICBncnViX2x2bV9mcmVlX2lnbm9yZWRfZmVhdHVy
ZV9sdnMgKGlnbm9yZWRfZmVhdHVyZV9sdnMpOwogICAgICAgaWYgKGdydWJfZGlza2ZpbHRlcl92
Z19yZWdpc3RlciAodmcpKQogCWdvdG8gZmFpbDQ7Ci0tIAoyLjM5LjIKCg==
--000000000000e91051061a7a21f2
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000e91051061a7a21f2--

