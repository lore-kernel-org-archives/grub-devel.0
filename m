Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D878EC52D7C
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 00:51:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1se2E4-0001nx-84; Tue, 13 Aug 2024 20:50:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se2Dw-0001nD-JF
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:50:49 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1se2Du-0003N2-Rp
 for grub-devel@gnu.org; Tue, 13 Aug 2024 20:50:48 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3685b3dbcdcso3679583f8f.3
 for <grub-devel@gnu.org>; Tue, 13 Aug 2024 17:50:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723596645; x=1724201445; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=z3fYR0doBkq5FFbDK/4uRFkT8DN4YLSduYj+wwi19g0=;
 b=bQfC1efZHrH5XEH2cPxbeAG0EL//kRp4kkcF9I4w3IZOqg9vdnfAqKYTaLqLsvHYNB
 My1wfpkZcCZGeBAcUwnPYz+pRWujKJ7bZ52u2KcRmPwiTAYIFEi5vPsqUlpJFuYtUI91
 zZY0CzqT7D36EKQm4Cl+UAcIQ/A/m9e3t74DYCjNclKRaz4YlnpFsqYlk3XthSUShCQA
 Nxoe6NfiJdcBwEwseIfhKGTTL/Sr9ZPJxebWtJ2jr4Z419IxAqM0k2B9nL4ODNanvCrD
 0DedWc7GwuuyBM+YcoztrlxzceX5FEuZHhsq78nWcB+v9dSiaRBzZ6XXd4F0CzcYQkxd
 Hm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723596645; x=1724201445;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=z3fYR0doBkq5FFbDK/4uRFkT8DN4YLSduYj+wwi19g0=;
 b=Gg3kwspqn6JRAHhcYvOfNrLmiAKRX2j6A03XNMLU3K0uQ/HsZSrufR4SYPQAUHs7A/
 MbFmWw0y2X3ECVuagpOJ2aTCEwaolC6CdGeC5rH45loD8zGK3LqRDCpODW6+Y9JipZ0K
 4Aws0oKPYSDA7J5xRJnp6aLREiLSvtrCza3JgPVKNne77lIKR4fxbaiK9KKzncKjUBof
 HVyatyhoKOe6W/l9Utz8XE4xXyZWIvf+QYY0fp6LLx0Hx/WnPwUTM7Z4ocMhrvEV9oRL
 28UMgyzzNjwYnMMbw9to/nIExyKRnCGLrhpgYSNliCMqkoeg8wtekEFh6iVNp1HBVY6D
 zYvg==
X-Gm-Message-State: AOJu0Yyge9JcFFz0dK+FRYVuT4sEuVDsEbpjr77SCxWyE7hVUHkgiXza
 M+1OOkYh/CZOZ83oF6unX7l2E/l5j76oYpZFyUbLwx1bB//f8qWp28HqoNBpUWeZAFuexdr8CVt
 0VPWdmsOMn7gdR8tahA6/1Lrc9bqxbrgX
X-Google-Smtp-Source: AGHT+IEWzCSkXhe0XTNySFUsErdK0QCAra31mirfjk3kGcr4g5gsCVpOUSqet6GRp7rb2iAYi4i8zfWvsIB7IqR8qvw=
X-Received: by 2002:adf:a315:0:b0:367:8e53:7fd7 with SMTP id
 ffacd0b85a97d-3717778ec82mr718843f8f.28.1723596644702; Tue, 13 Aug 2024
 17:50:44 -0700 (PDT)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Tue, 13 Aug 2024 20:50:33 -0400
Message-ID: <CAOCpoWecx5-3sxgDJVwqAwh-7wk9aZq6Jm_3LgwW=qfF8Kbh2g@mail.gmail.com>
Subject: [PATCH 2/3 v8] disk/lvm: Remove unused cache_poo
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000bef299061f9a1d77"
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=simonpatp@gmail.com; helo=mail-wr1-x429.google.com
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

--000000000000bef299061f9a1d77
Content-Type: text/plain; charset="UTF-8"

cache_pool is never read or used, remove it

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 442a9fc96..10bc965a4 100644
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
2.39.2

--000000000000bef299061f9a1d77
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Disposition: attachment; 
	filename="0002-disk-lvm-Remove-unused-cache_pool.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lzt4uu290>
X-Attachment-Id: f_lzt4uu290

RnJvbSAwYWU4NWZkYWI1N2VlZWE1OGQyNzU5NjJmOTYwOGQ5YTlmZTZkYTU3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFR1ZSwgMTMgQXVnIDIwMjQgMjA6MTU6MzcgLTA0MDAKU3ViamVjdDogW1BBVENI
IDIvM10gZGlzay9sdm06IFJlbW92ZSB1bnVzZWQgY2FjaGVfcG9vbAoKY2FjaGVfcG9vbCBpcyBu
ZXZlciByZWFkIG9yIHVzZWQsIHJlbW92ZSBpdAoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVu
ZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwg
MjUgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI1IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2sv
bHZtLmMKaW5kZXggNDQyYTlmYzk2Li4xMGJjOTY1YTQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9k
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
KGlnbm9yZWRfZmVhdHVyZS0+bHYtPmZ1bGxuYW1lKTsKLS0gCjIuMzkuMgoK
--000000000000bef299061f9a1d77
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000bef299061f9a1d77--

