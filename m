Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01ED0E7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:39:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK7CW-0004HF-IA; Sat, 07 Dec 2024 21:39:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7CU-0004Gs-HT
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:39:14 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7CS-0006Fi-Pe
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:39:14 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-434a2f3bae4so34949275e9.3
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625551; x=1734230351; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ZNJNBf6bMBHC+V7HykiWT/brSkewDhXBfdVRR2vk/5E=;
 b=XunZNBFlfBwPvsyUsl9Uc/aytq+TqQob2+HeHCguxN2pOtXDZyZq6SLADSGdO7Yv9P
 DiV451FN0Xm0lo6Hi5rlg4EXqzSWNaK8n2ekm1WcuKz+d5eluYHWvMgEgFeswlmYlotL
 yr9VcUJpb6wVgoyQw6x1XPNuogDVayMd1BVv2y9FTYbgGA9lPoWUFp5Jt/7j1IuggQhe
 ShGRq82Icu7X073eFSr7L6f5Q8pQXGpe8YmxOuPHNEp9mOFxyjo7w3NqKsNtzJoXuMnv
 MDzxrEt3VkwIRmaOLWLnJtS9ShiIHL4SoinPXqy25Llz8Xf/hAqsLX3oembMizjNMY6Q
 yG5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625551; x=1734230351;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ZNJNBf6bMBHC+V7HykiWT/brSkewDhXBfdVRR2vk/5E=;
 b=doi+nbVAWDdQaMsigplKxAfLEcoPxe9lbU1oEmbIflAk7zaN2EGLDcKuvMOtxZd3rg
 g0c2Ytv1sksUEDYTU/CliZYOmrNtI2/87pcix4AQdJ2kkNwZLiqRHClje8mFVQLuRj81
 YweFdZ6DF/nLMH3THaNqObNSc40Bpf7Terzur6n+ESzeyIZNz14SiutNDyvQ4z3lk8bz
 k5wr6J1yH4VXorPsSHsbBhYavxorhiteBEsHlq1NXvXfpJiR9mLSbvyns0A8Z/0cQEKm
 3fagZtBNI/A1K3rVuS0hoAeJYKpEfBWz43EpuTSCR80/bKvekO1G2mjRvoCIw9Oij+oq
 LwUQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWzQu0KjrwrKmdBysgrRmp72DSLqQBDTgtEK0Qg9DmvuYozFwQB8uweSrPviO6RRuosJsezk3HOnSHg@gnu.org
X-Gm-Message-State: AOJu0Yw1I41Oppx+M0KRhBC6nKmHS848HlzChXVTFY1IC+s35nIvXQN2
 G4iQKtHWdwaYFt5fXIePXaKJw2/PV77C3UNAmDmCXdoY8C4A5mjkaMP+2816x6DbcTZyycHM86j
 uhf/bgh01OGfDVX3j0pGGyfJ8/n0=
X-Gm-Gg: ASbGncsbL/BRauxWvMoFZwe01AOu4mWXRn8J8YS9Ah7J/HLXR4IGgWsA9iaeMOLozSO
 gxo5Qp9J6kZ8oj+kISWyqsGwlK1Ge1PrVfq9I9wYalOsd4vTFjCoz7Y8zP+O7Mg==
X-Google-Smtp-Source: AGHT+IGdkRjfxDUqIo5T3e5W0wtzxQVElBWHXML6dzr5GbYr1pHsB/JqhuD327pDBGEyz+kjKahAbUuqbl67ffDQXKU=
X-Received: by 2002:a05:600c:1f81:b0:434:a7e3:db5c with SMTP id
 5b1f17b1804b1-434ddeb48aemr62533285e9.11.1733625550973; Sat, 07 Dec 2024
 18:39:10 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:38:59 -0500
Message-ID: <CAOCpoWcWRfC66s29gZGAQLvgmpeHFZdnOMHxMqXFRkYT3tzRVQ@mail.gmail.com>
Subject: [PATCH 4/6 v12] lvm: Add support for integrity lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000023cbe00628b927fb"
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

--00000000000023cbe00628b927fb
Content-Type: text/plain; charset="UTF-8"

lv matching must be done after processing the ignored feature
indirections, as integrity volumes & caches may have several levels
of indirection that the segments must be shifted through.

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 70 ++++++++++++++++++++++++--------------------
 1 file changed, 38 insertions(+), 32 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 286132d74..9c9386751 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -805,8 +805,14 @@ grub_lvm_detect (grub_disk_t disk,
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

@@ -936,36 +942,6 @@ grub_lvm_detect (grub_disk_t disk,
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
@@ -1017,6 +993,36 @@ grub_lvm_detect (grub_disk_t disk,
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

--00000000000023cbe00628b927fb
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0004-lvm-Add-support-for-integrity-lv.patch"
Content-Disposition: attachment; 
	filename="0004-lvm-Add-support-for-integrity-lv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4ezufeg0>
X-Attachment-Id: f_m4ezufeg0

RnJvbSBiZjJjOGQzNzU1NWQzYjA0ODgzMGIzMmM2YzdmZDM3OTgyZTgxMTBhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFNhdCwgNyBEZWMgMjAyNCAyMToxNzozNSAtMDUwMApTdWJqZWN0OiBbUEFUQ0gg
NC82XSBsdm06IEFkZCBzdXBwb3J0IGZvciBpbnRlZ3JpdHkgbHYKCmx2IG1hdGNoaW5nIG11c3Qg
YmUgZG9uZSBhZnRlciBwcm9jZXNzaW5nIHRoZSBpZ25vcmVkIGZlYXR1cmUKaW5kaXJlY3Rpb25z
LCBhcyBpbnRlZ3JpdHkgdm9sdW1lcyAmIGNhY2hlcyBtYXkgaGF2ZSBzZXZlcmFsIGxldmVscwpv
ZiBpbmRpcmVjdGlvbiB0aGF0IHRoZSBzZWdtZW50cyBtdXN0IGJlIHNoaWZ0ZWQgdGhyb3VnaC4K
ClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4K
LS0tCiBncnViLWNvcmUvZGlzay9sdm0uYyB8IDcwICsrKysrKysrKysrKysrKysrKysrKysrKy0t
LS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMzggaW5zZXJ0aW9ucygrKSwgMzIg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNv
cmUvZGlzay9sdm0uYwppbmRleCAyODYxMzJkNzQuLjljOTM4Njc1MSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2Rpc2svbHZtLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKQEAgLTgwNSw4ICs4
MDUsMTQgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkJICBzZWctPm5v
ZGVzW3NlZy0+bm9kZV9jb3VudCAtIDFdLm5hbWUgPSB0bXA7CiAJCQl9CiAJCSAgICB9Ci0JCSAg
ZWxzZSBpZiAoZ3J1Yl9tZW1jbXAgKHAsICJjYWNoZVwiIiwKLQkJCQkgICBzaXplb2YgKCJjYWNo
ZVwiIikgLSAxKSA9PSAwKQorCQkgIC8qCisJCSAgICogQ2FjaGUgYW5kIGludGVncml0eSBMVnMg
aGF2ZSBleHRyYSBwYXJ0cyB0aGF0CisJCSAgICogd2UgY2FuIGlnbm9yZSBmb3Igb3VyIHJlYWQt
b25seSBhY2Nlc3MKKwkJICAgKi8KKwkJICBlbHNlIGlmIChncnViX3N0cm5jbXAgKHAsICJjYWNo
ZVwiIiwKKwkJCQkgICBzaXplb2YgKCJjYWNoZVwiIikgLSAxKSA9PSAwCisJCQkJICAgfHwgZ3J1
Yl9zdHJuY21wIChwLCAiaW50ZWdyaXR5XCIiLAorCQkJCSAgIHNpemVvZiAoImludGVncml0eVwi
IikgLSAxKSA9PSAwKQogCQkgICAgewogCQkgICAgICBzdHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2
ICppZ25vcmVkX2ZlYXR1cmUgPSBOVUxMOwogCkBAIC05MzYsMzYgKzk0Miw2IEBAIGdydWJfbHZt
X2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkgICAgfQogCX0KIAotICAgICAgLyogTWF0Y2gg
bHZzLiAgKi8KLSAgICAgIHsKLQlzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdjE7Ci0Jc3Ry
dWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYyOwotCWZvciAobHYxID0gdmctPmx2czsgbHYxOyBs
djEgPSBsdjEtPm5leHQpCi0JICBmb3IgKGkgPSAwOyBpIDwgbHYxLT5zZWdtZW50X2NvdW50OyBp
KyspCi0JICAgIGZvciAoaiA9IDA7IGogPCBsdjEtPnNlZ21lbnRzW2ldLm5vZGVfY291bnQ7IGor
KykKLQkgICAgICB7Ci0JCWlmICh2Zy0+cHZzKQotCQkgIGZvciAocHYgPSB2Zy0+cHZzOyBwdjsg
cHYgPSBwdi0+bmV4dCkKLQkJICAgIHsKLQkJICAgICAgaWYgKCEgZ3J1Yl9zdHJjbXAgKHB2LT5u
YW1lLAotCQkJCQkgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSkKLQkJCXsKLQkJCSAg
bHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9IHB2OwotCQkJICBicmVhazsKLQkJCX0KLQkJ
ICAgIH0KLQkJaWYgKGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ucHYgPT0gTlVMTCkKLQkJICBm
b3IgKGx2MiA9IHZnLT5sdnM7IGx2MjsgbHYyID0gbHYyLT5uZXh0KQotCQkgICAgewotCQkgICAg
ICBpZiAobHYxID09IGx2MikKLQkJICAgICAgICBjb250aW51ZTsKLQkJICAgICAgaWYgKGdydWJf
c3RyY21wIChsdjItPm5hbWUsCi0JCQkJICAgICAgIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0u
bmFtZSkgPT0gMCkKLQkJCWx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ubHYgPSBsdjI7Ci0JCSAg
ICB9Ci0JICAgICAgfQotCi0gICAgICB9CiAKICAgICAgIHsKIAlzdHJ1Y3QgaWdub3JlZF9mZWF0
dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmU7CkBAIC0xMDE3LDYgKzk5MywzNiBAQCBncnViX2x2bV9k
ZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAJICB9CiAgICAgICB9CiAKKyAgICAgIC8qIE1hdGNo
IGx2cy4gTXVzdCBiZSBkb25lIGFmdGVyIGNhY2hlIGFuZCBpbnRlZ3JpdHkgYXJlIGZvdW5kICAq
LworICAgICAgeworCXN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2MTsKKwlzdHJ1Y3QgZ3J1
Yl9kaXNrZmlsdGVyX2x2ICpsdjI7CisJZm9yIChsdjEgPSB2Zy0+bHZzOyBsdjE7IGx2MSA9IGx2
MS0+bmV4dCkKKwkgIGZvciAoaSA9IDA7IGkgPCBsdjEtPnNlZ21lbnRfY291bnQ7IGkrKykKKwkg
ICAgZm9yIChqID0gMDsgaiA8IGx2MS0+c2VnbWVudHNbaV0ubm9kZV9jb3VudDsgaisrKQorCSAg
ICAgIHsKKwkJaWYgKHZnLT5wdnMpCisJCSAgZm9yIChwdiA9IHZnLT5wdnM7IHB2OyBwdiA9IHB2
LT5uZXh0KQorCQkgICAgeworCQkgICAgICBpZiAoISBncnViX3N0cmNtcCAocHYtPm5hbWUsCisJ
CQkJCSBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLm5hbWUpKQorCQkJeworCQkJICBsdjEtPnNl
Z21lbnRzW2ldLm5vZGVzW2pdLnB2ID0gcHY7CisJCQkgIGJyZWFrOworCQkJfQorCQkgICAgfQor
CQlpZiAobHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5wdiA9PSBOVUxMKQorCQkgIGZvciAobHYy
ID0gdmctPmx2czsgbHYyOyBsdjIgPSBsdjItPm5leHQpCisJCSAgICB7CisJCSAgICAgIGlmIChs
djEgPT0gbHYyKQorCQkgICAgICAgIGNvbnRpbnVlOworCQkgICAgICBpZiAoZ3J1Yl9zdHJjbXAg
KGx2Mi0+bmFtZSwKKwkJCQkgICAgICAgbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5uYW1lKSA9
PSAwKQorCQkJbHYxLT5zZWdtZW50c1tpXS5ub2Rlc1tqXS5sdiA9IGx2MjsKKwkJICAgIH0KKwkg
ICAgICB9CisgICAgICB9CisKIAkgIGdydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJlX2x2cyAo
aWdub3JlZF9mZWF0dXJlX2x2cyk7CiAgICAgICBpZiAoZ3J1Yl9kaXNrZmlsdGVyX3ZnX3JlZ2lz
dGVyICh2ZykpCiAJZ290byBmYWlsNDsKLS0gCjIuMzkuNQoK
--00000000000023cbe00628b927fb
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000023cbe00628b927fb--

