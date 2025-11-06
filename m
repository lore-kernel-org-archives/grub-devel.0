Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B213CCFA0D
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 02:49:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGq2t-0007AN-Vr; Wed, 05 Nov 2025 21:48:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2o-00079n-26
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:14 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2m-0002bc-HB
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:13 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4ecee8ce926so3808961cf.1
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 18:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762397290; x=1763002090; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Q4zb1yoG9aPErfPA1fTeeQH+Eo3ORu4RgbeFVMEZ7Rg=;
 b=klY9W+2XZadBcGCuuea4xiUakeT+IQtsl2XvZrXimwBJw2NmMvRVatFkm3JPkaaOle
 bCaOIQ5hTj6CAUgyKkkIT6WjIobrlwPWLyOGY9EtQc2cB4oHmG3t0DJJvvcfSHceflwL
 4mmYXX2QvnEJMyRLlTBTcoW/pZdkjljgsYzZcooeAr3vsWaws3e5mI/cXFppYtEPIj9N
 6Ze52U9TMJbieGAVxdb3iW8w8BMJ2iqJVoxY13IOd7HMqrb1QVPoderZ7FLsbCYuqKwJ
 OGnXk+62IBiuMwzAZsUW4hbWwVbCkVy6IGXEIZq1xxrt3JfR71QHXXrnaWlghFK7dfDG
 Y6hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762397290; x=1763002090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Q4zb1yoG9aPErfPA1fTeeQH+Eo3ORu4RgbeFVMEZ7Rg=;
 b=VTnpk5D3zirPW8RPev2WR0FVxm8joB08CZk7j7jmeIptr2xPOBsDxf1FAbBf87w6Vh
 2VSQSiSfYaS1Wag+f+DvEbuuUDomhKaAdghDsIiMB5MKz2/i88B2nx6gtEeYVkPpZHRi
 OIY6kwPZFS9aZLvtA+O+qZzysZFfnShA8p++r5LjZ2AwjniQUzIJ7hh521w4wgXAv7IG
 4lkwHU8PE3lt7BdWVIlugBQd/AMAfzKhhr7gCUA+BuXZtCNcXNJl4XpG931jILF/QGWL
 N1mpsfKWWsSSp8bI6+BnTQS02hdAZSgbn4a4O4VzaU/fg+iTGddXjM2Uswb7gwT93Kfu
 RaNQ==
X-Gm-Message-State: AOJu0YzT6tTshJWuOIzYu+qhuiOiap8cfT4aA4HWNA0TILuaYM431Zqm
 kgvawC55GasvdHrzzXBQvZxtkksu9bQMiDoYB8RtG2FdMzBduioMdhQuli4s3H8n
X-Gm-Gg: ASbGncv+8cdl9UGzHI3uaVFiYXUcNdCB7L5zX9DrE3fwHlxfwdiipSPZ8St+Js6BIsM
 MyJwWBQbQdeYggQafpobycIkadB+a14zAxO8nAYzw7X+QiS9PS5GrnjNKMwbmeSnCGuJ/UBwViV
 feMDWejU9bvyJPPYw8OCl1aYugFBQjha0XnOqgCvm6JB59Nl5w9iTFTPirNYSZCTCQ7s8a37XyB
 lFFjhTlAwYu5mLpzlD6dMH/Z6lvH03nTvaTXi1SKDg8TJCw9kQMeoIsY7YN3C5xq4HuUGe+wG8y
 xUEb9cZ53ffE/T6gwn7lV+rjA4LROPyQ0f4TFtswVrNbQ2ZDO1c2kqyUIT+vUv/6dSvM+OgKonS
 9NAskjOYue0hTxlbLwhT+pIgN3zXuUuYGv8m+Lqu91wYt3Zz9NaU/LDvvoCn0M6Pdcl8USl2Jty
 UoBf7qXR0CpmBnchzMNUrzAv51zFNzTHF2htBKV8YYKFNbXNWPThJZbf2X
X-Google-Smtp-Source: AGHT+IG628E0nuzP4ZpgHK6wPh4pZdJqaO3XPLxvhp5q54e/Jbn2RA+XVAVk0yBYClbLPgCxDUo+Cw==
X-Received: by 2002:a05:622a:5a8d:b0:4cd:d0c8:2be with SMTP id
 d75a77b69052e-4ed7262c494mr82844141cf.70.1762397290189; 
 Wed, 05 Nov 2025 18:48:10 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ed8133579bsm9419621cf.10.2025.11.05.18.48.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 18:48:08 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/3] util/grub.d/00_header.in: Disable loading all_video for
 EFI
Date: Wed,  5 Nov 2025 20:47:54 -0600
Message-ID: <20251106024756.7050-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251106024756.7050-1-adhamilt@gmail.com>
References: <20251106024756.7050-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x82b.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TG9hZGluZyBhbGxfdmlkZW8gZm9yIEVGSSBjYW4gY2F1c2UgdmlkZW8gaXNzdWVzIGluIHNvbWUg
Y2FzZXMKc2luY2UgYm9jaHMgLyBjaXJydXMgbWF5IGNvbmZsaWN0IHdpdGggdGhlbS4gQ2hhbmdl
IGRlZmF1bHQKYmVoYXZpb3IgZm9yIEVGSSB0byBvbmx5IGxvYWQgRUZJIHNwZWNpZmljIHZpZGVv
IG1vZHVsZXMuCkFsc28gaW5jbHVkZSBhIG5ldyBlbnZpcm9ubWVudCB2YXJpYWJsZSB0byByZXN0
b3JlIHRoZSBvbGQKYmVoYXZpb3IgaWYgbmVlZGVkLgoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWgu
Z251Lm9yZy9idWdzL2luZGV4LnBocD82NjIwMAoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwg
MTYgKysrKysrKysrKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91dGls
L2dydWIuZC8wMF9oZWFkZXIuaW4KaW5kZXggOWQzNmZlZGEzLi5hNGE1MTZhZWMgMTAwNjQ0Ci0t
LSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgorKysgYi91dGlsL2dydWIuZC8wMF9oZWFkZXIu
aW4KQEAgLTEyNCwxMCArMTI0LDI0IEBAIGlmIFsgLW4gIiR7R1JVQl9WSURFT19CQUNLRU5EfSIg
XTsgdGhlbgogICBpbnNtb2QgJHtHUlVCX1ZJREVPX0JBQ0tFTkR9CiBFT0YKIGVsc2UKKyMgRm9y
IEVGSSwgdXNlIEVGSSB2aWRlbyBieSBkZWZhdWx0IHRvIGF2b2lkIGNvbmZsaWN0IGJldHdlZW4K
KyMgYm9jaHMgLyBjaXJydXMgYW5kIEVGSSB2aWRlby4gSWYgR1JVQl9GT1JDRV9FRklfQUxMVklE
RU8gaXMKKyMgc2V0L3RydWUgdGhlbiBkZWZlciBiYWNrIHRvIGFsbF92aWRlbyBldmVuIGZvciBF
RkkuCitpZiBbICIke0dSVUJfRk9SQ0VfRUZJX0FMTFZJREVPfSIgPSAiMSIgXTsgdGhlbgorICAg
IGNhdCA8PEVPRgorICBpZiBbIHhcJGZlYXR1cmVfYWxsX3ZpZGVvX21vZHVsZSA9IHh5IF07IHRo
ZW4KK0VPRgorZWxzZSAjIEdSVUJfRk9SQ0VfRUZJX0FMTFZJREVPIGlzIG5vdCBzZXQgdHJ1ZQor
ICAgIGNhdCA8PEVPRgorICBpZiBbIHhcJGdydWJfcGxhdGZvcm0gPSB4ZWZpIF07IHRoZW4KKyAg
ICBpbnNtb2QgZWZpX2dvcAorICAgIGluc21vZCBlZmlfdWdhCisgIGVsaWYgWyB4XCRmZWF0dXJl
X2FsbF92aWRlb19tb2R1bGUgPSB4eSBdOyB0aGVuCitFT0YKK2ZpICMgZW5kIEdSVUJfRk9SQ0Vf
RUZJX0FMTFZJREVPCiAjIElmIGFsbF92aWRlby5tb2QgaXNuJ3QgYXZhaWxhYmxlIGxvYWQgYWxs
IG1vZHVsZXMgYXZhaWxhYmxlCiAjIHdpdGggdmVyc2lvbnMgcHJpb3IgdG8gaW50cm9kdWN0aW9u
IG9mIGFsbF92aWRlby5tb2QKIGNhdCA8PEVPRgotICBpZiBbIHhcJGZlYXR1cmVfYWxsX3ZpZGVv
X21vZHVsZSA9IHh5IF07IHRoZW4KICAgICBpbnNtb2QgYWxsX3ZpZGVvCiAgIGVsc2UKICAgICBp
bnNtb2QgZWZpX2dvcAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
