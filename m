Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C68F2CCD184
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 04:47:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8WwG-0004w2-7f; Tue, 14 Oct 2025 00:47:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WwF-0004vt-Am
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:47:07 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WwD-0001NK-7b
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:47:07 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3ee12807d97so3322432f8f.0
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 21:47:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760417223; x=1761022023; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=9cQyn9Sw0/ZmUnc8m0vCs+a+h/QY+CfWWhkC+PTeSuE=;
 b=I/NNkMnvBQHC1nOe/Dg/fTlhBowyQl1Q5M0k9RDWa9QIP7cSitUt/Oy5qohXUYE4F2
 SwNLQT4JGSMBMjsID/sc868pIkTKy3p5/UYAZXaWR9Y1dbCAkktTDeyewPG4Icratq54
 v2+XiXyv/B+MOLNzV93S5oNO5ZBd9Tqp8Zk/0905gs5V9gG3LSoiqOZQ3Ay23YFD5B2W
 zsLvYKRhzj63ruG+IybZEwzYXT13YzLOxiahgDqPSqkvgOuUDYmxgqbODdvR339gdjJh
 vzQQEjz4rlB0b2vzq0Igtei5MGa0VBOXNijugGEn9rGldxPR4hsTDS+4RvUQy4fkCaMh
 SMjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760417223; x=1761022023;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9cQyn9Sw0/ZmUnc8m0vCs+a+h/QY+CfWWhkC+PTeSuE=;
 b=JAdPDpGFDHklibdrKFT0xbpgeRJPWimVPj7KQeWJZK7bRYhSvtSIXn8nW9GF1+5zAW
 SLp36rHUbQLSt4616l1NB85IbeMSvU0Z+/D45G5qsd3SOwfhXAnq401kIoHZeWaJygQ3
 GfuNrUk17X1Y22YaEvN0IvJF32wvb7rhLEKwZgVmm+6oWOacW5V26W30xHeidhoN+op3
 BTLLILG77QfhnI6btXWH+otmxGwy9AM2r5L2qaxC78psE+kwr76FtKwW49EfpfxTrChA
 1NABM2rXiONZr1e9VGbu+5C4tGITM9gbMyTJshLI9xellfb368/yQfFz8K1TDZLFKw0y
 W+Rg==
X-Gm-Message-State: AOJu0Yy6r/tU8ISeES15PDKOhbqJunfDl+mwKWwydd8p9+58FVARHxfr
 kC5DBRigKI/mVPtl3v69+rsAb2vnnKi3iVH0qjcW9YeEjZ5he+B3yzUBpp6bP6qs+Fc=
X-Gm-Gg: ASbGnct0yPbPkINYgn0Jyd4xMngREh16geSliLyqwLm5aBUoFJYhZ6uXnxcaEqx1C42
 0LGmc7ODZZSbQBDMYSvPbY4EChWi/4F/eU1q66LfOY1v4WNrTMyl64zpUJLvbtlnxVq/hH1qrA0
 rcH6GLVrLZpuDRL0o4KfBqXmVsivFJNJmAolvKdYrpRb4dB7Wi9DoE+kOHZVb+xZlK0+qH8Yhkk
 ttkKfYXHuYt9u7M6Rc5Y/f3ZiCwpItqmpe5u/7xW/iugifCnV4QhQH1AR8k2dFzxoL/JuniY8UK
 OotVBClyOcKr1N1xeNnqG3HOht3VbIPTc6/5jYs3e53BEnOK2BnHhGxuUsQk8onCR37YlH9a7r7
 333t9ZBzhpF5iB6fvwY9fEcj0fSF0Gzhgbfw0D7kXZYSevqGpFzhek/2IlE2lq9Cs8PHxkYftcT
 3PGk9PK3mnzi2QGyT878bZjHJdTVQJ/OeGaU2ljKhPUicC
X-Google-Smtp-Source: AGHT+IGxIC4a0FvyPdcLOqb3uxn/YoHEXABlpZAQvtbhRl3J7ErZVVcQY4gXHW24Z+i5tBzRrH5cMw==
X-Received: by 2002:a05:6000:609:b0:3ec:1b42:1f93 with SMTP id
 ffacd0b85a97d-4266e8f7f8dmr13635981f8f.37.1760417222851; 
 Mon, 13 Oct 2025 21:47:02 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b67bab72112sm5988847a12.2.2025.10.13.21.47.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 21:47:02 -0700 (PDT)
Date: Tue, 14 Oct 2025 12:47:00 +0800
To: Neal Gompa <ngompa13@gmail.com>
Subject: Re: [PATCH v4 12/12] btrfs: update doc link for bootloader support
Message-ID: <bnobj75h3z3vgf6khbgw2kum36cuesp3wouiutwgoqlcjr7ujg@s2hzdxilc7zb>
Mail-Followup-To: Neal Gompa <ngompa13@gmail.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-13-mchang@suse.com>
 <CAEg-Je-h0Lpm-g3vqf+ruRbwFEWFhS88Oj+zfjttx072FkwHRw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEg-Je-h0Lpm-g3vqf+ruRbwFEWFhS88Oj+zfjttx072FkwHRw@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBPY3QgMTAsIDIwMjUgYXQgMDY6MTA6MDRQTSAtMDQwMCwgTmVhbCBHb21wYSB3cm90
ZToKPiBPbiBUaHUsIE9jdCA5LCAyMDI1IGF0IDM6MTnigK9BTSBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+IHdyb3RlOgo+ID4KPiA+IFRoZSBvbGQgd2lraSBsaW5rIGlzIG9ic29sZXRl
IGFuZCBubyBsb25nZXIgdXBkYXRlZCwgY2hhbmdlIGl0IHRvIHRoZQo+ID4gY3VycmVudCBkb2N1
bWVudGF0aW9uLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9mcy9idHJmcy5jIHwgMiArLQo+ID4gIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+ID4KPiAKPiBNYWtl
cyBzZW5zZSwgdGhvdWdoIEkgd291bGQgYWxzbyBiZSBva2F5IHdpdGgganVzdCByZWZlcmVuY2lu
ZyBpdCBieQo+IHRoZSBtYW4gcGFnZSBhcyAiYnRyZnMoNSkiIGluc3RlYWQuCgpJbmRlZWQgIm1h
biA1IGJ0cmZzIiBoYXMgYSBib290bG9hZGVyIHN1cHBvcnQgc2VjdGlvbiB0aGF0IGNvdmVycyB0
aGlzCmFzIHdlbGwuIEkgd2FzIG5vdCBhd2FyZSBvZiBpdCBlYXJsaWVyLiBJIHdpbGwgYWRkIHNv
bWUgdGV4dCBmb3IgaXQKZ2l2ZW4gbWFuIHBhZ2VzIGFyZSBoYW5keSB0byBjaGVjay4KCj4gCj4g
U2luY2UgdGhpcyBpcyBhIG1vcmUgYWNjdXJhdGUgbGluaywgaXQncyBmaW5lIHdpdGggbWUuCj4g
Cj4gUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KClRoYW5rcyBh
IGxvdCBmb3IgeW91ciBoZWxwIGluIHJldmlld2luZyB0aGUgcGF0Y2hlcy4gSSdsbCBhZGQgeW91
cgpSZXZpZXdlZC1ieSBpbiBuZXh0IHZlcnNpb24uCgpSZWdhcmRzLApNaWNoYWVsCgo+IAo+IAo+
IAo+IC0tIAo+IOecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9u
bHkgb25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
