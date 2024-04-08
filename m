Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41158CD128A
	for <grub-devel@archiver.kernel.org>; Mon,  8 Apr 2024 02:31:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rtemK-0002V1-2Q; Sun, 07 Apr 2024 22:30:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rtemF-0002Uh-8y
 for grub-devel@gnu.org; Sun, 07 Apr 2024 22:30:34 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rtemC-0007j9-Ry
 for grub-devel@gnu.org; Sun, 07 Apr 2024 22:30:30 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2d717603aa5so47626321fa.0
 for <grub-devel@gnu.org>; Sun, 07 Apr 2024 19:30:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712543424; x=1713148224; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=MJ0ewtaTynRC/hiiQxhe0O8Iz6eg4Olzc1wImeidCDY=;
 b=QxXCaVkjw8bMx+Ak9HiCzRV36mFD5C23uFbfuC7IuvUdAvqFo6k9DDijOBatQFzVox
 SAHlIdMSYbPjAuwRaXSjRU6SYxkKjPlXFUZYTjC8uhL5T4JcAG+AgTcunuQHy0BcIABr
 i6y2VtkRPoTzyrSW12muXMQvGMnDVBaMTc9DIUBdGBh6UIE6f3mIKiF8TPxFlMyHZep7
 9qQqPBCtMsrQtJ8wgNheWw8f1eFbQSyTyJiuiIue/mOczzUUJx0sUTDFEqZ7SU+50nzb
 TEnKgOPtwUyyGxJjOyNRFGpo32x0sFwTV9dpkG61Fr7i3cHVvV9oqdfhbArh6DwuIlmN
 DtDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712543424; x=1713148224;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MJ0ewtaTynRC/hiiQxhe0O8Iz6eg4Olzc1wImeidCDY=;
 b=hkenIkmgsswp42KJGpoqKs50zcKffyAwBf9OG0KXWyjJTbMpJdTj2avh/JBgjcRB6l
 kZryinhoKnqiUqtX8qZUyxxGDir+WHvt3lRVrdUTVkZZFQx9nbucWsErsBPjNL/K6gJb
 9RKlq4FdBn+QWFg+kcWSzCw15MLk8X8RuC0RvCpG0azE6aVqhSHRfIFwR19FqCvGuoft
 ze6vs6c6THsSybocVzG6idhKY87QtGMGwD4GNf8dvoX54wt0WUWi9uSJYRxozlqfKn07
 VAhr/NXhVZdPBjbzMnGwXbjrhaSgDXU6mucGu4M5odhm3oz9n9699/ZDrbX1zOt55G+Z
 PMKg==
X-Gm-Message-State: AOJu0YwvlhmoqlaiRKPneHPyWhNdgx3erzVVHiTetOC3BLSqQrvPCLlh
 tj0By+VfWPopX855LJgq4b0Wu83mMQ+cUPeqJVhgwM+3EN1qsnUPlzlxBytmRsE=
X-Google-Smtp-Source: AGHT+IH632l2bOYC0ERHQgXetHSkf4SvAELYWV4BbOexO1bMV+rLfISBRrVas71M+lonZ4OWELYI5g==
X-Received: by 2002:a05:651c:1051:b0:2d4:6c1a:ee6f with SMTP id
 x17-20020a05651c105100b002d46c1aee6fmr5358056ljm.35.1712543423788; 
 Sun, 07 Apr 2024 19:30:23 -0700 (PDT)
Received: from GaryLaptop (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 o4-20020a056a001b4400b006e623639a80sm5532975pfv.19.2024.04.07.19.30.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 07 Apr 2024 19:30:23 -0700 (PDT)
Date: Mon, 8 Apr 2024 10:30:18 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v9 00/22] Automatic Disk Unlock with TPM2
Message-ID: <20240408023018.gpb3ab5gce7xh6in@GaryLaptop>
References: <20240205073955.1171-1-glin@suse.com>
 <ZcUyc/8Wvy/3axiE@tomti.i.net-space.pl>
 <20240307085905.4y4pazm2obwjugui@GaryLaptop>
 <20240404210347.3nkirokhvosuass3@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240404210347.3nkirokhvosuass3@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBcHIgMDQsIDIwMjQgYXQgMTE6MDM6NDdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgTWFyIDA3LCAyMDI0IGF0IDA0OjU5OjA1UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gT24gVGh1LCBGZWIgMDgsIDIwMjQgYXQgMDg6NTg6
NDNQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gPiBIZXksCj4gPiA+Cj4gPiAtLTg8
LS0KPiA+ID4KPiA+ID4gQW5kIEkgaGF2ZSBhdHRhY2hlZCB0aGUgQ292ZXJpdHkgcmVwb3J0LiBB
bGwgaXNzdWVzIHJlcG9ydGVkIHRoZXJlIGhhdmUKPiA+ID4gdG8gYmUgZml4ZWQuIElmIHlvdSBj
YW5ub3QgZml4IGFuIGlzc3VlIHlvdSBoYXZlIHRvIGV4cGxhaW4gd2h5IHlvdQo+ID4gPiBjYW5u
b3QgZG8gdGhhdCBhbmQgd2hhdCBpcyBwb3RlbnRpYWwgaW1wYWN0IG9uIHRoZSBjb2RlIHN0YWJp
bGl0eSwKPiA+ID4gc2VjdXJpdHksIGV0Yy4KPiA+ID4KPiA+IEkgaGF2ZSB3ZW50IHRocm91Z2gg
YWxsIHRoZSBjb3Zlcml0eSBpc3N1ZXMuIFRoZXJlIGFyZSA2IGlzc3VlcyBpbiB0aGUKPiA+IFRQ
TTIgc3RhY2sgYW5kIHRoZSB1dGlsaXR5Ogo+IAo+IFsuLi5dCj4gCj4gQW55IHByb2dyZXNzIG9u
IHRoaXM/IFlvdSBhcmUgYmxvY2tpbmcgYW5vdGhlciBwYXRjaCBzZXQgd2hpY2ggZGVwZW5kcwo+
IG9uIHNvbWUgY29kZSB3aGljaCB5b3UgaW50cm9kdWNlLiBJZiB0aGVyZSBpcyBubyBwcm9ncmVz
cyBoZXJlIEkgd2lsbAo+IGFzayBhbiBhdXRob3Igb2YgdGhlIG90aGVyIHBhdGNoIHNldCB0byBy
ZXN1bWUgdGhlIHdvcmsgYW5kIHF1ZXVlIHlvdXIKPiBwYXRjaCBzZXQgYXMgYSBzZWNvbmQgb25l
IHRvIG1lcmdlLgo+IApJIHdhcyB3YWl0aW5nIGZvciB1cHN0cmVhbSBmaXggZm9yIENJRCA0MzU3
NjIoKikuIEl0IGNhbiBiZSBmaXhlZCBieQp0d2Vha2luZyBhbiBpZiBzdGF0ZW1lbnQgc2xpZ2h0
bHkgYnV0IHVwc3RyZWFtIHByZWZlcnMgY29kZSByZWZhY3RvcmluZwp0byByZW1vdmUgdGhlIGxv
b3BzLiBBbnl3YXksIHRoZSBvbmx5IHBvdGVudGlhbGx5IHZ1bG5lcmFibGUgY2FsbCBwYXRoCmlz
IGRpc2FibGVkIGluIG15IHBhdGNoIHNldCwgc28gd2UgY2FuIGNob29zZSB0byBsZWF2ZSB0aGUg
aXNzdWUgZm9yIHRoZQpsYXRlciB1cGRhdGUgb3IganVzdCBhcHBseSBhIHF1aWNrIGZpeC4KCkNo
ZWVycywKCkdhcnkgTGluCgooKikgaHR0cHM6Ly9naXRsYWIuY29tL2dudXRscy9saWJ0YXNuMS8t
L2lzc3Vlcy80OQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
