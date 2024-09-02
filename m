Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37EF1C54FC6
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:24:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuqd-00012M-Ch; Sun, 01 Sep 2024 20:23:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqc-00011o-EA
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:10 -0400
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqa-0005an-L8
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:10 -0400
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5334fdabefbso3875581e87.1
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:23:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236586; x=1725841386; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DgzNgFmI8OmAaexuD4jcWcFYdHCNssxZlWDbUZxFkvE=;
 b=ItOfdhulOvQXXl+KDIvPZ580WfAnUphh+TTbKLWY8JtkdP6W9GxIXiLsOrBcKVyXDR
 pf51ZP0JLgcFPbYJ69PcT2grEq4VpuysQfPMiltLCvdTOqmAOBDCvSYlOeQLQg4VTBQq
 02Q9eBXcrfR/Y6yeGx+D9O00J+55yCA+Z8ICJp59KXfESvfkOK7fXc3+/nbUts0/lkDI
 ncPSkDP2VWG3Pj7+0G9+80GTMyUA76s4mM1Z2x5V86FS1x/WCraYtQbpbgqV9SEt1YGV
 v1vWGLyalUvke6DbHibS9R+91nK2Z1aahOTTC78c8SDXq+HZjqhXe7nCO2SZS7VzWXc5
 WU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236586; x=1725841386;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DgzNgFmI8OmAaexuD4jcWcFYdHCNssxZlWDbUZxFkvE=;
 b=OyGjmwtUE1n6VcwdJoT1XOJqRrBl5nnmiTRqMJnp1OdQneX5m9XGV5NIRMFHrJ9CG+
 JmlW5Dgxjy1wiV+YTSirNuRHRNd7mbNmHmnVy4MK8yzyOYpYNxQTFilLvm//YJZQkJNJ
 vr2yY6qYp8bq1ER/TPduF7yUW4Xl4a7F2SVabvFQlDM130OOcsRbWoj4DHf+sAepB+OU
 fQdPJyolQB6Mq0AfLzPBq77iJ6jCCtioKxL1ZlCSgj5bBf8tlq5+0NdBH0aSGrB6GSMe
 wzTx1T8pMqbyUIDkmFdZLDfmf02zUcEIrDDYjK5aTcmILqanOeXDN8G2yiTeujFThLGc
 6j0A==
X-Gm-Message-State: AOJu0YzpPQ4tiks6fhCDeE6PTOFfy7a/a186/2tC39F/DaRzTul5eom7
 iWaUT7r+pMUPSy5xFEU0R9FOlyBUVFpI/e/amRM7rpX/GCJbUMLADlTu3g==
X-Google-Smtp-Source: AGHT+IEfnjl0Mmau7UNBZo9xa0fZHA3pF933geioots5F345mJ9aOFfq8PG8J4CH4Nd4noWP5WFTTg==
X-Received: by 2002:a05:6512:104f:b0:52f:260:c459 with SMTP id
 2adb3069b0e04-5354633a243mr2610271e87.22.1725236585613; 
 Sun, 01 Sep 2024 17:23:05 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354079bbd8sm1396669e87.61.2024.09.01.17.23.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Sep 2024 17:23:04 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 6/6] gentpl: Put startup_raw.S into beginning of the image
Date: Mon,  2 Sep 2024 03:22:54 +0300
Message-Id: <20240902002254.1008-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240902002254.1008-1-phcoder@gmail.com>
References: <20240902002254.1008-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12a.google.com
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
