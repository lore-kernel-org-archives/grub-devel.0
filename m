Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D900BC3DA4A
	for <grub-devel@archiver.kernel.org>; Tue, 20 Aug 2024 07:16:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sgJ6A-0001cb-GV; Tue, 20 Aug 2024 03:16:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sgJ67-0001c6-1c
 for grub-devel@gnu.org; Tue, 20 Aug 2024 03:16:07 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sgJ64-0001iI-PV
 for grub-devel@gnu.org; Tue, 20 Aug 2024 03:16:06 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-371ba7e46easo1055718f8f.0
 for <grub-devel@gnu.org>; Tue, 20 Aug 2024 00:16:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1724138162; x=1724742962; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=WFwM3qVn+tvE/WK2Ml/c5Ghc2J6Mwu/zb0Cq0+SSSFI=;
 b=QD8HIzq5wYpZmcN8sisStIavDOaJZSBQ05TMIqB6Es4D63w1+Cguw6YMNY+o1R8yjo
 KZF7ZuzLApzQdwyWoc9glKHn6kmbzt96T/72V8IeNTV0Or0Auw87kQ70szEXv9Dn5/x/
 4prYncGSjks6wfIYBRHzVt+/9OSyLi6G+i6BAAJQC49covq0jNi6OyI45y2uco82kajp
 rp841eTxHWAMsR5e4KLP6FwlhTeTLLvvQg9Yd6NSX8zMs///XXypCVWRd+OH9AmmsnwL
 MmVxV9TwelmupHPReIA/OZrl1GYlD0G5iH6gFZtuS+L5x2dEQ4j7pJzbwyGXMr+lXtab
 zZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1724138162; x=1724742962;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WFwM3qVn+tvE/WK2Ml/c5Ghc2J6Mwu/zb0Cq0+SSSFI=;
 b=XShbzzYicCqUEtfYvmdOQa73oOwZbp+17MD7b3M4l/uaNQ7fZK/F4oFLqPRhSTkRPQ
 EkG3LLqa73kW0BmhBTdr5Job4e+GxUsT30pcxWw/QHoNDWQ6Gc4OjkHPX4bDgMepPssv
 xN7kF3ff9zfug/VStVq1m/QFKw+6hxZWQv/Qjx0pVoBAUP8lk6uDYLQCP6XIPXxYhiym
 GDI5APfyFjZjCK9wy6Hl7Gec6eyzXnHn0ulKIJiafkidVTi7QYRuiyLB+3LLT7CQFZum
 J5wtzeL/QjxxPxqDvaMl5gJMMD53BsiEC3+IBzxsr2pbyoTruLJPi9w+LKBU9gD+ARY9
 Pw0w==
X-Gm-Message-State: AOJu0YzvBtRkJyYhMwiGOsBi2a22wzJuyZvj1BncZUsIIUBrhF98iEPP
 oAkJELgTuf/nc41GgXVqAy4oea6UhGE2nMjrBI5B4THZ0xEgN2cM5RbYcQCduEo=
X-Google-Smtp-Source: AGHT+IG0fsDAi5HThMrCP+CG9yMaUqVQtO3+kz/yV96yL2PkaoMwkyjKptWXm4aVQaUT/1ICMA5Jlg==
X-Received: by 2002:adf:e889:0:b0:371:9388:2cd8 with SMTP id
 ffacd0b85a97d-37194653838mr9057161f8f.35.1724138161871; 
 Tue, 20 Aug 2024 00:16:01 -0700 (PDT)
Received: from GaryLaptop (111-240-152-199.dynamic-ip.hinet.net.
 [111.240.152.199]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-201f03194b2sm72438165ad.86.2024.08.20.00.15.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 Aug 2024 00:16:01 -0700 (PDT)
Date: Tue, 20 Aug 2024 15:15:56 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 08/25] asn1_test: changes for grub compatibility
Message-ID: <20240820071556.hgeuy7f7jonem4vf@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-9-glin@suse.com>
 <20240814155214.nw7ztsz4avfipsrm@tomti.i.net-space.pl>
 <20240815064934.lt4dcltva7c6prou@GaryLaptop>
 <20240816105336.oij6v3quubtu3ic5@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240816105336.oij6v3quubtu3ic5@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMTYsIDIwMjQgYXQgMTI6NTM6MzZQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgQXVnIDE1LCAyMDI0IGF0IDAyOjQ5OjM0UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gT24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NTI6MTRQTSArMDIwMCwgRGFu
aWVsIEtpcGVyIHdyb3RlOgo+ID4gPiBPbiBGcmksIEp1biAyOCwgMjAyNCBhdCAwNDoxODo1MVBN
ICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4gPiBEbyBhIGZldyB0
aGluZ3MgdG8gbWFrZSBhc24xIHRlc3RzIGNvbXBpbGUgYXMgcGFydCBvZiBncnViOgo+ID4gPiA+
Cj4gPiA+ID4gLSBpbmNsdWRlIGFzbjFfdGVzdC5oIG9ubHkKPiA+ID4gPgo+ID4gPiA+IC0gcmVu
YW1lIHRoZSBtYWluIGZ1bmN0aW9ucyB0byB0aGUgdGVzdCBuYW1lcwo+ID4gPiA+Cj4gPiA+ID4g
LSByZW1vdmUgJ3ZlcmJvc2UnIGFuZCB0aGUgdW5uZWNlc3NhcnkgcHJpbnRmKCkKPiA+ID4gPgo+
ID4gPiA+IC0gcHJpbnQgdGhlIGVycm9yIG1lc3NhZ2VzIHdpdGggZ3J1Yl9wcmludGYoKQo+ID4g
PiA+Cj4gPiA+ID4gLSByZXR1cm4gZWl0aGVyIDAgb3IgMSB0byByZWZsZWN0IHRoZSByZXN1bHRz
IG9mIHRoZSB0ZXN0cwo+ID4gPiA+Cj4gPiA+ID4gLSByZXBsYWNlIHRoZSBzeXN0ZW0gZnVuY3Rp
b25zIHdpdGggZ3J1YiBmdW5jdGlvbnMsIGV4OiBtZW1jbXAoKSAtPgo+ID4gPiA+ICAgZ3J1Yl9t
ZW1jbXAoKQo+ID4gPgo+ID4gPiBXaGVuIEkgbG9vayBhdCB0aGlzIGNvbW1pdCBtZXNzYWdlIEkg
dGhpbmsgdGhpcyBwYXRjaCBjYW4gYmUgc3BsaXQKPiA+ID4gZnVydGhlci4gT0ssIHRoZSBsYXN0
IGJ1bGxldCBjYW4gc3RheSBhcyBpcy4KPiA+ID4KPiA+IEkgd2FzIHN0cnVnZ2xpbmcgb24gd2hl
dGhlciB0byBzcGxpdCB0aGlzIHBhdGNoIGJlY2F1c2UgdGhpcyBzZXJpZXMgaGFzCj4gPiBncm93
biBtdWNoIGJpZ2dlciB0aGFuIEkgdGhvdWdodC4gQmVzaWRlcywgdGhlIGNvdmVyaXR5IGlzc3Vl
cyBhcmUgYWxsCj4gCj4gSSBhbSBPSyB3aXRoIG51bWJlciBvZiBwYXRjaGVzIHVudGlsIGl0IGhh
cyBnb29kIGp1c3RpZmljYXRpb24uIEkgdGhpbmsgaXQKPiBpcyBtb3JlIGltcG9ydGFudCB0byBo
YXZlIHRoZSBwYXRjaGVzIHNwbGl0IGludG8gZGlzdGluY3QgbG9naWNhbCBwYXJ0cy4KPiAKT2ss
IEkndmUgYnJva2VuIGRvd24gdGhpcyBwYXRjaCBpbnRvIDYgc21hbGxlciBwYXRjaGVzIGluIG15
IHdvcmtpbmcgYnJhbmNoLiAKCj4gPiBhYm91dCBsaWJ0YXNuMS4gTWF5YmUgaXQncyB0aW1lIHRv
IGJyZWFrIHRoaXMgcGF0Y2ggc2VyaWVzIGludG8gdHdvOgo+ID4gbGlidGFzbjEgYW5kIHRwbTIs
IHNvIHRoYXQgd2UgY2FuIGZvY3VzIG9uIGxpYnRhc24xLCBhbmQgdGhlbiB0cG0yLgo+IAo+IEkg
ZG8gbm90IHRoaW5rIHNvLiBUaGUgVFBNIHVubG9jayBwYXRjaGVzIGRlcGVuZCBvbiB0aGUgbGli
dGFzbjEgcGF0Y2hlcwo+IGFuZCB0aGUgbGlidGFzbjEgcGF0Y2hlcyBhbG9uZSBkbyBtYWtlIG11
Y2ggc2Vuc2UuCj4gCkZpbmUuIEknbGwga2VlcCBhbGwgcGF0Y2hlcyBpbiBvbmUgcGF0Y2hzZXQu
CgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
