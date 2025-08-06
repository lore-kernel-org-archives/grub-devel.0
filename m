Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DACAC87FD1
	for <grub-devel@archiver.kernel.org>; Wed,  6 Aug 2025 07:19:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ujYOl-0001Ii-6m; Wed, 06 Aug 2025 03:17:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOT-00015e-BR
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:17:03 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOQ-0001bp-DL
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:17:00 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3b785a69454so3240069f8f.2
 for <grub-devel@gnu.org>; Wed, 06 Aug 2025 00:16:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754464615; x=1755069415; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5iRrg6xjq5Qjo/b2s8Z0dA+fjQ3sz1aqImisrb79hF0=;
 b=Us8cG7DlaLG/2OUoBQLRQro5M8LZCGO/oS43zUhR4Mi06D6N2yl+kETmCjeBH6M9LW
 9fWeKVKxTlp9iUDp9hS1qd3Rmv10lreXS6LT7blBGiShjj9prYo1MOrLtOJe/poCU73T
 vP+9xhD41kdG6flVTuw0dEKs1pf8uH4K9bZUxmBc9mFiMPqLZeupqrvJuvAoYfEt4+In
 Q7T0GUqRTAUEbBF7Pg9k9rhF/Pyt341p+i+srX1e+xFT4SRvya+nYgnZLW/10mg6P8Dh
 /MtMomprC0NUXrVENwGTZBfDwvgoS77fpihbFVr2RCBz8MYlOW/Dp5xL1+mioesUJtW9
 jFXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754464615; x=1755069415;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5iRrg6xjq5Qjo/b2s8Z0dA+fjQ3sz1aqImisrb79hF0=;
 b=CKtFpZVo9rE7ULjVWb/lA+RBxL4YUQb1d3Jm1YXbUy/O0CyJ3jpc+PK2CPuLdPfjCY
 PGCZayrGl7pabWYCSk4PNUVLwtrBJGo/AdmmQ577F0oNeWwpgU1TBUgKgpHItQrToTbv
 Cjn+99PYqsbOvdBtRd68CsKDbzzgr+kKVr4Mo3+gXymVgzNL7ocz1aqY/zjTi5NXi2BA
 zuWaPhF0W6AEqG5ktTMobo0FaiJ8mPF3//Dfww+Rjm9D7MCiQ9UJPElM0DIngtCYbzbL
 mmIM/EgotyHyWITpOS85OWEo6ALw+ti3vXlJRTg6xuhFPDxDWeBV8o6MkqOdgo2a7miB
 O0cg==
X-Gm-Message-State: AOJu0Yya/t8OBfHq5Cv0CzxzHL49eNGD9B8Muy9owinnfYD3ECD1qkh9
 FIqNseHKWVTypH1MzwtakqxuznXjYIzZyqQbjAuO8J3A9WULaD7cix4YJaogWk8IAk/mzFUuX2D
 FhRNK
X-Gm-Gg: ASbGncvJuIjSd7kc7PgyM8EQQouL5XlhlCsC6E2EgY/b1Hkex6LfWA94VfO9mjxw9xe
 Xcr5dpjt0MmX+DZ+pj54iWpOoryWpbMoadu5qqBAn5YwIex5OmraNtPHcBa12yk9VHsl8Wlqwei
 0DwCyxDIzR9Qjxj+f+RUz75AgOgL1RUgw9g7BKw96YwZVia67ZyqRdEJFpi4c8nPWswpsTGXdN2
 D8ylpZlMUUcmIrszwMN2vjE4UBMJbhuZ5m9o3yXd/yBCwYJjzWidP+rU2o+4eWvId9gefQ0pees
 eZVfo6cmWKTDRmlKwejz8V5svdTestekX+m/gFNsq9wYrttf8Vz6yrBP2gtOETkbetGOlWwZ2ZB
 06pGtwJDf7QpRJkuJPe9hY6m7JKS8Yp1/+HIlzIWPW5vLLeWfJw==
X-Google-Smtp-Source: AGHT+IHa/AxgfWokOXzMoLifZ8q8UviZtBURA27tT5gN/8OwDki3waRj/GZZIX4Hl9zyoQ1g+3FQEA==
X-Received: by 2002:a5d:5846:0:b0:3b7:930a:bb0d with SMTP id
 ffacd0b85a97d-3b8f48e929bmr955592f8f.20.1754464614734; 
 Wed, 06 Aug 2025 00:16:54 -0700 (PDT)
Received: from localhost (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2422ba1e09csm123552965ad.16.2025.08.06.00.16.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Aug 2025 00:16:54 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 7/9] disk/luks2: Add Argon2 support
Date: Wed,  6 Aug 2025 15:16:28 +0800
Message-ID: <20250806071630.23984-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250806071630.23984-1-glin@suse.com>
References: <20250806071630.23984-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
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
b3JiIDx3YnhAb3BlbmFkay5vcmc+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYyB8IDM4ICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMzUg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlz
ay9sdWtzMi5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYwppbmRleCBiMTdjZDIxMTUuLjFmYTY4
YzNhMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYworKysgYi9ncnViLWNvcmUv
ZGlzay9sdWtzMi5jCkBAIC0zOSw2ICszOSw3IEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2Mysi
KTsKIGVudW0gZ3J1Yl9sdWtzMl9rZGZfdHlwZQogewogICBMVUtTMl9LREZfVFlQRV9BUkdPTjJJ
LAorICBMVUtTMl9LREZfVFlQRV9BUkdPTjJJRCwKICAgTFVLUzJfS0RGX1RZUEVfUEJLREYyCiB9
OwogdHlwZWRlZiBlbnVtIGdydWJfbHVrczJfa2RmX3R5cGUgZ3J1Yl9sdWtzMl9rZGZfdHlwZV90
OwpAQCAtMTU5LDcgKzE2MCw3IEBAIGx1a3MyX3BhcnNlX2tleXNsb3QgKGdydWJfbHVrczJfa2V5
c2xvdF90ICpvdXQsIGNvbnN0IGdydWJfanNvbl90ICprZXlzbG90KQogICAgICAgZ3J1Yl9qc29u
X2dldHN0cmluZyAoJnR5cGUsICZrZGYsICJ0eXBlIikgfHwKICAgICAgIGdydWJfanNvbl9nZXRz
dHJpbmcgKCZvdXQtPmtkZi5zYWx0LCAma2RmLCAic2FsdCIpKQogICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJNaXNzaW5nIG9yIGludmFsaWQgS0RGIik7Ci0g
IGVsc2UgaWYgKCFncnViX3N0cmNtcCAodHlwZSwgImFyZ29uMmkiKSB8fCAhZ3J1Yl9zdHJjbXAg
KHR5cGUsICJhcmdvbjJpZCIpKQorICBlbHNlIGlmICghZ3J1Yl9zdHJjbXAgKHR5cGUsICJhcmdv
bjJpIikpCiAgICAgewogICAgICAgb3V0LT5rZGYudHlwZSA9IExVS1MyX0tERl9UWVBFX0FSR09O
Mkk7CiAgICAgICBpZiAoZ3J1Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJpLnRp
bWUsICZrZGYsICJ0aW1lIikgfHwKQEAgLTE2Nyw2ICsxNjgsMTQgQEAgbHVrczJfcGFyc2Vfa2V5
c2xvdCAoZ3J1Yl9sdWtzMl9rZXlzbG90X3QgKm91dCwgY29uc3QgZ3J1Yl9qc29uX3QgKmtleXNs
b3QpCiAJICBncnViX2pzb25fZ2V0aW50NjQgKCZvdXQtPmtkZi51LmFyZ29uMmkuY3B1cywgJmtk
ZiwgImNwdXMiKSkKIAlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAi
TWlzc2luZyBBcmdvbjJpIHBhcmFtZXRlcnMiKTsKICAgICB9CisgIGVsc2UgaWYgKCFncnViX3N0
cmNtcCAodHlwZSwgImFyZ29uMmlkIikpCisgICAgeworICAgICAgb3V0LT5rZGYudHlwZSA9IExV
S1MyX0tERl9UWVBFX0FSR09OMklEOworICAgICAgaWYgKGdydWJfanNvbl9nZXRpbnQ2NCAoJm91
dC0+a2RmLnUuYXJnb24yaS50aW1lLCAma2RmLCAidGltZSIpIHx8CisJICBncnViX2pzb25fZ2V0
aW50NjQgKCZvdXQtPmtkZi51LmFyZ29uMmkubWVtb3J5LCAma2RmLCAibWVtb3J5IikgfHwKKwkg
IGdydWJfanNvbl9nZXRpbnQ2NCAoJm91dC0+a2RmLnUuYXJnb24yaS5jcHVzLCAma2RmLCAiY3B1
cyIpKQorCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJNaXNzaW5n
IEFyZ29uMmlkIHBhcmFtZXRlcnMiKTsKKyAgICB9CiAgIGVsc2UgaWYgKCFncnViX3N0cmNtcCAo
dHlwZSwgInBia2RmMiIpKQogICAgIHsKICAgICAgIG91dC0+a2RmLnR5cGUgPSBMVUtTMl9LREZf
VFlQRV9QQktERjI7CkBAIC00NDQsNiArNDUzLDggQEAgbHVrczJfZGVjcnlwdF9rZXkgKGdydWJf
dWludDhfdCAqb3V0X2tleSwKICAgZ3J1Yl91aW50OF90IHNhbHRbR1JVQl9DUllQVE9ESVNLX01B
WF9LRVlMRU5dOwogICBncnViX3VpbnQ4X3QgKnNwbGl0X2tleSA9IE5VTEw7CiAgIGlkeF90IHNh
bHRsZW4gPSBzaXplb2YgKHNhbHQpOworICBpbnQgc3ViYWxnbzsKKyAgdW5zaWduZWQgbG9uZyBw
YXJhbVs0XTsKICAgY2hhciBjaXBoZXJbMzJdLCAqcDsKICAgY29uc3QgZ2NyeV9tZF9zcGVjX3Qg
Kmhhc2g7CiAgIGdjcnlfZXJyX2NvZGVfdCBnY3J5X3JldDsKQEAgLTQ2MCw4ICs0NzEsMjkgQEAg
bHVrczJfZGVjcnlwdF9rZXkgKGdydWJfdWludDhfdCAqb3V0X2tleSwKICAgc3dpdGNoIChrLT5r
ZGYudHlwZSkKICAgICB7CiAgICAgICBjYXNlIExVS1MyX0tERl9UWVBFX0FSR09OMkk6Ci0JcmV0
ID0gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiQXJnb24yIG5vdCBzdXBwb3J0
ZWQiKTsKLQlnb3RvIGVycjsKKyAgICAgIGNhc2UgTFVLUzJfS0RGX1RZUEVfQVJHT04ySUQ6CisJ
aWYgKGstPmtkZi50eXBlID09IExVS1MyX0tERl9UWVBFX0FSR09OMkkpCisJICBzdWJhbGdvID0g
R1JVQl9HQ1JZX0tERl9BUkdPTjJJOworCWVsc2UKKwkgIHN1YmFsZ28gPSBHUlVCX0dDUllfS0RG
X0FSR09OMklEOworCisJcGFyYW1bMF0gPSBrLT5hcmVhLmtleV9zaXplOworCXBhcmFtWzFdID0g
ay0+a2RmLnUuYXJnb24yaS50aW1lOworCXBhcmFtWzJdID0gay0+a2RmLnUuYXJnb24yaS5tZW1v
cnk7CisJcGFyYW1bM10gPSBrLT5rZGYudS5hcmdvbjJpLmNwdXM7CisKKwlnY3J5X3JldCA9IGdy
dWJfY3J5cHRvX2FyZ29uMiAoc3ViYWxnbywgcGFyYW0sIDQsCisJCQkJICAgICAgIHBhc3NwaHJh
c2UsIHBhc3NwaHJhc2VsZW4sCisJCQkJICAgICAgIHNhbHQsIHNhbHRsZW4sCisJCQkJICAgICAg
IE5VTEwsIDAsIE5VTEwsIDAsCisJCQkJICAgICAgIGstPmFyZWEua2V5X3NpemUsIGFyZWFfa2V5
KTsKKwlpZiAoZ2NyeV9yZXQpCisJICB7CisJICAgIHJldCA9IGdydWJfY3J5cHRvX2djcnlfZXJy
b3IgKGdjcnlfcmV0KTsKKwkgICAgZ290byBlcnI7CisJICB9CisKKwlicmVhazsKICAgICAgIGNh
c2UgTFVLUzJfS0RGX1RZUEVfUEJLREYyOgogCWhhc2ggPSBncnViX2NyeXB0b19sb29rdXBfbWRf
YnlfbmFtZSAoay0+a2RmLnUucGJrZGYyLmhhc2gpOwogCWlmICghaGFzaCkKLS0gCjIuNDMuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
