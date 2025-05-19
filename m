Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BAD2C2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 18:21:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH56b-0002In-4P; Mon, 19 May 2025 14:20:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH56N-0002IB-Vo
 for grub-devel@gnu.org; Mon, 19 May 2025 14:20:46 -0400
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH56K-0000V4-Bw
 for grub-devel@gnu.org; Mon, 19 May 2025 14:20:38 -0400
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-73bf5aa95e7so4370334b3a.1
 for <grub-devel@gnu.org>; Mon, 19 May 2025 11:20:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747678833; x=1748283633; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=EmYTjej6gpUdj1grWGcZHy39sJkwDCl+G0eqs8d1yQs=;
 b=l2G27rKRcbVZaStXsfu1ByO6ucpSnq7wBD7hT3y0t5+ZJwOclBohY5C8ckT3bztTMm
 4elF2H/f6ICnXaXXQrfCyqbV5Kiln91LL6pQDAfvHveEQC0CLPYCTSS5L4bvUly5oVEH
 wA51Q0gD4z/8fKC5wBF6FNhJtSAGLN9NCaMhQNytKBY6eoEyW0YCGAwTScqxW23n2LsJ
 aoGjHmGa0Upj32bRxNUK4s0clm+Cdu2+61ARPyXQID/issyWxnM636ooMr83FuvcQXs1
 MJ34w8NTdKrKggTBsq1+8gIYnszl0svBmNexfagJtHLh7PhCho0Tq3utTX8Dzrkuc4ya
 X18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747678833; x=1748283633;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=EmYTjej6gpUdj1grWGcZHy39sJkwDCl+G0eqs8d1yQs=;
 b=XaEbhzRiKRGLJMc3g07rB2it/w5s/0dfBElEFr9XzjfDCQA9biPCSL35tlQ9AaiyBQ
 +UUry0D3MNH6CWU6ulZpv07sVL0UH8kEOTMpGwsNUysy2CtssMdIdrXEGFkMeSLgAVpQ
 fPjQCvLxH3S6psRfzzLnMRPq+LnM+396eUiYfJfz+C5dR4d/7q7iQUXtdXxeX/e2wnh4
 IO1ZAOvfvS+8JpDKeLfvs3T1E6WDyFT02L2yi51vMiAV0HGCptMoiaGola7EwA6EfSna
 j/0mqOnlfotkc7cZwCgcy6ca527BOECagpaLRRn4CsYSJiWAflLXe0/kQIsYQin+sysv
 cFDg==
X-Gm-Message-State: AOJu0YwYydW1Vvsic7xeI2c/hwcRl9Iy9WhNLZqlQfuigV9V34zEB4hr
 vroyiR5JueaoQ4hdQUcKMAVZxyXV7rdB0A3PiYM5IBCASUvnN6lW3tlb
X-Gm-Gg: ASbGncvcFrq2USp2y377qk2Kw417uu8GutUqIvc4dSYIpovkc8l2NaUU+QDbdDTKfII
 dAiQcxVTcqGn40vwoxLYShnyfFn7vqGonygia9wz+fsAuIhsyDvk0wVKjqB4o/leYPqbZ7PVCY5
 W/cj8P1ZxGttgNc5g6RHXT2Gnob7meILVp/LuQacOFaJl0AAc66J4KR8mLb9QELZ8V6HL0nqEGn
 aHMTU6SOtLpQ2Gkbr5QyevVKU1ClrF6DkY5RxaLebGFvddMgjnwiGhg02rZg95xOWvqc46lQxwr
 rGbrNQmCasnwn2BQ6ZjhB4yHa6Pb3LXO75HSzr84LgYtxXulYNz3bf8TtY+9KqNR66wOyOvW
X-Google-Smtp-Source: AGHT+IH5mmjzheRnSN9zeXbiqWAk+sqe6vfiFGpGVXfNdVfWd2nGfd+cIhK02C0wawr6aDP90osYEg==
X-Received: by 2002:a05:6a21:69b:b0:204:4573:d855 with SMTP id
 adf61e73a8af0-2162188b8d0mr18709663637.9.1747678832723; 
 Mon, 19 May 2025 11:20:32 -0700 (PDT)
Received: from [192.168.1.5] ([223.181.109.7])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-742a97375e9sm6565714b3a.73.2025.05.19.11.20.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 19 May 2025 11:20:32 -0700 (PDT)
Message-ID: <37a231a3-5082-40c1-9f38-9b8b663f9321@gmail.com>
Date: Mon, 19 May 2025 23:50:27 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/2] envblk: ignore empty new lines while parsing env
 files
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, alexey.makhalov@broadcom.com,
 daniel.kiper@oracle.com, Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
References: <20250518075121.76584-1-yesshedi@gmail.com>
 <20250518075121.76584-2-yesshedi@gmail.com>
 <20250519171345.jbl5r65uabinse67@tomti.i.net-space.pl>
Content-Language: en-US
From: Shreenidhi Shedi <yesshedi@gmail.com>
In-Reply-To: <20250519171345.jbl5r65uabinse67@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=yesshedi@gmail.com; helo=mail-pf1-x436.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTkvMDUvMjUgMjI6NDMsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBTdW4sIE1heSAxOCwg
MjAyNSBhdCAwMToyMToyMFBNICswNTMwLCBTaHJlZW5pZGhpIFNoZWRpIHdyb3RlOgo+PiBGcm9t
OiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2FkY29tLmNvbT4KPj4KPj4g
RW52aXJvbm1lbnQgZmlsZXMgbWF5IGNvbnRhaW4gZW1wdHkgbGluZXMsIHdoaWNoIHNob3VsZCBi
ZQo+PiBpZ25vcmVkIGR1cmluZyBwYXJzaW5nLiBDdXJyZW50bHksIHRoZXNlIGxpbmVzIGFyZSBu
b3Qgc2tpcHBlZCBhbmQKPj4gcmVzdWx0aW5nIGluIGluY29ycmVjdCBiZWhhdmlvci4gVGhpcyBw
YXRjaCBhZGRzIGEgY2hlY2sgdG8gc2tpcCBlbXB0eQo+PiBsaW5lcyBhbG9uZyB3aXRoIHRob3Nl
IHN0YXJ0aW5nIHdpdGggYCMnLgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBTaHJlZW5pZGhpIFNoZWRp
IDxzaHJlZW5pZGhpLnNoZWRpQGJyb2FkY29tLmNvbT4KPj4gUmV2aWV3ZWQtYnk6IEFsZXhleSBN
YWtoYWxvdiAgPGFsZXhleS5tYWtoYWxvdkBicm9hZGNvbS5jb20+Cj4gCj4gUGxlYXNlIGRvIG5v
dCBhZGQgUkJzIGlmIHJldmlld3MgaGF2ZSBub3QgYmVlbiBkb25lIGluIHB1YmxpYy4KPiBUaG9z
ZSBnaXZlbiBvbiB0aGUgZ3J1Yi1kZXZlbCBjb3VudHMgb25seS4KPiAKPj4gLS0tCj4+ICAgZ3J1
Yi1jb3JlL2xpYi9lbnZibGsuYyB8IDIgKy0KPj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDEgZGVsZXRpb24oLSkKPj4KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvZW52
YmxrLmMgYi9ncnViLWNvcmUvbGliL2VudmJsay5jCj4+IGluZGV4IDJlNGU3OGIxMy4uZjA4ZGFi
YWFkIDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvbGliL2VudmJsay5jCj4+ICsrKyBiL2dydWIt
Y29yZS9saWIvZW52YmxrLmMKPj4gQEAgLTIzNSw3ICsyMzUsNyBAQCBncnViX2VudmJsa19pdGVy
YXRlIChncnViX2VudmJsa190IGVudmJsaywKPj4KPj4gICAgIHdoaWxlIChwIDwgcGVuZCkKPj4g
ICAgICAgewo+PiAtICAgICAgaWYgKCpwICE9ICcjJykKPj4gKyAgICAgIGlmICgqcCAhPSAnIycg
JiYgKnAgIT0gJ1xuJykKPiAKPiBXaHkgZG8gbm90IGFkZCAnXHInIHRvbz8KPiAKPiBEYW5pZWwK
Ck9uIHN1Z2dlc3Rpb24gcmVnYXJkaW5nIFJCcywgd2lsbCBrZWVwIGl0IGluIG1pbmQgZ29pbmcg
Zm9yd2FyZC4KCkkgd2lsbCBhZGQgY2hlY2sgdG8gaWdub3JlICdccicgYW5kIHNlbmQgdjIgc2hv
cnRseS4KClRoYW5rcyBmb3IgdGhlIHJldmlldy4KCi0tIApTaGVkaQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
