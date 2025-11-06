Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1925BCCFA0D
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 02:49:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGq2y-0007Aq-DA; Wed, 05 Nov 2025 21:48:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2m-00079l-Oh
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:13 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2k-0002bM-FS
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:11 -0500
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-8a479c772cfso32743785a.0
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 18:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762397288; x=1763002088; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=3nBmsoC3/dkXUOnG1+r7qT5FfgXpR78eWtsZ5Mkm3/c=;
 b=Aw8aj1B0qtI/p36qUep1XL04cS3BD2L8PuGaU/rSjfUn0GTYgSwLBNExt2RnrAP9Wa
 YedmnadyLQe36+tUs6oxw8LaTxv7Fiwx+g+A7ku7pb7n1B4gWQFKVTwJP2DLZmzmWW9A
 17Kcpm2ltdPm51wSYr/18Ef359oquF8imtzuLgM4hBrvEFp6zDBPyfolrA4/J4BbDLBk
 jZpgV+MEq/r8Z3iU2zeNdNXjhPXOX9yaq/E+u4VmaZ9LNseIlPFXsJdIRibFO7o2erQR
 /QTfiQn0w4/Gm1CbhqzrxTfIUpa1ZTp4PY88tRRisAp7fDMu3tRFP1SnL0/WVhbVABn4
 yhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762397288; x=1763002088;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=3nBmsoC3/dkXUOnG1+r7qT5FfgXpR78eWtsZ5Mkm3/c=;
 b=r5HRejhSwx7ipVPA2q7Q3MHGjXYoIkmJOwwGEsv6csvvNA4XVe3I8fq5tzpCarjn3e
 cs9T0JuJAEsfcRmpgY1P26kV52GyNDywq85K8ttlOIyKOik9gl44VEx/p9VGodJ+Irj4
 RshtgRVLpL2lvcmTPSbKAbVhAgWaDh6lUqlsKgIvvvG5r+5CJUtdtwIwxzCKu0o6/f82
 DwvSQbCdO0HzwHxMKT6m4IbjX+D7s2Wxb71crs+JmCbR2I3GIRc+eCjuD5C0PAB6234z
 mvurrLSwawhadFL+YGcWmzDvdeVrKpGd5nGinDFzkMfdEEfz6ARRPtImP0UTMB1Rrdc6
 9CCw==
X-Gm-Message-State: AOJu0YxilaPnZhNeXlDSwXvFz8YOiMCnbItStvtpHWoeWTef2rYhK3f4
 0qft3ZLv3XQmHe3AadHGDEMNY21AoaNSY6sz9Hki6fqK03EmXoHRX7eW4SjWmkNa
X-Gm-Gg: ASbGnct96mTAMzwNLTD+8lH96YySMumLhN3R+14W0+xKV8ROIIDLMdHuLqqlxH1LmAQ
 3pTxZy5NSwkxH/9Ti/qxvv9f/pV2EnYtQP51JgJb5L9xlTEfbOzTDFIlwl9BeL+6Gpp4PWlWulq
 NEvNaPurUDDgTWGBn64DPydwZE2nUQGE/cZBs5qdguPbXoOBnMCjOaWFs8WzvcMyh3Npy5BwXzd
 lRZ1Hpby2e8iTm1kM9+jGnowawHiZ6xiNHlyuiIrgvvn67oL0RoqKIWLOErJK7yBH2ggm6zg4kV
 ECp7kD3H9AStPDP+MWmvu3HEHgwniy33ExCzl+OD13lMCDsAepOG1IdRjnI9OYpP4bnvPXrvHC/
 x0rbgR6+cqo+Cwh4R24i3/BzQVR7gVm4OK9OTbdJFM8Qypxz0zML9uUyWkGqVkDs7EeebNrwS8W
 Gk8gcE1ZzfMp2tW2/QnEBvUEIdTN9jfpIyvzloKRpCwZvcGaSW3XgFtOjSXShsYbUkknc=
X-Google-Smtp-Source: AGHT+IES0FLDaSB7PE14K6eBEHJ+tnje9cbtsTiMP+nIwlHKVskQFOscm7+OGs42t3hY6dJjJfEqVg==
X-Received: by 2002:a05:622a:260b:b0:4e8:9ade:108c with SMTP id
 d75a77b69052e-4ed7239bb83mr75561641cf.34.1762397287820; 
 Wed, 05 Nov 2025 18:48:07 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ed8133579bsm9419621cf.10.2025.11.05.18.48.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 18:48:07 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/3] Update 00_header to load efi video on EFI platforms
Date: Wed,  5 Nov 2025 20:47:53 -0600
Message-ID: <20251106024756.7050-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=adhamilt@gmail.com; helo=mail-qk1-x731.google.com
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

VGhpcyBpcyBhIG5ldyBhdHRlbXB0IHRvIGZpeCB0aGUgaXNzdWUgd2l0aCB2aWRlbyBjb3JydXB0
aW9uIHRoYXQgY2FuCm9jY3VyIGluIHNvbWUgY2FzZXMgb24gRUZJIHdoZW4gYWxsX3ZpZGVvIGlz
IGxvYWRlZC4gUHJldmlvdXNseSwgdGhlCnByb3Bvc2VkIGNoYW5nZSB3YXMgdG8gZGlzYWJsZSBi
dWlsZGluZyB2aWRlb19ib2NocyBhbmQgdmlkZW9fY2lycnVzCmZvciBFRkkgY29tcGxldGVseSwg
aG93ZXZlciB0aGVyZSB3YXMgY29uY2VybiBhcm91bmQgdGhpcyBhcHByb2FjaC4KClByZXZpb3Vz
IHRocmVhZDoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIw
MjUtMDkvbXNnMDAyNjUuaHRtbAoKVGhpcyBuZXcgYXBwcm9hY2ggbW9kaWZpZXMgdGhlIDAwX2hl
YWRlciBzY3JpcHQgdG8gZGVmYXVsdCB0byBvbmx5CmxvYWQgZWZpX2dvcCBhbmQgZWZpX3VnYSBm
b3IgRUZJIHBsYXRmb3Jtcy4gQSBuZXcgZW52IHZhcmlhYmxlIGlzIGFkZGVkCnRvIGZvcmNlIHRo
ZSBvbGQgYmVoYXZpb3Igb2YgbG9hZGluZyBhbGxfdmlkZW8gZm9yIEVGSSBpZiBkZXNpcmVkLgoK
VGhlcmUgaXMgbGlrZWx5IGFuIGFkZGl0aW9uYWwgY2hhbmdlIHJlcXVpcmVkIG9uIGRpc3Ryb3Mg
dGhhdApidW5kbGUgYWxsX3ZpZGVvIGludG8gdGhlIHNpZ25lZCBFRkkgR1JVQiBpbWFnZSwgc3Vj
aCBhcyBEZWJpYW46Cmh0dHBzOi8vc291cmNlcy5kZWJpYW4ub3JnL3NyYy9ncnViMi8yLjE0fmdp
dDIwMjUwNzE4LjBlMzY3NzktMi9kZWJpYW4vYnVpbGQtZWZpLWltYWdlcwoKVGhlcmUgaXMgc29t
ZSBhZGRpdGlvbmFsIGFuYWx5c2lzIGZyb20gdGhlIFFlbXUgdGVhbSBpbiB0aGlzIHRocmVhZDoK
aHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vaXNzdWVzLzI1NjIKClRoaXMg
aXMgYW4gaXNzdWUgb24gc29tZSBtYWpvciBkaXN0cm9zIHN1Y2ggYXMgRGViaWFuIG9uIEVGSQp3
aGVuIHJ1bm5pbmcgdW5kZXIgUWVtdSBhbmQgcG90ZW50aWFsbHkgb3RoZXIgc2NlbmFyaW9zLgoK
VGhlcmUgaXMgc29tZSBkaXNjdXNzaW9uIG9uIHRoZSBEZWJpYW4gc2lkZSBpbiB0aGlzIHRocmVh
ZDoKaHR0cHM6Ly9zYWxzYS5kZWJpYW4ub3JnL2tlcm5lbC10ZWFtL2xpbnV4Ly0vbWVyZ2VfcmVx
dWVzdHMvMTQ1MwoKVGhpcyByZWxhdGVzIHRvIHRoaXMgZGlzY3Vzc2lvbiBmcm9tIGdydWItZGV2
ZWwgYWxzbzoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIw
MjUtMDkvbXNnMDAyNDQuaHRtbAoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdz
L2luZGV4LnBocD82NjIwMAoKQW5kcmV3IEhhbWlsdG9uICgzKToKICB1dGlsL2dydWIuZC8wMF9o
ZWFkZXIuaW46IERpc2FibGUgbG9hZGluZyBhbGxfdmlkZW8gZm9yIEVGSQogIHV0aWwvZ3J1Yi1t
a2NvbmZpZzogQWRkIG5ldyBlbnZpcm9ubWVudCB2YXJpYWJsZQogIGRvY3M6IERvY3VtZW50IG5l
dyBHUlVCX0ZPUkNFX0VGSV9BTExWSURFTyB2YXJpYWJsZQoKIGRvY3MvZ3J1Yi50ZXhpICAgICAg
ICAgICB8ICA3ICsrKysrKysKIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAgICB8ICAzICsrLQogdXRp
bC9ncnViLmQvMDBfaGVhZGVyLmluIHwgMTYgKysrKysrKysrKysrKysrLQogMyBmaWxlcyBjaGFu
Z2VkLCAyNCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKLS0gCjIuNDMuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
