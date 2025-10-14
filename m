Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 775DDCCD185
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 02:30:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8Unc-0001k9-OA; Mon, 13 Oct 2025 22:30:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8Unb-0001jx-0p
 for grub-devel@gnu.org; Mon, 13 Oct 2025 22:30:03 -0400
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8UnZ-0006UN-BI
 for grub-devel@gnu.org; Mon, 13 Oct 2025 22:30:02 -0400
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-46e33b260b9so38864895e9.2
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 19:30:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760408999; x=1761013799; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=CdN+IfNsCgUkpbhzAFIhrdcZqEbrFt3jpcxWcCQse7s=;
 b=E0k9O3wC4/rRssM3YokojyXSiAa5xhsD1xtEVBnM/FJ+9LaEdSzV6YNw08lw9rOjVk
 ctCaaj7gq8LGJJVRadkcuRmwr7tI+UUvOEEGcgX3hNE8qa5Y3WFtBetoIAKqpV0YQ/eZ
 9vyyGOFjOTmsn27NdCP8R1mk/wYyxUOw2gC+is/sJbfmkBElOHZW/L9iSBjDqfAQfc0z
 5y2nT6n4RIrh4SzUQLufQdEZpQxzzfBs9WpLj/W3mdUIpkYAYAjDkmy9ay18RCfUGdBm
 J3xEeHqS5Qwj+yHM/4dN1TmIuwCwct1tUGvlh326twvC/weR7/yy98bzED5+44ZRgS10
 0SAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760408999; x=1761013799;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CdN+IfNsCgUkpbhzAFIhrdcZqEbrFt3jpcxWcCQse7s=;
 b=elFdaXfOQEtUYGwwcv1UKA6Obu7lL2GaZcBK78hJgANMdZ7+6XdgJq04GDxaMnrVUa
 tV9t1WI0qetGCsYk5sdgyjz724DhMzHeg5gVUDG1Mr9ZBEUwDGo8I1z9gD1XBHNCimhx
 c/Qm3GEmYxDnqsLTahNrc6XHK3k3X5FXI2nrAdAcgD3zl0AL3xk6wVXzXzHq8S3lFP7F
 pq/f/k0e9eNWqZllBdT6OtSNZvqUuGt7e9tHczQTSB4seKSTrpitqSxCvUbrETTNQ707
 HHfhHkPxPzcvx9XSV7faP7NsH/IQDhImZlV+G8BQ/qq6O20z+Q3njtJlng+LkN1Zkk2z
 CC8A==
X-Gm-Message-State: AOJu0YwKCkrNRlbcQUYnaaDb+r+cubl3k+cpRSQw5v9rFhtZmTD9lrci
 8ye48jourMSGDXNuaudloCrGH2+GUROcnuHepX0+0N5dJvjnCTiLP1v7whlGZTLbv6o=
X-Gm-Gg: ASbGnct8LhDJKgj66WckOYJ/56lJvDvYIfwUk+51O8FvsCY7mEwPkrQYsiDR3ao/AFW
 SKX4ePAZ26Wu6V02stZVrfXGAJhTujB7cxW5mdYTwtTqocpymxouN/ukGlL5VzxsPJjlQlJ+VAt
 WwF0UxI95cI5iPizxtLABZt6FwhP3GbATmghyNBWl1nr0Yv6G3hNt/ET5z5wq0cjd+xz1gY5n87
 4JnpfxJbGwdkC3sVdhIoyUyo3xRjqsZbtS/aEXrZnG+nlik2fug57NXdBcKRY9NK/VOLTinnDJp
 vrA7xVqkRq5l3Eno3Y3tRDsLlSQTN/6qRNlTPyhllqXFKL4h880YFmE3ycubCXIt20BT0WwkzrL
 x2VhdFp4nho4zLYzBsQN1LDQz/7J7XRo8c4mcDFp9xVmEx0JxBsqdv2DdGQAZv8ChNPFaYYA3pW
 nWHArdjIM=
X-Google-Smtp-Source: AGHT+IEg6/YT/j67N+DIDvf+oDZbtZ2tV5+4Sf/dv8H1nQH3qCGd7ixWo+XjtmgceTU6JsPyfh33bQ==
X-Received: by 2002:a05:6000:40dc:b0:3e9:f852:491 with SMTP id
 ffacd0b85a97d-4266e8e4b75mr15169231f8f.56.1760408999631; 
 Mon, 13 Oct 2025 19:29:59 -0700 (PDT)
Received: from GaryLaptop (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29034f36738sm147755455ad.87.2025.10.13.19.29.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 19:29:59 -0700 (PDT)
Date: Tue, 14 Oct 2025 10:29:54 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 10/13] disk/luks2: Add Argon2 support
Message-ID: <7a7xrwcozuiru6ix5rjqyr4kjndo3g7aneyoznbrlvlbsnc3ie@yw3hbldcb55n>
References: <20250902071805.2584-1-glin@suse.com>
 <20250902071805.2584-11-glin@suse.com>
 <20251013141534.fppcmzurf2c4u7se@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013141534.fppcmzurf2c4u7se@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=glin@suse.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDQ6MTU6MzRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDAzOjE4OjAyUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gTGV2ZXJhZ2UgdGhlIG5ldyBncnViX2NyeXB0b19h
cmdvbjIoKSBmdW5jdGlvbiB0byBhZGQgc3VwcG9ydCBmb3IgdGhlCj4gPiBBcmdvbjJpIGFuZCBB
cmdvbjJpZCBLREZzIGluIExVS1MyCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGds
aW5Ac3VzZS5jb20+Cj4gPiBUZXN0ZWQtQnk6IFdhbGRlbWFyIEJyb2Rrb3JiIDx3YnhAb3BlbmFk
ay5vcmc+Cj4gCj4gSSB0aGluayB0aGlzIHBhdGNoIHNob3VsZCBiZSBhZnRlciBwYXRjaCAjNy4K
PiAKTm8gcHJvYmxlbS4gSSdsbCBtb3ZlIHRoZSBwYXRjaC4KCkdhcnkgTGluCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
