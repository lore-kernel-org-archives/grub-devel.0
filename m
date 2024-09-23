Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 830AFCF9C5B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 06:06:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sscCN-00082u-2W; Mon, 23 Sep 2024 02:05:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sscCI-00082F-HG
 for grub-devel@gnu.org; Mon, 23 Sep 2024 02:05:23 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sscCF-0004Lx-Tl
 for grub-devel@gnu.org; Mon, 23 Sep 2024 02:05:21 -0400
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-7a99e8c32c0so435052485a.3
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 23:05:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727071518;
 x=1727676318; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UKDbWZ16ySGm6gheT7TnF1kIKVaW8XDF/Vnj4jQLhtQ=;
 b=ZB9K7nkv9MIzSq5g4QU0ak7UvFSRqYAy7iCK/AQP8Dj4/5f9HujgjpIXp+ttmgYh7J
 PKidPdwsC3FgBSLDQLfPByj8AWTNZ6MBKwzW0G40Lm+sTF/g5d9wn7ICFtpF3QhQoW45
 y5VjtfHQjfUW4+ll+VG4qS4fUAvGDTBhWOfLlDvqnqSP9Zrpvnj8Om19un1hFyxk8BeZ
 XH76znk26G1ngTsXC9gga6bzuBHPXaI6oiMmMQdmRPXkZUbGXv7xX9p4j0D9zy0uF5Iu
 nz/XJ1DCPvFcBq4vE0WTkhS9/OCJw8UqeHRxUVUp7rCMzzBYZQ6DEs04gZBPK985mhlP
 P99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727071518; x=1727676318;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UKDbWZ16ySGm6gheT7TnF1kIKVaW8XDF/Vnj4jQLhtQ=;
 b=ntUCKVApnhoFFBy+heuj6gJjwkxUh0QU6JIK5D1gpQ/9CBzomAE9UjCZv+ls61aMhI
 IVBcFTasdIIiniNA4Pk5JnP61qojHhaBWm1DhTjAILIx17G/HpWmdR+DrT03LG5e+yb+
 D2uRBnBl7zAB/g9uuA2M3envUqZN1apHyvp4N+W97E1M8fcDwfyefNeGlr9OhIUXTRhZ
 TILcG0zOXNxTZfvGNcgRcvBQcklnwiafZjrx/zcFjGbXvH0eu+3jC6+9ONYUNsHFnuzi
 DfWatafM/+2ccU/5yKcr0F95k9aU2FhH2XS8LFe+gtc7wOR3HcsC5qTmROObGZ+uZBlS
 Fmow==
X-Gm-Message-State: AOJu0YwoNH1bnFTKHuDnr/VZ8FaTGXRWT7PmGT1A2BTQwAmuiOxi5MkG
 Sb8773GtglEUdheuyxFiX+rxUOQ12kAd0uMPWTlz3K/4kXR5WuslUVIgBZde4EBT9N0MxiYi1Gw
 =
X-Google-Smtp-Source: AGHT+IGRQ7gIrdpxtHTYSE9U5HFqm5hynfIHHIZAXuvsc6XdHCNlkIDcPyvcJQ5/PiFjeJW5JtOslA==
X-Received: by 2002:a05:6214:469b:b0:6c5:b857:7837 with SMTP id
 6a1803df08f44-6c7bd4cb94amr152725056d6.13.1727071518133; 
 Sun, 22 Sep 2024 23:05:18 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e494a28sm43812706d6.68.2024.09.22.23.05.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 23:05:16 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/4] efi: Load env block from GRUB_ENV EFI variable in
 early init
Date: Mon, 23 Sep 2024 01:04:55 -0500
Message-Id: <d2ad090d7486c5c53926661cecf7672fff822595.1727071157.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727071157.git.development@efficientek.com>
References: <cover.1727071157.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKVGhpcyBhbGxvd3Mgc2V0dGlu
ZyBHUlVCIHZhcmlhYmxlcyBiZWZvcmUgYW55IHVzZXIgaW50ZXJhY3Rpb24gb3IgR1JVQgpzY3Jp
cHQgY2FuIHJ1bi4gSXQgaXMgcHJpbWFyaWx5IGludGVuZGVkIHRvIGJlIHVzZWQgdG8gdHVybiBv
biBlYXJseQpkZWJ1Z2dpbmcuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJl
ZGhhdC5jb20+ClJlcGxhY2UgZ3J1Yl9lZmlfZ3VpZF90IC0+IGdydWJfZ3VpZF90ClNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQog
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIHwgIDEgKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL2lu
aXQuYyAgIHwgMzEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnVi
L2VmaS9lZmkuaCAgICAgIHwgIDUgKysrKysKIDMgZmlsZXMgY2hhbmdlZCwgMzcgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCAwNjNlZjVkZDc4MDEuLjU2OTk3MzZkYWQyMCAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZgpAQCAtMjE5LDYgKzIxOSw3IEBAIGtlcm5lbCA9IHsKICAgZWZpID0ga2Vy
bi9lZmkvYWNwaS5jOwogICBlZmkgPSBrZXJuL2VmaS9zYi5jOwogICBlZmkgPSBrZXJuL2xvY2tk
b3duLmM7CisgIGVmaSA9IGxpYi9lbnZibGsuYzsKICAgaTM4Nl9jb3JlYm9vdCA9IGtlcm4vaTM4
Ni9wYy9hY3BpLmM7CiAgIGkzODZfbXVsdGlib290ID0ga2Vybi9pMzg2L3BjL2FjcGkuYzsKICAg
aTM4Nl9jb3JlYm9vdCA9IGtlcm4vYWNwaS5jOwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL2luaXQuYyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKaW5kZXggMTYzNzA3N2UxZTk2
Li4yZGE2MDM2MTI5YTEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYwpAQCAtMjgsOCArMjgsMTEgQEAKICNpbmNsdWRl
IDxncnViL2Vudi5oPgogI2luY2x1ZGUgPGdydWIvbW0uaD4KICNpbmNsdWRlIDxncnViL2tlcm5l
bC5oPgorCiAjaW5jbHVkZSA8Z3J1Yi9zdGFja19wcm90ZWN0b3IuaD4KIAorI2luY2x1ZGUgPGdy
dWIvbGliL2VudmJsay5oPgorCiAjaWZkZWYgR1JVQl9TVEFDS19QUk9URUNUT1IKIAogc3RhdGlj
IGdydWJfZWZpX2NoYXIxNl90IHN0YWNrX2Noa19mYWlsX21zZ1tdID0KQEAgLTk0LDYgKzk3LDMx
IEBAIGdydWJfc3RhY2tfcHJvdGVjdG9yX2luaXQgKHZvaWQpCiAKIGdydWJfYWRkcl90IGdydWJf
bW9kYmFzZTsKIAorLyogSGVscGVyIGZvciBncnViX2VmaV9lbnZfaW5pdCAqLworc3RhdGljIGlu
dAorc2V0X3ZhciAoY29uc3QgY2hhciAqbmFtZSwgY29uc3QgY2hhciAqdmFsdWUsCisJIHZvaWQg
KndoaXRlbGlzdCBfX2F0dHJpYnV0ZV9fKChfX3VudXNlZF9fKSkpCit7CisgIGdydWJfZW52X3Nl
dCAobmFtZSwgdmFsdWUpOworICByZXR1cm4gMDsKK30KKworc3RhdGljIHZvaWQKK2dydWJfZWZp
X2Vudl9pbml0ICh2b2lkKQoreworICBncnViX2d1aWRfdCBlZmlfZ3J1Yl9ndWlkID0gR1JVQl9F
RklfR1JVQl9WQVJJQUJMRV9HVUlEOworICBzdHJ1Y3QgZ3J1Yl9lbnZibGsgZW52YmxrX3MgPSB7
IE5VTEwsIDAgfTsKKyAgZ3J1Yl9lbnZibGtfdCBlbnZibGsgPSAmZW52YmxrX3M7CisKKyAgZ3J1
Yl9lZmlfZ2V0X3ZhcmlhYmxlICgiR1JVQl9FTlYiLCAmZWZpX2dydWJfZ3VpZCwgJmVudmJsa19z
LnNpemUsCisgICAgICAgICAgICAgICAgICAgICAgICAgKHZvaWQgKiopICZlbnZibGtfcy5idWYp
OworICBpZiAoZW52YmxrX3MuYnVmID09IE5VTEwgfHwgZW52YmxrX3Muc2l6ZSA8IDEpCisgICAg
cmV0dXJuOworCisgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgTlVMTCwgc2V0X3Zhcik7
CisgIGdydWJfZnJlZSAoZW52YmxrX3MuYnVmKTsKK30KKwogdm9pZAogZ3J1Yl9lZmlfaW5pdCAo
dm9pZCkKIHsKQEAgLTEwNSw2ICsxMzMsOSBAQCBncnViX2VmaV9pbml0ICh2b2lkKQogICAvKiBJ
bml0aWFsaXplIHRoZSBtZW1vcnkgbWFuYWdlbWVudCBzeXN0ZW0uICAqLwogICBncnViX2VmaV9t
bV9pbml0ICgpOwogCisgIC8qIFBvcHVsYXRlIGVudmlyb25tZW50IHdpdGggdmFyaWFibGVzIGZy
b20gRUZJIGVudmJsaywgaWYgaXQgZXhpc3RzLiAgKi8KKyAgZ3J1Yl9lZmlfZW52X2luaXQgKCk7
CisKICAgLyoKICAgICogTG9ja2Rvd24gdGhlIEdSVUIgYW5kIHJlZ2lzdGVyIHRoZSBzaGltX2xv
Y2sgdmVyaWZpZXIKICAgICogaWYgdGhlIFVFRkkgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZC4KZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5o
CmluZGV4IGE1Y2Q5OWU1YWZhOS4uM2VkZjQ0ZGJkYTQ5IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dy
dWIvZWZpL2VmaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgKQEAgLTI1LDYgKzI1LDEx
IEBACiAjaW5jbHVkZSA8Z3J1Yi9lZmkvYXBpLmg+CiAjaW5jbHVkZSA8Z3J1Yi9lZmkvcGUzMi5o
PgogCisjZGVmaW5lIEdSVUJfRUZJX0dSVUJfVkFSSUFCTEVfR1VJRCBcCisgIHsgMHg5MTM3NmFm
ZiwgMHhjYmE2LCAweDQyYmUsIFwKKyAgICB7IDB4OTQsIDB4OWQsIDB4MDYsIDB4ZmQsIDB4ZTgs
IDB4MTEsIDB4MjgsIDB4ZTggfSBcCisgIH0KKwogI2RlZmluZSBHUlVCX0xJTlVYX0FSTV9NQUdJ
Q19TSUdOQVRVUkUgMHgwMTZmMjgxOAogCiBzdHJ1Y3QgbGludXhfYXJjaF9rZXJuZWxfaGVhZGVy
IHsKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
