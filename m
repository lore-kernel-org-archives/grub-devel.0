Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C0B4C4345F
	for <grub-devel@archiver.kernel.org>; Wed,  1 May 2024 08:17:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s259e-0004uZ-KO; Wed, 01 May 2024 04:17:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s259d-0004uG-63
 for grub-devel@gnu.org; Wed, 01 May 2024 04:17:29 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s259Z-0000bK-Iw
 for grub-devel@gnu.org; Wed, 01 May 2024 04:17:28 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2db17e8767cso78484281fa.3
 for <grub-devel@gnu.org>; Wed, 01 May 2024 01:17:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1714551442; x=1715156242; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=18qa2cnA8x/ImFB8PbqLT/1leZUBdKlLVGtxqUvVL38=;
 b=W437jINfADplJwCHCavGToSgZUQ/NOpYVPVCkpoO1hB/xLnEo5nBGSsOLc/j/UTy8v
 Rfng7+rxxH0EyVRlods67bBoLIEbeqjyQ+bfXf2JBrN+9+rdgcL7CuKh9zQfWRAPXh4U
 BhvDKJuTSShWx5DLUp/v6+7WOQUo8a17qiXdQi2277p+4fmKgbxH8jF/4meADnoLtdAe
 WnuL0MToakkyO19KkrkCf1dnAI28yXGpMVYXY3qILY/oe5Fk9tkQy6kI1gMr+4cXraPw
 w9oC0PmElkK5zoJu2nIPvPtXj9pM3aHcNXPIq4D/vcnrv9DoVYpMG3LSCsJjmKNB7n/k
 dZ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714551442; x=1715156242;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=18qa2cnA8x/ImFB8PbqLT/1leZUBdKlLVGtxqUvVL38=;
 b=UIE8NJY1MmPWbXcILUpb/1ZNtYcnwXopA80bF9k5zKFb9U5T1yviZHws8U1wKQGC0X
 AHNSw/wOXDJskHNJ5/ZvVGchv8mXNQQ/FM7yjNAAdFyxxaEypJMiZYCY7Mawfi+l+NiR
 oJpoAF/Y5l2lPL1laJG/2tM0VZOUWBhtDtWn8sOUBzDJ7WquVafB2SXDixA1j62YrNBi
 ABIF/sQ1IZLMsh7Wy7dTDeTUhD5W1S3A+Rg0YuBG+mLKkd6AJTX9VQG32iyKTTEjqcMm
 5PSfiwgJnE3atcFF8cPAnYopfryQmWmKFz3fRdN3AgSVRQlfBb28OJCa2ZnFcOPfjTIN
 NSsg==
X-Gm-Message-State: AOJu0Yzav9r2hXO9dNUlh4IcZNJfe6oqJtE0s8lOkonorVpBSMsrLKe4
 17ytlxp+eIfJKEQI2ZK4F9nd42r93YuU660i9OcMo59LhpEqqTBwv3PySW4p20vssVlA4MQ8QpG
 DnRmaqoZ/7Td913KsUxsU/EfHypI=
X-Google-Smtp-Source: AGHT+IEOuKKNnSONI1BPWrYVxbaTsM6l9Jk0/XyZRWdM7YJRBnJ77Li6CKuE3eYulV1vREUXyfWnUiuzG17TVL6+/0I=
X-Received: by 2002:a2e:2286:0:b0:2da:aa0:f948 with SMTP id
 i128-20020a2e2286000000b002da0aa0f948mr1269264lji.8.1714551441537; Wed, 01
 May 2024 01:17:21 -0700 (PDT)
MIME-Version: 1.0
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
 <e2155e0d-74a0-409b-93bb-1773995fa89e@sjtu.edu.cn>
In-Reply-To: <e2155e0d-74a0-409b-93bb-1773995fa89e@sjtu.edu.cn>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 1 May 2024 11:17:08 +0300
Message-ID: <CAEaD8JPCvOgcp_4eJd8ET4vV-mNW1MkAsXdi2dNXo=7X1c2+9g@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] fs/erofs: Add support for EROFS
To: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: grub-devel@gnu.org, Gao Xiang <hsiangkao@linux.alibaba.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

T24gVHVlLCBBcHIgMzAsIDIwMjQgYXQgNDoyN+KAr1BNIFlpZmFuIFpoYW8gPHpoYW95aWZhbkBz
anR1LmVkdS5jbj4gd3JvdGU6Cj4KPgo+PiArICBlcnIgPSBncnViX2Rpc2tfcmVhZCAoZGlzaywg
RVJPRlNfU1VQRVJfT0ZGU0VUID4+IEdSVUJfRElTS19TRUNUT1JfQklUUywgMCwKPj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgc2l6ZW9mIChzYiksICZzYik7Cj4+ICsgIGlmIChncnViX2Vycm5v
ID09IEdSVUJfRVJSX09VVF9PRl9SQU5HRSkKPj4gKyAgICBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfRlMsICJub3QgYSB2YWxpZCBlcm9mcyBmaWxlc3lzdGVtIik7Cj4KPiBPVVRfT0ZfUkFOR0Ug
aXMgYWxyZWFkeSB0cmVhdGVkIHRoZSBzYW1lIGFzQkFEX0ZTIGluIGNvbnRleHQgb2Ygb3Blbmlu
ZyBhIGZpbGUKPj4KPj4KPgo+IFNvcnJ5LCBJIGRpZG4ndCBmdWxseSB1bmRlcnN0YW5kIHRoYXQu
IEkgY29waWVkIHNpbWlsYXIgbG9naWMgZnJvbSB0aGUgZXh0MiBkcml2ZXIgKGZzL2V4dDIuYyku
Cj4KPiBBcmUgeW91IHN1Z2dlc3RpbmcgdGhhdCBJIHNob3VsZCByZW1vdmUgdGhlIGVycm9yIGNv
ZGUgY29udmVyc2lvbiBoZXJlPwo+CgpZZXMuIFNpbmNlIDIwMTIgKGNvbW1pdCBiZmIzMjBjNjQ0
ZTJhM2VhNDYzZjhiYmY3MjUwN2IyZjdiNzEzMmQwKSB0aGlzCmxvZ2ljIGlzIG5vIGxvbmdlciBu
ZWNlc3NhcnkuIGV4dDIgaGFzIHRoaXMgbG9naWMgYmFjayBmcm9tIDIwMDkgYW5kCnByb2JhYmx5
IHNob3VsZCBiZSByZW1vdmVkIGJ5IG5vdwoKPgo+IEFsbCB0aGUgb3RoZXIgc3VnZ2VzdGlvbnMg
YXJlIGdyZWF0LCBJIHdpbGwgcmVwbHkgaW4gc3Vic2VxdWVudCBlbWFpbHMuCj4KPgo+IFRoYW5r
cywKPgo+IFlpZmFuIFpoYW8KCgoKLS0gClJlZ2FyZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJp
bmVua28KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
