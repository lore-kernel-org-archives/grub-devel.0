Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B525ECA0EED
	for <grub-devel@archiver.kernel.org>; Fri, 22 Aug 2025 03:53:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upIpt-0004Z2-Jd; Thu, 21 Aug 2025 23:53:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1upHAk-00040V-Tr
 for grub-devel@gnu.org; Thu, 21 Aug 2025 22:06:31 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1upHAj-0001ym-0w
 for grub-devel@gnu.org; Thu, 21 Aug 2025 22:06:30 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3b9d41c1963so950553f8f.0
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 19:06:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755828386; x=1756433186; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=tdgTWh1PZKOqhMYIW/KukgT0jujWFWfYbBl3yRenX6Q=;
 b=aAPvc/CwkXJ2sCfuSqPJT9rxiRTe4ikqsDMVbfpXGsPg3bkzgr4qaxv4fuhSKp03DU
 /sZflAz5FFVAxFonzi/qqVVeipQZ0GJtYA63y6SqwbC9ceq+18euojW4aOjWOdZbQyo1
 oGe+vl2bfUbKbxS7po0+CF6GodTwIuHHhYC4XDP/Ktadva+weVl2lI+8ZG2k7CMPo2rp
 1FTuU66Af7mle+HZNHvSHqq6Ml2g9DTzR2DL2TyADyWW12HXTNFhFRKNpVmVAo7P/Zpg
 ViKPJTJw/cUM/bTR1/maWtsmg9Xpu2R69VaRt1koWSKIg35E8dL+X3ELJ56WChjxirzO
 /v+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755828386; x=1756433186;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tdgTWh1PZKOqhMYIW/KukgT0jujWFWfYbBl3yRenX6Q=;
 b=UlF1EMIO4u+73MyXV8wleXhduNA8KtxN2ja2wh+E4p2wlsUAy7u7gXQWgL/zGBfkzD
 +cgeERD0EpK38JhWms7JGLmyYy1LZ8rEV9z+1CsKLLFTbC7xwG7IqC2oFG7M6UDz5C3h
 22NtTJ8Hlam1KQ9i1ko6dciai0PugR2q+3EyK9fBVSLjc3BST7dJmt+FlV21ayxp6ogd
 8dtzkcgjjP9x6piGzBHZHSz0678FM0C+CyDV4SqcW9EQpO7qzy0l+nwPK325ojpQQAyu
 zOyJCSMrONPi5bTo+WVmZIHoS17G2f10pFZLo1knT6h/jq5zFyf7GzINhSWruZOAn6zP
 oYBg==
X-Gm-Message-State: AOJu0YyNO12DfuVaCck35pz6RG3J1c46S/5F3PyGvCGdjUYZTNAjMZqr
 gle+JYOBBdGVav2NYmQJAZdeC+o8NJX9GGH4RVRf16fakX3gNS4URKIlKGiISyv11XY=
X-Gm-Gg: ASbGnctTsxGH8LUsddYgcBitNgySxjiOo+KosKHoqughyVxeZwCVF1v4Y5vUbiCKkuV
 bvpS08NtCKa/cd/TnGHG89WaAoH1ka1JtWH4l+mAq7/OGQqtVgeZuFnlmXo5MqlYV8NrhDZ2yCn
 m6XRbr6XHTRt+6Pev5JMi1JR1FpHEvZRfRg7RIgXpjsVC+YQrVpY9iKAMmwYCuonRQeWxEHdxSi
 V5pVHLgz3KbNAlZs30Bh9MrdAJf8Af3paCmhpLqEsRt87d20PqovJLLdncPzWTQUOxFuQLRsemi
 gehDe+3UKflCNK++Cn7ATDwdVyAqU/8SiAo+q00iqWXJKgGEnktcZvKBMgID9gOVOoj0yyPX2wY
 4+rAZtGUmZu35uyaoT109l1b1TKIF+AMMWm9EMYVk8Phimb/nbkkwWYGaD+XbXxO+ggyeZEF3YX
 fi5qWWK6xzDpq7qMCjx3/PTpKKFQ==
X-Google-Smtp-Source: AGHT+IFWDyueTvFrBr2b+EmYBj4bsNZkr9pNw76y3zpiXJqn20rGdt5ml4mRoQDCjlddtgSfxBMqpA==
X-Received: by 2002:a05:6000:144c:b0:3c4:7de7:d18 with SMTP id
 ffacd0b85a97d-3c5dd1e17e1mr645020f8f.63.1755828386087; 
 Thu, 21 Aug 2025 19:06:26 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f5d7-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f5d7:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b476408e4casm5895902a12.31.2025.08.21.19.06.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Aug 2025 19:06:25 -0700 (PDT)
Date: Fri, 22 Aug 2025 10:06:23 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] Support environment block in btrfs reserved area
Message-ID: <kpsq3p5enzvxqlxde2lnjgf4kglnrio54lqbt5xk5hyrdq256q@jutjuz5tk57o>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, mlewando@redhat.com
References: <20250711042111.298421-1-mchang@suse.com>
 <20250821135956.bhnu43csiez7v7zf@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250821135956.bhnu43csiez7v7zf@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 21 Aug 2025 23:53:03 -0400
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, mlewando@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMjEsIDIwMjUgYXQgMDM6NTk6NTZQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVsIDExLCAyMDI1IGF0IDEyOjIxOjExUE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBPbiBCdHJmcywgR1JVQiBjYW5ub3QgdXBk
YXRlIHRoZSBlbnZpcm9ubWVudCBibG9jayAoZ3J1YmVudikgYmVjYXVzZQo+ID4gZmlsZSBiYXNl
ZCB3cml0ZXMgdmlhIGJsb2NrbGlzdHMgYXJlIGluY29tcGF0aWJsZSB3aXRoIEJ0cmZzIENPVyAo
Q29weQo+ID4gT24gV3JpdGUpIGRlc2lnbi4gQWx0aG91Z2ggR1JVQuKAmXMgZmlsZXN5c3RlbSBk
cml2ZXJzIGFyZSByZWFkIG9ubHksCj4gPiBlbnZpcm9ubWVudCB1cGRhdGVzIHJlbHkgb24gcmF3
IGJsb2NrIGFjY2VzcyB0byBmaXhlZCBsb2NhdGlvbnMsIHdoaWNoCj4gPiBpcyBub3Qgc2FmZSBv
biBCdHJmcyBkdWUgdG8gaXRzIGR5bmFtaWMgYmxvY2sgcmVsb2NhdGlvbi4KPiA+Cj4gPiBUbyBh
ZGRyZXNzIHRoaXMsIHdlIGludHJvZHVjZSBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVu
dmlyb25tZW50Cj4gPiBibG9jayBpbiBhIGZpeGVkIGJsb2NrIHdpdGhpbiBCdHJmcyByZXNlcnZl
ZCBib290bG9hZGVyIGFyZWEsIGFuIHVudXNlZAo+ID4gcmVnaW9uIGluIHRoZSBkZXZpY2UgaGVh
ZGVyIGludGVuZGVkIGZvciBib290bG9hZGVyIHVzZS4KPiA+Cj4gPiBUaGlzIHBhdGNoIGFkZHMg
ZnNfZW52YmxrIGhlbHBlcnMgdG8gZ3J1Yi1lZGl0ZW52IGZvciBhY2Nlc3NpbmcgdGhlCj4gPiBy
ZXNlcnZlZCBhcmVhIGRpcmVjdGx5LiBWYXJpYWJsZXMgdGhhdCByZXF1aXJlIHJ1bnRpbWUgd3Jp
dGUgYWNjZXNzCj4gPiBkdXJpbmcgYm9vdCwgc3VjaCBhcyBuZXh0X2VudHJ5LCB3aWxsIGJlIG1p
cnJvcmVkIGludG8gdGhpcyBleHRlcm5hbAo+ID4gYmxvY2suIE90aGVyIHZhcmlhYmxlcyB3aWxs
IHJlbWFpbiBzdG9yZWQgaW4gdGhlIGZpbGUgYmFzZWQgZ3J1YmVudiBzbwo+ID4gdGhleSBjYW4g
a2VlcCBwZXIgc25hcHNob3QuCj4gPgo+ID4gVGhlIGVtYmVkZGluZyBsb2dpYyBpcyBhbHNvIHVw
ZGF0ZWQgdG8gbWFyayB0aGUgcmVzZXJ2ZWQgYXJlYSBhcyB1c2VkIHRvCj4gPiBhdm9pZCBjb25m
bGljdHMgd2l0aCBlbWJlZGRlZCBjb3JlIGltYWdlcy4KPiA+Cj4gPiBUaGlzIGVuYWJsZXMgc3Vw
cG9ydCBmb3IgcnVudGltZSBlbnZpcm9ubWVudCB1cGRhdGVzIG9uIEJ0cmZzIHJvb3QKPiA+IHZv
bHVtZXMsIGFsbG93aW5nIHRvb2xzIGxpa2UgZ3J1Yi1yZWJvb3QgdG8gYm9vdCBhbiBlbnRyeSBv
bmNlLgo+IAo+IFRoZSBjb21taXQgbWVzc2FnZSBzdWdnZXN0cyB0aGUgcGF0Y2ggc2hvdWxkIGJl
IHNwbGl0IGF0IGxlYXN0IGludG8gdHdvCj4gb3IgbW9yZSBwYXRjaGVzLiBTbywgcGxlYXNlIGRv
IHRoYXQgYW5kIHJlYmFzZS4uLgoKVGhhbmtzIGZvciB0aGUgcmV2aWV3LiBJJ2xsIHNwbGl0IHRo
ZSBwYXRjaCBpbnRvIHNtYWxsZXIgY2h1bmtzIHRvCmZhY2lsaXRhdGUgcmV2aWV3IGluIG5leHQg
dmVyc2lvbi4gCgpSZWdhcmRzLApNaWNoYWVsCgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
