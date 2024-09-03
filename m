Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82140CD37AE
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 18:00:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXoI-0007fK-Mo; Tue, 03 Sep 2024 13:59:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXoA-0007dw-8d
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:14 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo8-00085y-FT
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:13 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2f3f163e379so4265561fa.3
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:59:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386350; x=1725991150; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DgzNgFmI8OmAaexuD4jcWcFYdHCNssxZlWDbUZxFkvE=;
 b=escQqOnMc/7abGjTI0GHtGWrnKGW8QuiVlcnbNenw8xrWhi3ccFJ8QWPD1W4Fcg3L9
 3y9iKaCKTjh1uVVCVs+KPiqBtJaKj1JAf4h60082DiE2pjDdKYlafXB+7lgOZzK3EQJr
 YBbahAJBkucJGrfVWZKXhSHs1zVwjzV31VhkMkGg/jT1NtJxcPCYPY3Ao1Y9u8nh4FSx
 gz4nByn6e8IJ4zLT1MJlUJ8eoinsYOW6zp9GFmA4U7PqBawyLVqY2utfvXVsuThwZfc6
 nHWsmHa9ngqDjqPVETM5U/PPD+Pw7bqk6ISdu7t54JwlLk8Sd8AI4pqYJ5qwp5Imcd+8
 /WwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386350; x=1725991150;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DgzNgFmI8OmAaexuD4jcWcFYdHCNssxZlWDbUZxFkvE=;
 b=Ez+VVCsPPiwjVboOEQcD7DXZ3Z0QkwCd2eSzxl3Xsgz4akRkKUdloVyxGo7YHMGXMH
 LvNz3Xqh5fjAPMdmMvE/Daq5ZL3BWLJEKH2D1dSgZQK817eETltmQ9mDdoRT3OVbnk3v
 kqWqLHaNUG+QPOecIGvLufpbI5UlZSpuhZFqyJwJDr7gZPVyQDhevVhL2NBe45OmOWkb
 IjI3lWk/O9pnu7eQx3mxx7Z4uw5CiGXWnpe6hbOBI/RyOOFzj2ZY7rojcRw0Pdc8kGcF
 fblQEf4b0Xz11H/EHILkyKfpv3dyEsgTm0fs+f/QK1PEzaUubNUn24MfFsffHp5I4eX0
 xwmA==
X-Gm-Message-State: AOJu0Yxb6y2IgI5V/mDnR6GtPBrJSYhJ8RgzV1E6pyFmWEiJqoEA6t1W
 7wVcOUakAr2wYEF9NeoJVOWdKkLSbhZPK29yyUOV2YnxEH2LNfxe6PZoO+s4fmY=
X-Google-Smtp-Source: AGHT+IGI3c0uIQ7jLENE3gjn11yS0URUBWNMnqjLWYc0+77EGRyeaEYmSzaj7Z3D6et7KfVbA+u6ig==
X-Received: by 2002:a05:651c:19ac:b0:2ef:1b1b:7f42 with SMTP id
 38308e7fff4ca-2f610893553mr170591401fa.36.1725386350048; 
 Tue, 03 Sep 2024 10:59:10 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f615171bbcsm23172641fa.93.2024.09.03.10.59.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:59:08 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 5/7] gentpl: Put startup_raw.S into beginning of the image
Date: Tue,  3 Sep 2024 20:58:50 +0300
Message-Id: <20240903175852.27019-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240903175852.27019-1-phcoder@gmail.com>
References: <20240903175852.27019-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T3RoZXJ3aXNlIGl0IGJyZWFrcyB0aGUgZGVjb21wcmVzc29ycyBmb3IgbWlwcyBwbGF0Zm9ybXMK
ClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgot
LS0KIGdlbnRwbC5weSAgICAgICAgICAgICAgICAgICB8IDQgKystLQogZ3J1Yi1jb3JlL01ha2Vm
aWxlLmNvcmUuZGVmIHwgNCArKy0tCiAyIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwg
NCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9nZW50cGwucHkgYi9nZW50cGwucHkKaW5kZXgg
M2IxMmVjYTZjLi5kOGM2OTY1ZDggMTAwNjQ0Ci0tLSBhL2dlbnRwbC5weQorKysgYi9nZW50cGwu
cHkKQEAgLTYzNCw3ICs2MzQsNyBAQCBkZWYgZXh0cmFfZGlzdChkZWZuKToKIGRlZiBleHRyYV9k
ZXAoZGVmbik6CiAgICAgcmV0dXJuIGZvcmVhY2hfdmFsdWUoZGVmbiwgImRlcGVuZHMiLCBsYW1i
ZGEgdmFsdWU6IHZhbHVlICsgIiAiKQogCi1kZWYgcGxhdGZvcm1fc291cmNlcyhkZWZuLCBwKTog
cmV0dXJuIHBsYXRmb3JtX3ZhbHVlcyhkZWZuLCBwLCAiIikKK2RlZiBwbGF0Zm9ybV9zb3VyY2Vz
KGRlZm4sIHApOiByZXR1cm4gcGxhdGZvcm1fdmFsdWVzKGRlZm4sIHAsICJfaGVhZCIpICsgcGxh
dGZvcm1fdmFsdWVzKGRlZm4sIHAsICIiKQogZGVmIHBsYXRmb3JtX25vZGlzdF9zb3VyY2VzKGRl
Zm4sIHApOiByZXR1cm4gcGxhdGZvcm1fdmFsdWVzKGRlZm4sIHAsICJfbm9kaXN0IikKIAogZGVm
IHBsYXRmb3JtX3N0YXJ0dXAoZGVmbiwgcCk6IHJldHVybiBwbGF0Zm9ybV9zcGVjaWZpY192YWx1
ZXMoZGVmbiwgcCwgIl9zdGFydHVwIiwgInN0YXJ0dXAiKQpAQCAtNjYwLDcgKzY2MCw3IEBAIGRl
ZiBmaXJzdF90aW1lKGRlZm4sIHNuaXBwZXQpOgogZGVmIGlzX3BsYXRmb3JtX2luZGVwZW5kZW50
KGRlZm4pOgogICAgIGlmICdlbmFibGUnIGluIGRlZm46CiAgICAgICAgIHJldHVybiBGYWxzZQot
ICAgIGZvciBzdWZmaXggaW4gWyAiIiwgIl9ub2Rpc3QiIF06CisgICAgZm9yIHN1ZmZpeCBpbiBb
ICIiLCAiX2hlYWQiLCAiX25vZGlzdCIgXToKICAgICAgICAgdGVtcGxhdGUgPSBwbGF0Zm9ybV92
YWx1ZXMoZGVmbiwgR1JVQl9QTEFURk9STVNbMF0sIHN1ZmZpeCkKICAgICAgICAgZm9yIHBsYXRm
b3JtIGluIEdSVUJfUExBVEZPUk1TWzE6XToKICAgICAgICAgICAgIGlmIHRlbXBsYXRlICE9IHBs
YXRmb3JtX3ZhbHVlcyhkZWZuLCBwbGF0Zm9ybSwgc3VmZml4KToKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRl
eCA3MDVkNzNmYWIuLjA2M2VmNWRkNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtNTM2LDcgKzUzNiw3
IEBAIGltYWdlID0gewogCiBpbWFnZSA9IHsKICAgbmFtZSA9IHh6X2RlY29tcHJlc3M7Ci0gIG1p
cHMgPSBib290L21pcHMvc3RhcnR1cF9yYXcuUzsKKyAgbWlwc19oZWFkID0gYm9vdC9taXBzL3N0
YXJ0dXBfcmF3LlM7CiAgIGNvbW1vbiA9IGJvb3QvZGVjb21wcmVzc29yL21pbmlsaWIuYzsKICAg
Y29tbW9uID0gYm9vdC9kZWNvbXByZXNzb3IveHouYzsKICAgY29tbW9uID0gbGliL3h6ZW1iZWQv
eHpfZGVjX2Jjai5jOwpAQCAtNTU0LDcgKzU1NCw3IEBAIGltYWdlID0gewogCiBpbWFnZSA9IHsK
ICAgbmFtZSA9IG5vbmVfZGVjb21wcmVzczsKLSAgbWlwcyA9IGJvb3QvbWlwcy9zdGFydHVwX3Jh
dy5TOworICBtaXBzX2hlYWQgPSBib290L21pcHMvc3RhcnR1cF9yYXcuUzsKICAgY29tbW9uID0g
Ym9vdC9kZWNvbXByZXNzb3Ivbm9uZS5jOwogCiAgIGNwcGZsYWdzID0gJy1ER1JVQl9FTUJFRF9E
RUNPTVBSRVNTT1I9MSc7Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
