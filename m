Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0574AE94625
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:45:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbs0-0000wl-EJ; Mon, 09 Feb 2026 19:44:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrv-0000w9-0s
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:43 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrg-0001Ad-1u
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-8c6a7638f42so494966985a.2
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684266; x=1771289066; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=W0sGT9snZ+1vcM468Lj7MrWEEW4STrfw3oz1HGTxjKs=;
 b=X5akSfKBXXz6T9xobtUFayyZgCps4gqaj2zIAakcvneZSNxGhrdgxgk/Wox3eqJfDV
 +mEh4F9M9AyO1Ee9YO01edNkKHxiVS+BCClcJ7Z1SprHwRgqp/PKtCbKMhZ6aXQby8TT
 RSYxNAAxhq3kqapTCQdNwgQzCWw9lvK2ByfDLwPfNBB+z3ApCNjCNXdeEbHzpTYi3ztA
 hTVTMZUtL6HOxXrcFsEUg6aWJ9JOyNbypMbAJ0rUIXgP8s94mhgoLRWcB3BEsDC4ltli
 CcbyLBCgZAoe90tEUb+mjVtrvXyUVqhv+dI6o4RwKjqTl5QEWD1NgBZLn+siNeblPQby
 1/aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684266; x=1771289066;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=W0sGT9snZ+1vcM468Lj7MrWEEW4STrfw3oz1HGTxjKs=;
 b=b0iaEBrsEgTAlEh/LH2gI5+zHS47Q6iwRzaznWGp8TAq8z0cRGXs8bm5uMZ97/lY8y
 gyNJKdxG1te/QUF05afPUqOSIs1tg/03S3QryXAzFgLO9GzXxknjpJ/Pk7UWw5at35/w
 r5Z5nGXadOH7MKsgoz9g9DLZvgvwxrUOORJE3Y8MmSl9QBRzqBTZpTMgNZ/ZOK/77CZa
 by0SMqEC/imb359reR+dBDDqHCwEb3leXZ+dGjM/8pa1fwSWClBeLScgy4agmyGDXvo8
 SBIV8TUA3qAsoExKkuNBkpCtNIs8Tocijla+J4dr4WwUJ3I2gejJ4HZ7B9MWuIfWJjjR
 6Uyw==
X-Gm-Message-State: AOJu0Ywxa66U+A79r3RD4CYJ640Oo+sQZKEV12W1Tg3PeZqm2OIsSuHB
 jJroAjgZ1hkfKvuCvtzxriELxYDnXihcNXbHmb/5/41h74mmKjFYz5PEYqyZsA==
X-Gm-Gg: AZuq6aIlCe1OxpjWOAWy3twBRjy5a1fibzTR5puuV6UfSd+xqQXuc4aIDRv0yCTvRXh
 nqsRYa3PjRz+BnQrojdq2jowf1r9wohxIGFoAiCvR69CzW4+/bWMVrzOVinNVPdme+cSRq3thbJ
 X4Id3H88hy5BynL9bo0HEXPxmJmZP5Q/5HeCmsOoGreY5cP6EmEvSHdbpzO8SeiOCfeBf5U5GTD
 IFYI4QLimIxKjBECiLXB0t6Trm/Tbt3dXLinPTSbYlz2a9xj19YWhqh5PnYWKDZRkgNE3HfEx5j
 cxef2JnnjwQ3YUpVcPwjoSL/lPYD7vganF5/P3Y7JHmS4NLOUc/R8HJ5iiZAcYTcX7YK7qVjjCr
 Dj2Oa//1eI3O6ocgELPToRG5W1J86iK67jKLa9lfPscnzBgju6mkXUwYwWucqi2qP1fNkH0VfLO
 QEY4zydi2ugkZNOWxU7ozcA8hEUWHVw+r00w==
X-Received: by 2002:a05:620a:7115:b0:8c7:806:386 with SMTP id
 af79cd13be357-8caef8dcccdmr1680458685a.34.1770684265954; 
 Mon, 09 Feb 2026 16:44:25 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:25 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 8/8] C23 fixes: fix strchr() and strrchr() handling
Date: Mon,  9 Feb 2026 19:43:36 -0500
Message-ID: <2d84f32b4c43abfd8e4bff7be222ff99fd6eec8e.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x72d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2l0aCBDMjMsIHN0cmNocigpIGFuZCBzdHJyY2hyKCkgY2FuIG5vdyByZXR1cm4gcmV0dXJuIGNv
bnN0YW50IGNoYXIgKgoqaWYqIHRoZSBmaXJzdCBhcmd1bWVudCB0byB0aGUgZnVuY3Rpb24gaXMg
YSBjb25zdCBjaGFyICouCgpUaGlzIGNoYW5nZSBpcyBpbXBsZW1lbnRlZCBpbiBnbGliYy0yLjQz
LgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4K
LS0tCiBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgfCAxNCArKysrKysrKy0tLS0tLQog
dXRpbC9wcm9iZS5jICAgICAgICAgICAgICAgICAgIHwgIDYgKysrLS0tCiB1dGlsL3Jlc29sdmUu
YyAgICAgICAgICAgICAgICAgfCAxMCArKysrKy0tLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDE2IGlu
c2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2Rl
cC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwppbmRleCAy
NGE0ZDVjOGQuLjFlYzUwOThhYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29m
cGF0aC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwpAQCAtNDg4LDggKzQ4
OCwxMCBAQCBjaGVja19oYmFfaWRlbnRpZmllcnMgKGNvbnN0IGNoYXIgKnN5c2ZzX3BhdGgsIGlu
dCAqdmVuZG9yLCBpbnQgKmRldmljZV9pZCkKIHN0YXRpYyB2b2lkCiBjaGVja19zYXMgKGNvbnN0
IGNoYXIgKnN5c2ZzX3BhdGgsIGludCAqdGd0LCB1bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJl
c3MpCiB7Ci0gIGNoYXIgKmVkID0gc3Ryc3RyIChzeXNmc19wYXRoLCAiZW5kX2RldmljZSIpOwot
ICBjaGFyICpwLCAqcSwgKnBhdGg7CisgIGNvbnN0IGNoYXIgKmVkID0gc3Ryc3RyIChzeXNmc19w
YXRoLCAiZW5kX2RldmljZSIpOworICBpbnQgZWRfbGVuOworICBjb25zdCBjaGFyICpxOworICBj
aGFyICpwLCAqcGF0aDsKICAgY2hhciBwaHlbMjFdOwogICBpbnQgZmQ7CiAgIHNpemVfdCBwYXRo
X3NpemU7CkBAIC01MDYsMTIgKzUwOCwxMiBAQCBjaGVja19zYXMgKGNvbnN0IGNoYXIgKnN5c2Zz
X3BhdGgsIGludCAqdGd0LCB1bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJlc3MpCiAgIHEgPSBl
ZDsKICAgd2hpbGUgKCpxICYmICpxICE9ICcvJykKICAgICBxKys7Ci0gICpxID0gJ1wwJzsKKyAg
ZWRfbGVuID0gKGludCkocSAtIGVkKTsKIAotICBwYXRoX3NpemUgPSAoc3RybGVuIChwKSArIHN0
cmxlbiAoZWQpCisgIHBhdGhfc2l6ZSA9IChzdHJsZW4gKHApICsgZWRfbGVuCiAJICAgICAgICsg
c2l6ZW9mICgiJXMvc2FzX2RldmljZS8lcy9waHlfaWRlbnRpZmllciIpKTsKICAgcGF0aCA9IHht
YWxsb2MgKHBhdGhfc2l6ZSk7Ci0gIHNucHJpbnRmIChwYXRoLCBwYXRoX3NpemUsICIlcy9zYXNf
ZGV2aWNlLyVzL3BoeV9pZGVudGlmaWVyIiwgcCwgZWQpOworICBzbnByaW50ZiAocGF0aCwgcGF0
aF9zaXplLCAiJXMvc2FzX2RldmljZS8lLipzL3BoeV9pZGVudGlmaWVyIiwgcCwgZWRfbGVuLCBl
ZCk7CiAgIGZkID0gb3BlbiAocGF0aCwgT19SRE9OTFkpOwogICBpZiAoZmQgPCAwKQogICAgIGdy
dWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgcGF0aCwgc3RyZXJyb3Ig
KGVycm5vKSk7CkBAIC01MjQsNyArNTI2LDcgQEAgY2hlY2tfc2FzIChjb25zdCBjaGFyICpzeXNm
c19wYXRoLCBpbnQgKnRndCwgdW5zaWduZWQgbG9uZyBpbnQgKnNhc19hZGRyZXNzKQogCiAgIHNz
Y2FuZiAocGh5LCAiJWQiLCB0Z3QpOwogCi0gIHNucHJpbnRmIChwYXRoLCBwYXRoX3NpemUsICIl
cy9zYXNfZGV2aWNlLyVzL3Nhc19hZGRyZXNzIiwgcCwgZWQpOworICBzbnByaW50ZiAocGF0aCwg
cGF0aF9zaXplLCAiJXMvc2FzX2RldmljZS8lLipzL3Nhc19hZGRyZXNzIiwgcCwgZWRfbGVuLCBl
ZCk7CiAgIGZkID0gb3BlbiAocGF0aCwgT19SRE9OTFkpOwogICBpZiAoZmQgPCAwKQogICAgIGdy
dWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgcGF0aCwgc3RyZXJyb3Ig
KGVycm5vKSk7CmRpZmYgLS1naXQgYS91dGlsL3Byb2JlLmMgYi91dGlsL3Byb2JlLmMKaW5kZXgg
ODFkOTFjZjU5Li5hOTE1OGQ2NDAgMTAwNjQ0Ci0tLSBhL3V0aWwvcHJvYmUuYworKysgYi91dGls
L3Byb2JlLmMKQEAgLTcwLDcgKzcwLDcgQEAgY2hhciAqCiBncnViX3V0aWxfZ3Vlc3NfYmlvc19k
cml2ZSAoY29uc3QgY2hhciAqb3JpZ19wYXRoKQogewogICBjaGFyICpjYW5vbjsKLSAgY2hhciAq
cHRyOworICBjb25zdCBjaGFyICpwdHI7CiAgIGNhbm9uID0gZ3J1Yl9jYW5vbmljYWxpemVfZmls
ZV9uYW1lIChvcmlnX3BhdGgpOwogICBpZiAoIWNhbm9uKQogICAgIHJldHVybiBOVUxMOwpAQCAt
OTksNyArOTksNyBAQCBjaGFyICoKIGdydWJfdXRpbF9ndWVzc19lZmlfZHJpdmUgKGNvbnN0IGNo
YXIgKm9yaWdfcGF0aCkKIHsKICAgY2hhciAqY2Fub247Ci0gIGNoYXIgKnB0cjsKKyAgY29uc3Qg
Y2hhciAqcHRyOwogICBjYW5vbiA9IGdydWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAob3JpZ19w
YXRoKTsKICAgaWYgKCFjYW5vbikKICAgICByZXR1cm4gTlVMTDsKQEAgLTEyOCw3ICsxMjgsNyBA
QCBjaGFyICoKIGdydWJfdXRpbF9ndWVzc19iYXJlbWV0YWxfZHJpdmUgKGNvbnN0IGNoYXIgKm9y
aWdfcGF0aCkKIHsKICAgY2hhciAqY2Fub247Ci0gIGNoYXIgKnB0cjsKKyAgY29uc3QgY2hhciAq
cHRyOwogICBjYW5vbiA9IGdydWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAob3JpZ19wYXRoKTsK
ICAgaWYgKCFjYW5vbikKICAgICByZXR1cm4gTlVMTDsKZGlmZiAtLWdpdCBhL3V0aWwvcmVzb2x2
ZS5jIGIvdXRpbC9yZXNvbHZlLmMKaW5kZXggYjZlMjYzMTJmLi4yNTQzNzkxOTUgMTAwNjQ0Ci0t
LSBhL3V0aWwvcmVzb2x2ZS5jCisrKyBiL3V0aWwvcmVzb2x2ZS5jCkBAIC0xMzgsMTIgKzEzOCwx
MiBAQCByZWFkX2RlcF9saXN0IChGSUxFICpmcCkKIHN0YXRpYyBjaGFyICoKIGdldF9tb2R1bGVf
bmFtZSAoY29uc3QgY2hhciAqc3RyKQogewotICBjaGFyICpiYXNlOwotICBjaGFyICpleHQ7Cisg
IGNvbnN0IGNoYXIgKmJhc2U7CisgIGNvbnN0IGNoYXIgKmV4dDsKIAogICBiYXNlID0gc3RycmNo
ciAoc3RyLCAnLycpOwogICBpZiAoISBiYXNlKQotICAgIGJhc2UgPSAoY2hhciAqKSBzdHI7Cisg
ICAgYmFzZSA9IHN0cjsKICAgZWxzZQogICAgIGJhc2UrKzsKIApAQCAtMTY0LDkgKzE2NCw5IEBA
IGdldF9tb2R1bGVfbmFtZSAoY29uc3QgY2hhciAqc3RyKQogc3RhdGljIGNoYXIgKgogZ2V0X21v
ZHVsZV9wYXRoIChjb25zdCBjaGFyICpwcmVmaXgsIGNvbnN0IGNoYXIgKnN0cikKIHsKLSAgY2hh
ciAqZGlyOworICBjb25zdCBjaGFyICpkaXI7CiAgIGNoYXIgKmJhc2U7Ci0gIGNoYXIgKmV4dDsK
KyAgY29uc3QgY2hhciAqZXh0OwogICBjaGFyICpyZXQ7CiAKICAgZXh0ID0gc3RycmNociAoc3Ry
LCAnLicpOwotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
