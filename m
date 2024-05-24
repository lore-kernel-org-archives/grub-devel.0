Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BEF7DC25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 17:42:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAYvO-0004kM-Sg; Fri, 24 May 2024 13:41:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYvF-0004hT-IW
 for grub-devel@gnu.org; Fri, 24 May 2024 13:41:42 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYvC-0004vg-K0
 for grub-devel@gnu.org; Fri, 24 May 2024 13:41:40 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2e6f33150bcso93949081fa.2
 for <grub-devel@gnu.org>; Fri, 24 May 2024 10:41:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716572495; x=1717177295; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=icNM3se9TBVndZnAQ0mFulU+idmnV+bxq3RQ1wE2Idc=;
 b=EWzagxuB6EauQt8CVkiIPDe+FhKyOnscw6Kz4S2y6UvKVPSQIiSGvcDMaQDUk7E0ff
 //A1XjQnimuz0hEwhht/NLCuPhXrpnepe1goSjOqTZNJomGmo8O5/g//Bt3HmLU1403I
 vey5W39iUHuOBn+zpD6U/R6wssNcLN7bjzXepuuoOlgMgSNI1Q8QNcTVTcNgPPrNQAcD
 7TGengn7kOwP2Fl5z49eYT6y1qVOJxhpWuFH2b9tx05gUGQ/7MJoJOVJBGPviIA013Rv
 v8pDuamgMqPaAcAGwJTSu8jNm7EqSjlHzTzT7i/Rdv919cJgM4rYWiuylpcvCzFx08D5
 HV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716572495; x=1717177295;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=icNM3se9TBVndZnAQ0mFulU+idmnV+bxq3RQ1wE2Idc=;
 b=RRWJA1tDSamZNWsQ0Yomd2R3EyNgDAsU7oB7UbT0cXYzgyveC3aSnmH3bhpoh4GCkq
 tVhh0cnMOWvaXiahVh3oiRcSMvCDxgH1Sy9CqffwErFj9Y37fqQGV4AdfXzhNaNNQITm
 lP1t6rPJT5hx5nI+vlxu6JQ8SvnmC48l0HDhUSaP3IArz7gdzIbI18+GsrZuBhZQRU4Y
 fvblcUyFl6mTD521BnY6xT6Bgb7Gsx8GHRQSYj9g9jZ1Faf4dUQveaGyrDdOExW6xsQt
 NDHwsnx6px+RMkQj40MRNQwfcZ5bDyFlrYSUEUFYeU9DKBvDqxklsMQ+8R4IzNy6iK2Y
 bOjQ==
X-Gm-Message-State: AOJu0Yx45DMAqUDqMCaC7YbwamShDMjl+MEVWaOgJ4lEmmiyvj83c+S3
 I6LcHQxhu16i7jBPEwXt/V+JX3oFn6Zng+I2i2K+8RYNO6yl4VFApEJovqlrdt7MjIIcJjQA8CZ
 RqbENmugEIoKkzXghUOZoEM2olIiNsbAKFL7dHA==
X-Google-Smtp-Source: AGHT+IHPc9OShD4MbvtDV3oJoiMc93gLsiIpJVElVGf3OplVjzgqc5S89gnM6eAq1P7Z5OCRSrt5GQ0EPqQQLyGhLIQ=
X-Received: by 2002:a2e:a0cb:0:b0:2e5:67a8:2e5a with SMTP id
 38308e7fff4ca-2e95b099d1dmr20030841fa.13.1716572495379; Fri, 24 May 2024
 10:41:35 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <20240524110402.203880-2-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-2-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 20:41:22 +0300
Message-ID: <CAEaD8JP1m-CvySomXdOc5Jj41S3Qvv6ACBH=EeqKEo=KCZ4Dwg@mail.gmail.com>
Subject: Re: [PATCH 01/15] modules: make .module_license read-only
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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

UmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28KCk9uIEZyaSwgTWF5IDI0LCAyMDI0IGF0
IDI6MDXigK9QTSBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+IHdyb3RlOgo+
Cj4gRnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+Cj4gQ3VycmVudGx5IC5t
b2R1bGVfbGljZW5zZSBpcyBzZXQgd3JpdGFibGUgKHRoYXQgaXMsIHRoZSBzZWN0aW9uIGhhcyB0
aGUKPiBTSEZfV1JJVEUgZmxhZyBzZXQpIGluIHRoZSBtb2R1bGUncyBFTEYgaGVhZGVycy4gIFRo
aXMgcHJvYmFibHkgbmV2ZXIKPiBhY3R1YWxseSBtYXR0ZXJzLCBidXQgaXQgY2FuJ3QgcG9zc2li
bHkgYmUgY29ycmVjdC4KPgo+IFRoaXMgcGF0Y2ggc2V0cyB0aGF0IGRhdGEgYXMgImNvbnN0Iiwg
d2hpY2ggY2F1c2VzIHRoYXQgZmxhZyBub3QgdG8gYmUKPiBzZXQuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Cj4gKGNoZXJyeSBwaWNrZWQgZnJvbSBj
b21taXQgZjY1NjNlMTViYjQ5MGJiNzZhMWE5NWNkMzY0OGZlMDNkMTEzNGQxNCkKPiBTaWduZWQt
b2ZmLWJ5OiBKYW4gU2V0amUtRWlsZXJzIDxqYW4uc2V0amVlaWxlcnNAb3JhY2xlLmNvbT4KPiBT
aWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4gLS0t
Cj4gIGluY2x1ZGUvZ3J1Yi9kbC5oIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBi
L2luY2x1ZGUvZ3J1Yi9kbC5oCj4gaW5kZXggY2QxZjQ2YzhiLi43NTBmYzhkM2QgMTAwNjQ0Cj4g
LS0tIGEvaW5jbHVkZS9ncnViL2RsLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZGwuaAo+IEBAIC0x
MTksNyArMTE5LDcgQEAgZ3J1Yl9tb2RfZmluaSAodm9pZCkKPiAgI2RlZmluZSBBVFRSSUJVVEVf
VVNFRCBfX3VudXNlZF9fCj4gICNlbmRpZgo+ICAjZGVmaW5lIEdSVUJfTU9EX0xJQ0VOU0UobGlj
ZW5zZSkgICAgICBcCj4gLSAgc3RhdGljIGNoYXIgZ3J1Yl9tb2R1bGVfbGljZW5zZVtdIF9fYXR0
cmlidXRlX18gKChzZWN0aW9uIChHUlVCX01PRF9TRUNUSU9OIChtb2R1bGVfbGljZW5zZSkpLCBB
VFRSSUJVVEVfVVNFRCkpID0gIkxJQ0VOU0U9IiBsaWNlbnNlOwo+ICsgIHN0YXRpYyBjb25zdCBj
aGFyIGdydWJfbW9kdWxlX2xpY2Vuc2VbXSBfX2F0dHJpYnV0ZV9fICgoc2VjdGlvbiAoR1JVQl9N
T0RfU0VDVElPTiAobW9kdWxlX2xpY2Vuc2UpKSwgQVRUUklCVVRFX1VTRUQpKSA9ICJMSUNFTlNF
PSIgbGljZW5zZTsKPiAgI2RlZmluZSBHUlVCX01PRF9ERVAobmFtZSkgICAgIFwKPiAgc3RhdGlj
IGNvbnN0IGNoYXIgZ3J1Yl9tb2R1bGVfZGVwZW5kXyMjbmFtZVtdIFwKPiAgIF9fYXR0cmlidXRl
X18oKHNlY3Rpb24oR1JVQl9NT0RfU0VDVElPTihtb2RkZXBzKSksIEFUVFJJQlVURV9VU0VEKSkg
PSAjbmFtZQo+IC0tCj4gMi4zOS4yCj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVs
QGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCgoKCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
