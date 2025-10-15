Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A30E1CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:03:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlT-0004ze-OM; Tue, 14 Oct 2025 23:01:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlJ-0004wE-8g
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:13 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rl4-00081K-S3
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:12 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3f0ae439b56so3614214f8f.3
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:00:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497255; x=1761102055; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UMJJGx+n+dHQg7I3iR6kyEVb6Pvcvm/bz3HciOt7ejQ=;
 b=bVANWjwozHKFO7NOcmpHhqCgRMtWzTUtzmufh8W3V6BSMOzpBEhPCUD1KDKTDUAbUy
 GPolPf06Dl7nAcD7fmpPvL1TvvCi5HKJrZhgLxO4LFJwYdbt4CLhXj2qMnnAr1rEtNl9
 xUuyrh21dmB+MnF1flag7jOqURTBTIqZjbbisVpDgTnLjgN9JewDnkA3Q/ndUMJVAwud
 JN+/gkwtigWpnJ4yiFHqr1VsAn+i2byN2dEbhHAdx7V4kpMUyVXMaj/Y/6Zjmp1XmaN1
 1J6O1st3L9Ub52B3TtUHpEQPZ0mg2pHYwXSOOu+cP5nUpQsH/TlU17GK7PvZ1g1QTeGO
 fKow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497255; x=1761102055;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UMJJGx+n+dHQg7I3iR6kyEVb6Pvcvm/bz3HciOt7ejQ=;
 b=UhotKC/m/FKkKvJiCQ2pG9ICEOl1ZhnhgHXeX6e847F9OoRDpApOeOzLNONkMIlmlk
 vm8SgfuzXlVaV521o593h2Ofgz2hBj8LTvKedmixbvQIGIfPE9o5u9a0ryQsD30wjG3V
 RvWkzoht7L6ZL0vQUyhK/mOKa05+rUW3LOqymcMrqN66frE+7XCChFCIWqarbWCM9TQT
 TcTbWmC+zPk9esjrAHWInqsZ7j5w+qsAxxX54RD2goIlBvMdwERJazd92EtCxWNQc4pt
 rpUnTeG96O+NYWydP4+UIVVaP44WBWCL5WpD6p+r4cthST622yilb/n9XBFjb3m05usn
 KwKA==
X-Gm-Message-State: AOJu0YwDnllGAZ9DtYjMEydvumDwOlMppS2Hewlya+tHr62bKlWH1sUK
 tJwW0u+W5uYQG8PJxu4kjqqjWMV3MaOihE1tbp1vboTv4BGymoqiFXLBWFuKHk2wZc25ZnRC/0W
 EQn6O
X-Gm-Gg: ASbGncuB4hLAQLaMHYkGRo2CqzEpX2o3lOzSCdvFTJzt8LT55E0Owem5vAvv5CLVIcb
 AF/2QcdNpP77yqfUcdwcLeofixx/sCbTyBy9Ot7+CbwgkcqsUpsHxkDn0iX9rcJhnuRJ/FCHwe4
 PqEyurGMiygFFzQfUD5ng7MZpzmGZWHQV56AYitLtZOOImlUz8WxZ7Apv44GMvX5TV+Nwp7CRSW
 iybiOcgqyO99bCInZ7GG01nbrotWj2cRUplMhMZqToqFqocs2/8W+ExbFRC4nRqrQN3hsBVtzXa
 i02I77CBfT9kpMVJUlH9O6mddykuMPsfBkEr5ny63X2FfUNL+u9R2fws2P0qw3m8MeBr61rd3TY
 5paXTp1O1NVOmQZ0RHKFSWsMAdKo+WsxVMlNqIGpriEZGKYaKkXVzkw0u+12nq/RZQyuzsjnKwi
 DAEr9gWQ==
X-Google-Smtp-Source: AGHT+IFNS82Ze9Bm+sV1iuzuppPqpjw4qPsrV4jdgslIuEXW15H8sxUkb0anOQ938CQ6MVg017MnBQ==
X-Received: by 2002:a05:6000:230e:b0:3ee:1294:4780 with SMTP id
 ffacd0b85a97d-4266e7e00ccmr15314429f8f.30.1760497255257; 
 Tue, 14 Oct 2025 20:00:55 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034e18557sm179546485ad.39.2025.10.14.20.00.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:00:54 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 08/13] disk/luks2: Add Argon2 support
Date: Wed, 15 Oct 2025 11:00:23 +0800
Message-ID: <20251015030028.22451-9-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TGV2ZXJhZ2UgdGhlIG5ldyBncnViX2NyeXB0b19hcmdvbjIoKSBmdW5jdGlvbiB0byBhZGQgc3Vw
cG9ydCBmb3IgdGhlCkFyZ29uMmkgYW5kIEFyZ29uMmlkIEtERnMgaW4gTFVLUzIKClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpUZXN0ZWQtQnk6IFdhbGRlbWFyIEJyb2Rr
b3JiIDx3YnhAb3BlbmFkay5vcmc+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x1a3MyLmMgfCA0MCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMzYgaW5z
ZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9s
dWtzMi5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYwppbmRleCBiMTdjZDIxMTUuLmEzNjA4ZTIz
MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYworKysgYi9ncnViLWNvcmUvZGlz
ay9sdWtzMi5jCkBAIC0zOSw2ICszOSw3IEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsK
IGVudW0gZ3J1Yl9sdWtzMl9rZGZfdHlwZQogewogICBMVUtTMl9LREZfVFlQRV9BUkdPTjJJLAor
ICBMVUtTMl9LREZfVFlQRV9BUkdPTjJJRCwKICAgTFVLUzJfS0RGX1RZUEVfUEJLREYyCiB9Owog
dHlwZWRlZiBlbnVtIGdydWJfbHVrczJfa2RmX3R5cGUgZ3J1Yl9sdWtzMl9rZGZfdHlwZV90OwpA
QCAtMTU5LDEzICsxNjAsMjEgQEAgbHVrczJfcGFyc2Vfa2V5c2xvdCAoZ3J1Yl9sdWtzMl9rZXlz
bG90X3QgKm91dCwgY29uc3QgZ3J1Yl9qc29uX3QgKmtleXNsb3QpCiAgICAgICBncnViX2pzb25f
Z2V0c3RyaW5nICgmdHlwZSwgJmtkZiwgInR5cGUiKSB8fAogICAgICAgZ3J1Yl9qc29uX2dldHN0
cmluZyAoJm91dC0+a2RmLnNhbHQsICZrZGYsICJzYWx0IikpCiAgICAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIk1pc3Npbmcgb3IgaW52YWxpZCBLREYiKTsKLSAg
ZWxzZSBpZiAoIWdydWJfc3RyY21wICh0eXBlLCAiYXJnb24yaSIpIHx8ICFncnViX3N0cmNtcCAo
dHlwZSwgImFyZ29uMmlkIikpCisgIGVsc2UgaWYgKCFncnViX3N0cmNtcCAodHlwZSwgImFyZ29u
MmkiKSkKICAgICB7CiAgICAgICBvdXQtPmtkZi50eXBlID0gTFVLUzJfS0RGX1RZUEVfQVJHT04y
STsKICAgICAgIGlmIChncnViX2pzb25fZ2V0aW50NjQgKCZvdXQtPmtkZi51LmFyZ29uMmkudGlt
ZSwgJmtkZiwgInRpbWUiKSB8fAogCSAgZ3J1Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5h
cmdvbjJpLm1lbW9yeSwgJmtkZiwgIm1lbW9yeSIpIHx8CiAJICBncnViX2pzb25fZ2V0aW50NjQg
KCZvdXQtPmtkZi51LmFyZ29uMmkuY3B1cywgJmtkZiwgImNwdXMiKSkKLQlyZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiTWlzc2luZyBBcmdvbjJpIHBhcmFtZXRlcnMi
KTsKKwlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAibWlzc2luZyBB
cmdvbjJpIHBhcmFtZXRlcnMiKTsKKyAgICB9CisgIGVsc2UgaWYgKCFncnViX3N0cmNtcCAodHlw
ZSwgImFyZ29uMmlkIikpCisgICAgeworICAgICAgb3V0LT5rZGYudHlwZSA9IExVS1MyX0tERl9U
WVBFX0FSR09OMklEOworICAgICAgaWYgKGdydWJfanNvbl9nZXRpbnQ2NCAoJm91dC0+a2RmLnUu
YXJnb24yaS50aW1lLCAma2RmLCAidGltZSIpIHx8CisJICBncnViX2pzb25fZ2V0aW50NjQgKCZv
dXQtPmtkZi51LmFyZ29uMmkubWVtb3J5LCAma2RmLCAibWVtb3J5IikgfHwKKwkgIGdydWJfanNv
bl9nZXRpbnQ2NCAoJm91dC0+a2RmLnUuYXJnb24yaS5jcHVzLCAma2RmLCAiY3B1cyIpKQorCXJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJtaXNzaW5nIEFyZ29uMmlk
IHBhcmFtZXRlcnMiKTsKICAgICB9CiAgIGVsc2UgaWYgKCFncnViX3N0cmNtcCAodHlwZSwgInBi
a2RmMiIpKQogICAgIHsKQEAgLTQ0NCw2ICs0NTMsOCBAQCBsdWtzMl9kZWNyeXB0X2tleSAoZ3J1
Yl91aW50OF90ICpvdXRfa2V5LAogICBncnViX3VpbnQ4X3Qgc2FsdFtHUlVCX0NSWVBUT0RJU0tf
TUFYX0tFWUxFTl07CiAgIGdydWJfdWludDhfdCAqc3BsaXRfa2V5ID0gTlVMTDsKICAgaWR4X3Qg
c2FsdGxlbiA9IHNpemVvZiAoc2FsdCk7CisgIGludCBzdWJhbGdvOworICB1bnNpZ25lZCBsb25n
IHBhcmFtWzRdOwogICBjaGFyIGNpcGhlclszMl0sICpwOwogICBjb25zdCBnY3J5X21kX3NwZWNf
dCAqaGFzaDsKICAgZ2NyeV9lcnJfY29kZV90IGdjcnlfcmV0OwpAQCAtNDYwLDggKzQ3MSwyOSBA
QCBsdWtzMl9kZWNyeXB0X2tleSAoZ3J1Yl91aW50OF90ICpvdXRfa2V5LAogICBzd2l0Y2ggKGst
PmtkZi50eXBlKQogICAgIHsKICAgICAgIGNhc2UgTFVLUzJfS0RGX1RZUEVfQVJHT04ySToKLQly
ZXQgPSBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJBcmdvbjIgbm90IHN1cHBv
cnRlZCIpOwotCWdvdG8gZXJyOworICAgICAgY2FzZSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJRDoK
KwlpZiAoay0+a2RmLnR5cGUgPT0gTFVLUzJfS0RGX1RZUEVfQVJHT04ySSkKKwkgIHN1YmFsZ28g
PSBHUlVCX0dDUllfS0RGX0FSR09OMkk7CisJZWxzZQorCSAgc3ViYWxnbyA9IEdSVUJfR0NSWV9L
REZfQVJHT04ySUQ7CisKKwlwYXJhbVswXSA9IGstPmFyZWEua2V5X3NpemU7CisJcGFyYW1bMV0g
PSBrLT5rZGYudS5hcmdvbjJpLnRpbWU7CisJcGFyYW1bMl0gPSBrLT5rZGYudS5hcmdvbjJpLm1l
bW9yeTsKKwlwYXJhbVszXSA9IGstPmtkZi51LmFyZ29uMmkuY3B1czsKKworCWdjcnlfcmV0ID0g
Z3J1Yl9jcnlwdG9fYXJnb24yIChzdWJhbGdvLCBwYXJhbSwgNCwKKwkJCQkgICAgICAgcGFzc3Bo
cmFzZSwgcGFzc3BocmFzZWxlbiwKKwkJCQkgICAgICAgc2FsdCwgc2FsdGxlbiwKKwkJCQkgICAg
ICAgTlVMTCwgMCwgTlVMTCwgMCwKKwkJCQkgICAgICAgay0+YXJlYS5rZXlfc2l6ZSwgYXJlYV9r
ZXkpOworCWlmIChnY3J5X3JldCkKKwkgIHsKKwkgICAgcmV0ID0gZ3J1Yl9jcnlwdG9fZ2NyeV9l
cnJvciAoZ2NyeV9yZXQpOworCSAgICBnb3RvIGVycjsKKwkgIH0KKworCWJyZWFrOwogICAgICAg
Y2FzZSBMVUtTMl9LREZfVFlQRV9QQktERjI6CiAJaGFzaCA9IGdydWJfY3J5cHRvX2xvb2t1cF9t
ZF9ieV9uYW1lIChrLT5rZGYudS5wYmtkZjIuaGFzaCk7CiAJaWYgKCFoYXNoKQotLSAKMi41MS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
