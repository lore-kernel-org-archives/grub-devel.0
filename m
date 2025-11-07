Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1EC3CCCFA05
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 00:25:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHAHq-0008E2-FM; Thu, 06 Nov 2025 19:25:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHAHa-0008Cl-CM
 for grub-devel@gnu.org; Thu, 06 Nov 2025 19:24:50 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHAHY-00020H-NR
 for grub-devel@gnu.org; Thu, 06 Nov 2025 19:24:50 -0500
Received: by mail-qt1-x830.google.com with SMTP id
 d75a77b69052e-4ed82ee9e57so3071241cf.0
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 16:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762475087; x=1763079887; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dXpFWcTULxAUfzDI2znEUBvq82Acb2GkCy+zPNJViXo=;
 b=m0D9fiWrxwkEmJ5UKnoKyNCQnKNBIZ6cyihJccKuo30Lj4AOpInEL1SowzVEcBivit
 YfK1QFfW/yzqrzvHG6FQe7iE/AnmsLmMUBS2uIgVGQXMGdPMVXAAqhDEWINnRyJ6v/Ml
 uYGBG+IiW2zQFMvkpiG0HOYM5bXTtUZZkRvu7TXjcyC3s89xSqoNysdxrjXSeriUModA
 7Qc/kP+54j3EiSH5Cq10JmneffeRjtzDp7QkUn/cAAxJDRCDlcYkjO45XYCwI1C50T7E
 YPVaRZbWz273Q/WYQragpFnfQUadzvAvw30htg8kt44ViAFdg9/2BKEOvrvLQG00hJUc
 uGQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762475087; x=1763079887;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=dXpFWcTULxAUfzDI2znEUBvq82Acb2GkCy+zPNJViXo=;
 b=pcP5fMSg2pu6jnHd1w5wHKjALgD37rRR8dUCvMt3vH9MAbjzCUfcajMaGpf2f9hxnX
 oKWkbA+kwMMo4tMnfe6d8c34K3vdsq1ryYQQnIcE+18bYddRY35ONN4O50Y+huMdUahB
 9rXVdLnqAZra8fOtcoZ/UWEm1Btgz4Ld8aiO8Pdkb2dSquv275nXCQqtWbq5awvm0FvS
 d3y8R8ab17urr74Sw7KyZG9uLBjYrcPTAtiAAWQxLdx+T840N6GlI05qd+pOWq6J7ibi
 g/oj8mx9CwHDIdV8vVtZmEneLBGycBw3ChTiwc2isacbfmMpv2dSgEuhORMgz/7ze+2t
 yRDw==
X-Gm-Message-State: AOJu0Yz1tsZsfR9qkBWriP5KyrxE6Ll9Uf8t3weJ0wXUHE0jWiUV71pS
 /Udo+DsQIKICX5/jGoGVBQz39ZfshoTktSQAfckPBydUy2jqd0DmqsJ2BQtw6ssK
X-Gm-Gg: ASbGnct8SdLRbr+Na8e9Rt5AWm86KkS7nP26B1mjft/4YQQ/FlkYXwtyHzfV0AEo4Yb
 TjwBjARXm5SO0VzJbcdM5QWHs71G5a6yQ/MGN2HTmBZliH5EsZeHRVXUL5lp44snOR4PD9TALiN
 43KA2kG5msdz4nzi3lfVZsHIlLMPc3XgS+I6WlThNjVksy/nGjDFnZgczC0wesUEHcEdZlE6Y0r
 zKdFbbVqsn3c2uU5KUcZ9yxCV5uH0/FfuJ64UDhSCbcmGR2MRJjmZAA+5Z6gzZQpBvXRxh8t5YK
 G5i20AJ41tKLThU7OGxCfAMSYbx+2S7Xb6Kw7MqsvtgvbelynUFnVXGZe+h5SGXrUeD1MaVrHtS
 h/P24gD0z12kqkPYw2naMEGqcJpx7rKfcLK40M+8uOoJgUt48wOjloA1kBTRoMdwTym8F+6q8Bl
 8eZ1ZYBpSEL/7qEOvY1QwZi4qjPu/AYwFDrRLqmMDERmgqV7gvQ5702wX7
X-Google-Smtp-Source: AGHT+IE6RZ7dBuKZP90cxjsPGUitzi52x01v/lRpU5D77KFFAH5H60uzPWKNcH18R8i9GturNGdnRw==
X-Received: by 2002:ac8:7f06:0:b0:4ed:1af6:230e with SMTP id
 d75a77b69052e-4ed94a70013mr17350581cf.56.1762475087258; 
 Thu, 06 Nov 2025 16:24:47 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ed8131b3eesm27972601cf.7.2025.11.06.16.24.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 16:24:46 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 1/1] util/grub.d/00_header.in: Disable loading all_video
 for EFI
Date: Thu,  6 Nov 2025 18:24:33 -0600
Message-ID: <20251107002433.42648-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251107002433.42648-1-adhamilt@gmail.com>
References: <20251107002433.42648-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x830.google.com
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
Y2FzZXMKc2luY2UgR1JVQiBCb2Nocy9DaXJydXMgZHJpdmVycyBtYXkgY29uZmxpY3Qgd2l0aCBu
YXRpdmUgRUZJIGRyaXZlcnMuCkNoYW5nZSBkZWZhdWx0IGJlaGF2aW9yIGZvciBFRkkgdG8gb25s
eSBsb2FkIEVGSSBzcGVjaWZpYyB2aWRlbwptb2R1bGVzLiBBbHNvIGluY2x1ZGUgYSBuZXcgZW52
aXJvbm1lbnQgdmFyaWFibGUgdG8gcmVzdG9yZSB0aGUgb2xkCmJlaGF2aW9yIGlmIG5lZWRlZC4K
CkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjYyMDAKClNp
Z25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGRv
Y3MvZ3J1Yi50ZXhpICAgICAgICAgICB8ICA3ICsrKysrKysKIHV0aWwvZ3J1Yi1ta2NvbmZpZy5p
biAgICB8ICAzICsrLQogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwgMTYgKysrKysrKysrKysr
KysrLQogMyBmaWxlcyBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggNWIyM2Fl
NDdiLi4xZWM1ZDM1NjYgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1
Yi50ZXhpCkBAIC0xNjQyLDYgKzE2NDIsMTMgQEAgVGhpcyBvcHRpb24gaXMgdW5zZXQgYnkgZGVm
YXVsdCwgYW5kIGlzIGRlcHJlY2F0ZWQgaW4gZmF2b3VyIG9mIHRoZSBsZXNzCiBjb25mdXNpbmcg
QHNhbXB7R1JVQl9USU1FT1VUX1NUWUxFPWNvdW50ZG93bn0gb3IKIEBzYW1we0dSVUJfVElNRU9V
VF9TVFlMRT1oaWRkZW59LgogCitAaXRlbSBHUlVCX0ZPUkNFX0VGSV9BTExfVklERU8KK1doZW4g
c2V0IHRvIHRydWUsIHRoaXMgd2lsbCBhbGxvdyBncnViLW1rY29uZmlnIHRvIGdlbmVyYXRlIGEg
R1JVQiBjb25maWcKK3RoYXQgc3VwcG9ydHMgbG9hZGluZyB0aGUgYWxsX3ZpZGVvIG1vZHVsZSBv
biB0aGUgRUZJIHBsYXRmb3JtIGluc3RlYWQgb2YKK2p1c3QgdGhlIGVmaV9nb3AgYW5kIGVmaV91
Z2EgbW9kdWxlcy4KKworVGhpcyBvcHRpb24gaXMgdW5zZXQgYnkgZGVmYXVsdC4KKwogQGVuZCB0
YWJsZQogCiBGb3IgbW9yZSBkZXRhaWxlZCBjdXN0b21pc2F0aW9uIG9mIEBjb21tYW5ke2dydWIt
bWtjb25maWd9J3Mgb3V0cHV0LCB5b3UgbWF5CmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25m
aWcuaW4gYi91dGlsL2dydWItbWtjb25maWcuaW4KaW5kZXggMzJjNDgwZGFlLi40NTc4N2ExZDEg
MTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgorKysgYi91dGlsL2dydWItbWtjb25m
aWcuaW4KQEAgLTI1NSw3ICsyNTUsOCBAQCBleHBvcnQgR1JVQl9ERUZBVUxUIFwKICAgR1JVQl9F
TkFCTEVfQ1JZUFRPRElTSyBcCiAgIEdSVUJfQkFEUkFNIFwKICAgR1JVQl9PU19QUk9CRVJfU0tJ
UF9MSVNUIFwKLSAgR1JVQl9ESVNBQkxFX1NVQk1FTlUKKyAgR1JVQl9ESVNBQkxFX1NVQk1FTlUg
XAorICBHUlVCX0ZPUkNFX0VGSV9BTExfVklERU8KIAogaWYgdGVzdCAieCR7Z3J1Yl9jZmd9IiAh
PSAieCI7IHRoZW4KICAgcm0gLWYgIiR7Z3J1Yl9jZmd9Lm5ldyIKZGlmZiAtLWdpdCBhL3V0aWwv
Z3J1Yi5kLzAwX2hlYWRlci5pbiBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgppbmRleCA5ZDM2
ZmVkYTMuLjc3ODM0Y2ZhZiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCisr
KyBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgpAQCAtMTI0LDEwICsxMjQsMjQgQEAgaWYgWyAt
biAiJHtHUlVCX1ZJREVPX0JBQ0tFTkR9IiBdOyB0aGVuCiAgIGluc21vZCAke0dSVUJfVklERU9f
QkFDS0VORH0KIEVPRgogZWxzZQorIyBGb3IgRUZJLCB1c2UgRUZJIHZpZGVvIGRyaXZlcnMgb25s
eSBieSBkZWZhdWx0IHRvIGF2b2lkIGNvbmZsaWN0IGJldHdlZW4KKyMgR1JVQiBCb2Nocy9DaXJy
dXMgYW5kIG5hdGl2ZSBFRkkgZHJpdmVycy4gSWYgR1JVQl9GT1JDRV9FRklfQUxMX1ZJREVPIGlz
CisjIHNldC90cnVlIHRoZW4gZGVmZXIgYmFjayB0byBhbGxfdmlkZW8gZXZlbiBmb3IgRUZJLgor
aWYgWyAiJHtHUlVCX0ZPUkNFX0VGSV9BTExfVklERU99IiA9ICIxIiBdOyB0aGVuCisgICAgY2F0
IDw8RU9GCisgIGlmIFsgeFwkZmVhdHVyZV9hbGxfdmlkZW9fbW9kdWxlID0geHkgXTsgdGhlbgor
RU9GCitlbHNlICMgR1JVQl9GT1JDRV9FRklfQUxMX1ZJREVPIGlzIG5vdCBzZXQgdHJ1ZQorICAg
IGNhdCA8PEVPRgorICBpZiBbIHhcJGdydWJfcGxhdGZvcm0gPSB4ZWZpIF07IHRoZW4KKyAgICBp
bnNtb2QgZWZpX2dvcAorICAgIGluc21vZCBlZmlfdWdhCisgIGVsaWYgWyB4XCRmZWF0dXJlX2Fs
bF92aWRlb19tb2R1bGUgPSB4eSBdOyB0aGVuCitFT0YKK2ZpICMgZW5kIEdSVUJfRk9SQ0VfRUZJ
X0FMTF9WSURFTwogIyBJZiBhbGxfdmlkZW8ubW9kIGlzbid0IGF2YWlsYWJsZSBsb2FkIGFsbCBt
b2R1bGVzIGF2YWlsYWJsZQogIyB3aXRoIHZlcnNpb25zIHByaW9yIHRvIGludHJvZHVjdGlvbiBv
ZiBhbGxfdmlkZW8ubW9kCiBjYXQgPDxFT0YKLSAgaWYgWyB4XCRmZWF0dXJlX2FsbF92aWRlb19t
b2R1bGUgPSB4eSBdOyB0aGVuCiAgICAgaW5zbW9kIGFsbF92aWRlbwogICBlbHNlCiAgICAgaW5z
bW9kIGVmaV9nb3AKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
