Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 923BCC021AA
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 07:55:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlNsg-0001Fi-NJ; Fri, 21 Feb 2025 02:55:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlNse-000196-HQ
 for grub-devel@gnu.org; Fri, 21 Feb 2025 02:55:28 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlNsc-0004UM-E3
 for grub-devel@gnu.org; Fri, 21 Feb 2025 02:55:28 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-38dcac27bcbso1769809f8f.0
 for <grub-devel@gnu.org>; Thu, 20 Feb 2025 23:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1740124523; x=1740729323; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZPsyceNXKIDfKELlbakC3aKwoH9/aDze9afCC267mlE=;
 b=bb5BZH5gYs8JkT0jGw/tC/WqH3UOpR62yIyNtvoLal8o+aMXMBWuAUzTwFNtuH1RkU
 pKnKdcnIUZQ8rWZF/vE+gxcnzOPVzlORTy0hXFjXnzBl+aiMfUCKx58DV/RDg0nSUAIx
 vUWuHdf9LpIO93VZ8DrdRSwyqgmuZrPD3UiT5HSxCgmSN95uqDqN+8a6FuS/e8whB49m
 cwRmooHmqmMHdhyL1s42M8RhIvEks5acOlNOsTkpR8jbltWa4mtF8mEuIN0wcYqUGPbc
 jp1HgtGZAll8aweED1COriS/y1p3IB7k0hCcD4n3oGJsS3nqj/tJHI419za8axuG/seP
 FbdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740124523; x=1740729323;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ZPsyceNXKIDfKELlbakC3aKwoH9/aDze9afCC267mlE=;
 b=AY7UVMLkxK2mLOXocWR03ZPZlS6PuJNy8MbU3ZoZsvGpWZxqLrsFW0pZ/VlXYyoNJL
 ptPYQCckaPmLciKd5RRci5P2rtQvdJz+1VTENGcsfB+sURKgvoOGQrsSHmF9kMwF3xwA
 eUslyiSEUwzS5VTIe3OskLP44M+SOSxuP05wXIyRsYeDCneAK2R7mi3YM4e1tbkA1nM0
 WXe+Wj0bKh11dkPZhkmvbcVT9kTYuBSqBa/r2Ofl832OwHwT+TZKrZTXZGu9KSbnFz/D
 asfKX1LW5huSjjbljjBqwXuPwmlbS6LpYqlEvcpM6h/qxafv7JsGnI6g6UAz7wVpRnqX
 zCrg==
X-Gm-Message-State: AOJu0YwRrECX623sl0M/1GYbKhmR3Ahh2DreEIpOssrnsaFynWi8Puu0
 w5xTS7rDOWnTTLOEgCs8jJeCF1L3TQkzNy4w2CiIoaV+l7EboBzsfWv+Z6x60mrY5BrYSGAkzjM
 3
X-Gm-Gg: ASbGncuMpMsPF2zyNLGFnA3Xo07X0OpTv9WeuxXnFToEDZa5wKOQlV/xgvcLFfsBs+3
 AFqo+27Hbr9YVTX3DvFqREmh9a7n6txvsEguEUwNflMiP9qCpHQZ887rZwGN6gxBn7NQWcZKdR0
 SIp4ehboVq5WuoHN206cz7WhaqsYPnnjk+DXdKHqAiTx6ARxxCqiYpE1YI1QRxKxHaMD3URqPC7
 t/GmFV6K7uMma6KNpovlArAwVxqae9MSm8o0hSDLQq+g2KIfmXKrE7H+m3c6qOPFQDIZWPNG46Q
 meI6dc+GHlBuSYEoPZOPwN2HFdk0acKUQ/lh2reCSJfGBp+K4tSZRD6wnW0jUHWvmN5AjyJ2TAU
 yRhmzzQkw063jWSI4jQ==
X-Google-Smtp-Source: AGHT+IHRJXIpMC9JwfcxzXCicSCaq/U3BIcB78tibWNRKcSi27qo1DpZxGwruYjCAamxyzKpd6K2gg==
X-Received: by 2002:a05:6000:4712:b0:38f:32d5:3a92 with SMTP id
 ffacd0b85a97d-38f614b827bmr5207491f8f.12.1740124523054; 
 Thu, 20 Feb 2025 23:55:23 -0800 (PST)
Received: from localhost
 (2001-b011-300c-18bf-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:18bf:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-adb57c5e025sm11790907a12.11.2025.02.20.23.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Feb 2025 23:55:22 -0800 (PST)
Date: Fri, 21 Feb 2025 15:55:19 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Arch Linux latest git snapshot has too many issues to be a new
 release base
Message-ID: <72rffodssuonk4nktl2msx6tl5n6u6aiklh2byudbe4x7d65fg@g37h4ti4bwuz>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>, 
 Tobias Powalowski <tobias.powalowski@googlemail.com>
References: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42d.google.com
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
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBGZWIgMjAsIDIwMjUgYXQgMTI6Mjc6MTJQTSArMDEwMCwgVG9iaWFzIFBvd2Fsb3dz
a2kgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gSGkgRGFuaWVsLAo+IAo+IGFjY29yZGluZyB0byBt
eSB1bmFuc3dlcmVkIG1haWwgMiBkYXlzIGFnbywgd2UgdHJpZWQgdG8gYnVtcCBncnViIHRvIGxh
dGVzdAo+IGdpdCBzbmFwc2hvdC4KPiAKPiBJdCBmYWlsZWQgZm9yIG15IGNvLW1haW50YWluZXIg
aW4gMiBjYXNlczoKPiAKPiAtIGxvb3BiYWNrIGRldmljZSBzZWVtcyB0byBiZSBicm9rZW4KCklz
IHRoZSBsb29wYmFjayBmaWxlIHBsYWNlZCBvbiBhbiBleHQyLzMvNCBmaWxlIHN5c3RlbT8gSWYg
c28sIGl0IG1pZ2h0CmJlIGFmZmVjdGVkIGJ5ICc3ZTJmNzUwZjBhIGZzL2V4dDI6IEZpeCBvdXQt
b2YtYm91bmRzIHJlYWQgZm9yIGlubGluZQpleHRlbnRzJy4gUGxlYXNlIHRlc3QgaWYgdGhpcyBu
ZXcgcGF0Y2ggaGVscHMuCgpodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWIt
ZGV2ZWwvMjAyNS0wMi9tc2cwMDExNS5odG1sCgo+IAo+IC0gZW5jcnlwdGVkIGRldmljZXMgaXMg
bm90IHdvcmtpbmcgYW55bW9yZSBmb3IgaGltCgpJIGhhdmUgbm8gaWRlYSBhYm91dCB0aGlzLiBJ
cyB0aGVyZSBhbnkgZXJyb3IgbWVzc2FnZSB0aGF0IGNvdWxkIGhlbHAgdG8KdW5kZXJzdGFuZCBo
b3cgaXQgZmFpbGVkPwoKVGhhbmtzLApNaWNoYWVsCgo+IAo+IFdlIGRlY2lkZWQgdG8gcmVtb3Zl
IGl0IGZyb20gb3VyIFt0ZXN0aW5nXSByZXBvc2l0b3J5IGFnYWluLCBpbiBvcmRlciB0byBub3QK
PiBicmVhayB1c2VycyBzeXN0ZW1zLgo+IAo+IFNvIGFnYWluIEkgYW0gYXNraW5nIGhvdyBzaG91
bGQgd2UgZGVhbCB3aXRoIHRoZSBzZWN1cml0eSBmbGF3cyB0aGF0IHdlcmUKPiBtZW50aW9uZWQs
Cj4gCj4gaWYgbm8gbmV3IHJlbGVhc2UgaXMgdXBjb21pbmcsIHdoaWNoIGVuc3VyZXMgYXQgbGVh
c3QgdG8gZnVuY3Rpb24gYXMgdGhlCj4gbGFzdCBwb2ludCByZWxlYXNlLgo+IAo+IFRoYW5rcyBm
b3IgeW91ciBhbnN3ZXIuCj4gCj4gQmVzdCByZWdhcmRzCj4gCj4gVG9iaWFzCj4gCj4gLS0gCj4g
VG9iaWFzIFBvd2Fsb3dza2kKPiBBcmNoIExpbnV4IERldmVsb3BlciAodHBvd2EpCj4gaHR0cHM6
Ly93d3cuYXJjaGxpbnV4Lm9yZwo+IHRwb3dhQGFyY2hsaW51eC5vcmcKPiAKPiBBcmNoYm9vdCBE
ZXZlbG9wZXIKPiBodHRwczovL2FyY2hib290LmNvbQo+IAo+IFN0LiBNYXJ0aW4tQXBvdGhla2UK
PiBIZXJ6b2ctR2VvcmctU3RyLiAyNQo+IDg5NDE1IExhdWluZ2VuCj4gaHR0cHM6Ly93d3cuc3Qt
bWFydGluLWFwby5kZQo+IGluZm9Ac3QtbWFydGluLWFwby5kZQo+IAo+IAo+IF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
