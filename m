Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C10ACF2568
	for <grub-devel@archiver.kernel.org>; Sat, 12 Oct 2024 15:01:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szdcR-0005c4-3Q; Sat, 12 Oct 2024 11:01:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1szdcP-0005bu-TY
 for grub-devel@gnu.org; Sat, 12 Oct 2024 11:01:21 -0400
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1szdcO-0005zH-9m
 for grub-devel@gnu.org; Sat, 12 Oct 2024 11:01:21 -0400
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-a99c0beaaa2so256845266b.1
 for <grub-devel@gnu.org>; Sat, 12 Oct 2024 08:01:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728745278; x=1729350078; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Q4sEMcsRZ0wGU5XneHqBnThsWMxMtnK5pSdYtF1V7TE=;
 b=iFUHW6ktVeJHoPVy76xdqPXgPLCjf+a/Klo267HwJu6dA8LuMFB7JdEo3if9xxuhLD
 ao1efRVhIAudujaSVYkYdswdpWKhibk309c+HGpfjgMYAbUHwmNc3ta5wxB/jxeCRrrd
 C2O+4FZeBYGkTxfFIX79TtstL0UaLlf+rYnOTqj9ZulmNa3hOs96p2Q9Tf2MKJDDfLme
 MdcsXzJgCdM7NS8bv46SASMFe/z3Iye025gs+q50lDGEBNtbFGh5BFuDJxOwBK64kCN8
 GD3VLONII3iLjCVbvLh+D6vUcNfA+jA0kJTR+Joy5mtlKW1QI9SnbO3LftdPzQg976Wa
 O+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728745278; x=1729350078;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Q4sEMcsRZ0wGU5XneHqBnThsWMxMtnK5pSdYtF1V7TE=;
 b=WHhxeT5EY04d63X+8C/2julvCRyJtpeq1YoMYCfNQA4gnL+60Kj5KEVa4GrplBD/as
 EdONcrZV3HwqCC0ZFh1PMbB7eA+1Z02hm84uVK+7QiEuaGdVniCyNNGpkrUPLEpHm75S
 r0YGBT0q4koIgHxm799mhiWeSY1IxhdrAG4KqdItHayhfiprbJOdPHG/793YFqGCRWOk
 hplG1+/BFYE59kw0+a2e9s/yPLfErRgFWWDyccT0Ruk6kVF/wmLnY54Q2D/TyxQhHMEH
 HdrtepDG1eytFAaVhtPdYScXVjA6hdzcEvsdwirBap5ZjutWnUxjwPf5hfro+ZOFlasI
 bO/w==
X-Gm-Message-State: AOJu0YxSrq6oO066Sm1sFLlF6Nem7woIzDifJeOZsrtWz1X1205uSdp0
 raTNPe87+DmBu9NrLQhnSLv7EDtls57X40yDGyqOJ2MuY6WjIjR58Ha+O+XG/iurzuWolxvUMF7
 xNgutWIab1Sd0yV64x1L1qsK4PI2RlpyK4+g=
X-Google-Smtp-Source: AGHT+IGcjW2jOhDQjpjta/u3+nnnBQcp9t8qDxhhiiPHtytwH2so9kXtMHxmSo0QA9Qt8ugLkiIKXKDzxLyXIgp9Meg=
X-Received: by 2002:a17:906:c10f:b0:a86:a41c:29b with SMTP id
 a640c23a62f3a-a99b9415b08mr526041666b.8.1728745277709; Sat, 12 Oct 2024
 08:01:17 -0700 (PDT)
MIME-Version: 1.0
References: <20241011223836.368273-1-lsandova@redhat.com>
 <20241011223836.368273-13-lsandova@redhat.com>
In-Reply-To: <20241011223836.368273-13-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sat, 12 Oct 2024 11:00:41 -0400
Message-ID: <CAEg-Je-=m+DGA-TLXGVEBuiXjHq6+aibVY0jDqy8aHMmk5NgFA@mail.gmail.com>
Subject: Re: [PATCH v2 28/30] btrfs: Grub not working correctly with btrfs
 snapshots (bsc#1026511)
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gRnJpLCBPY3QgMTEsIDIwMjQgYXQgNjozOeKAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5j
b20+Cj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4g
U2lnbmVkLW9mZi1ieTogUm9iYmllIEhhcndvb2QgPHJoYXJ3b29kQHJlZGhhdC5jb20+CgpDYW4g
d2UgaGF2ZSBhIGRlc2NyaXB0aW9uIG9mIHdoYXQgdGhpcyBwYXRjaCBkb2VzIGZvciB0aGUgY29t
bWl0Cm1lc3NhZ2U/IFRoZSBidWcgcmVwb3J0WzFdIGlzIHByaXZhdGUsIHNvIEkgaGF2ZSBubyBj
b250ZXh0IGhlcmUuCgpbMV06IGh0dHBzOi8vYnVnemlsbGEuc3VzZS5jb20vMTAyNjUxMQoKCgoK
Ci0tCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25l
IHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
