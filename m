Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F1AD1CFD315
	for <grub-devel@archiver.kernel.org>; Tue, 25 Nov 2025 07:33:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNnYC-0006xH-N8; Tue, 25 Nov 2025 02:33:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vNnY9-0006wW-2H
 for grub-devel@gnu.org; Tue, 25 Nov 2025 02:33:21 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vNnY6-0004s6-5V
 for grub-devel@gnu.org; Tue, 25 Nov 2025 02:33:19 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4775895d69cso21250235e9.0
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 23:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1764055995; x=1764660795; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Mg0GFrHI8VoW4q07lKId+twzG3fn1KmKGcv42BUU0bQ=;
 b=L7jBCgNT2EyG3JLysJqsLD2w6Rg/9W2bvjVn9hCI1eOgkbC/JgoTIlucsNrv12LX2b
 oZTWTwRB83Vkr/17F9xsATmHYz2cWUk9uQUlJ16Y1MEzK1xtmA1rtndsEG1rbC2TeCFJ
 0UAVIg2XYOot3H4TxnQVestCg0Py1y4oLRATAxgHDklhBcuAl0XQFrDeyEk5nV5RHZG/
 T9F9O6nDyjt0nTRpTkEg295exXlT9Hrn0aTL4pJ26EMXzfSJwdKUORPS0wrYcrVsTOko
 vARmKiibBxtoJZYNie9frHqNE7CoWz3EWPT4aOkvuHGXU2y2a1lUaB4RO6U6G4JMmgfw
 SbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1764055995; x=1764660795;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Mg0GFrHI8VoW4q07lKId+twzG3fn1KmKGcv42BUU0bQ=;
 b=O1Pe+Bpq29qtapQsVdYC582FBaR0MnPwZZCeLFnqV4eGVmhdJk3xNLSLi5HK+by1LP
 zEDtAQIjIQsK6Y0LIZ3a0pNxprLM78Wkb9TOyaS5eqzClxi4hvazjw/5kyorjajiYCCq
 dYcf84Cj61TCa/oC5m26NI3k9T3pmIiKRHUCPKxshGPFNXMhVQosl+eWtLxla9IWuLKy
 OTwpBbMwYJr718MySHSX3BtIia6YmO9u5alAVu3KLiwZ4osv2gX9B1TUHo5cKMG1u1kN
 8JugKvYB/HCqyeq2wm8ErVHENjfgN6X93lr33Hi6BDVR7zMTtEZf0MkU0X4gRdpgbWw+
 sq1A==
X-Gm-Message-State: AOJu0YziieAElKOurjrqo0XGd+5Nh653E72/02iemiWMhxBCvXju2H4q
 Cg/mSoQAJq9RuldQJW87cVwae+eQK/XgSy0j/JotFDFqLF/weQEfTt/JnypvYGan6kugf4fphj9
 fklmk
X-Gm-Gg: ASbGncsVezFwxsvyyyWEdAG2u6ZjB2xsDdUaJTEhJgzvqu8iUFGdwJRxdLH3Ehj/I3R
 zdgYVZk/k+afYwa8dhJ9tm6/2TdH2jebYPiQ7/EcYcRsU9h1PP/xFz5kQUHkbjZmLyrV7jDRsrn
 w4tnIPEhzZVd1cqqp5yh1S5J5Cbr5GlpXUxS4fFAK4ac0448wGhyh6IcQqN+46i7jG5Pp2WoLKv
 r9mDtlYmHZcpSHx+rkNopvIY0vmiayM67Mgs0ziuWT+qNnKgDO4qjTfIQfu/q4gpfPgZuqfu5XV
 ZyAN0dISDIbqGXGl38ihcmRc+hL2hZdQBI0CAYG2W1+5xeE04gQjYXMbcjq/XlqVm30z5LbukF3
 I7PFRZ5+K99mTLDq3W/xUQvq4V/mklEbYIB2T330WO3jsLnnfV7KNnPQ2STLrnOZqvP3Cu5Cw9C
 3FJU0sKq9QaTiJdy0Cx5eqfjTBBqzSUy59NLDjz1SRsg==
X-Google-Smtp-Source: AGHT+IEFu4x1eXjjLV6BrffOOOBQAHlgnvyP8yeDtr5Dk61F0fQ8mpD+J1xKzis7paQDKzwJbYDVXg==
X-Received: by 2002:a05:600c:8b37:b0:45d:d97c:236c with SMTP id
 5b1f17b1804b1-47904b1ad25mr12259885e9.21.1764055994589; 
 Mon, 24 Nov 2025 23:33:14 -0800 (PST)
Received: from GaryLaptop (111-240-132-191.dynamic-ip.hinet.net.
 [111.240.132.191]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29b5b274752sm156813725ad.75.2025.11.24.23.33.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 23:33:13 -0800 (PST)
Date: Tue, 25 Nov 2025 15:33:09 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/1] Check linker for --image-base support
Message-ID: <rxrrjppd23cn4f24xgnjqcuf6kd3roaagr4e2thvdfgy6yizpx@w2hwetqtc6v4>
References: <cover.1763512485.git.nvinson234@gmail.com>
 <cfd9b0f95bfcc91fb4e27059b2768468948068a1.1763512485.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cfd9b0f95bfcc91fb4e27059b2768468948068a1.1763512485.git.nvinson234@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=glin@suse.com; helo=mail-wm1-x330.google.com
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
Cc: Gary Lin <glin@suse.com>, Nicholas Vinson <nvinson234@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBOb3YgMTgsIDIwMjUgYXQgMDc6Mzg6MDdQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IEluIHNldmVyYWwgc2NlbmFyaW9zLCBjb25maWd1cmUgdGVzdHMgYXNzdW1lIGl0
J3Mgc2FmZSB0byB1c2UKPiAnLVdsLC1UdGV4dCw8YWRkcmVzcz4nLCBidXQgc3RhcnRpbmcgd2l0
aCBsZC5sbGQtMjEsIGJsaW5kbHkgdXNpbmcgdGhhdAo+IGZsYWcgbWF5IHJlc3VsdCBpbiBjb25m
aWd1cmUtdGVzdCBmYWlsdXJlcyBkdWUgdG8gbGQubGxkIGZhaWxpbmcgdG8KPiBsaW5rLiBUaGUg
ZmFpbHVyZSBpcyBiZWNhdXNlIGxkLmxsZC0yMSBubyBsb25nZXIgYWxsb3dzIHRoZSBzcGVjaWZp
ZWQKPiBhZGRyZXNzIGlzIGxlc3MgdGhhbiB0aGUgYmFzZSBhZGRyZXNzLgo+IAo+IEhvd2V2ZXIs
IGxkLmxsZC0yMSsgYW5kIGxkLmJmZC0yLjQ0KyBib3RoIHByb3ZpZGUgc3VwcG9ydCBmb3IgdGhl
Cj4gLS1pbWFnZS1iYXNlIGZsYWcgbWFraW5nIGl0IHByZWZlcmFibGUgb3ZlciB0aGUgb2xkZXIg
YC1UdGV4dGAgZmxhZy4KPiAKPiBGaXhlczogNjc2NjIKPiBTaWduZWQtb2ZmLWJ5OiBOaWNob2xh
cyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29tPgoKVG8gc2F2ZSB0aW1lIGZvciBwZW9wbGUg
d2hvIGdvdCB0aGUgZm9sbG93aW5nIGVycm9yIGFzIEkgZGlkIGFmdGVyCmFwcGx5aW5nIHRoaXMg
cGF0Y2gsIGl0IG1lYW5zIHRoYXQgJ2F1dG9jb25mLWFyY2hpdmUnIGlzIG1pc3NpbmcgaW4gdGhl
CnN5c3RlbS4KCmNvbmZpZ3VyZS5hYzoxODAwOiBlcnJvcjogcG9zc2libHkgdW5kZWZpbmVkIG1h
Y3JvOiBBQ19MQU5HX1NPVVJDRQogICAgICBJZiB0aGlzIHRva2VuIGFuZCBvdGhlcnMgYXJlIGxl
Z2l0aW1hdGUsIHBsZWFzZSB1c2UgbTRfcGF0dGVybl9hbGxvdy4KICAgICAgU2VlIHRoZSBBdXRv
Y29uZiBkb2N1bWVudGF0aW9uLgphdXRvcmVjb25mOiAvdXNyL2Jpbi9hdXRvY29uZiBmYWlsZWQg
d2l0aCBleGl0IHN0YXR1czogMQoKVGhlIGVycm9yIGlzIGNvbXBsZXRlbHkgbWlzbGVhZGluZy4g
VGhlIHJlYWwgbWlzc2luZyBtYWNybyBpcwoiQVhfQ0hFQ0tfTElOS19GTEFHIiBhbmQgJ2F1dG9j
b25mJyBjb3VsZCBub3QgZGV0ZWN0IHRoZSBlcnJvcgpjb3JyZWN0bHkuLi4KCkdhcnkgTGluCgo+
IC0tLQo+ICBhY2luY2x1ZGUubTQgfCAgNSArKysrKwo+ICBjb25maWd1cmUuYWMgfCAxNCArKysr
KysrKysrKystLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2FjaW5jbHVkZS5tNCBiL2FjaW5jbHVkZS5tNAo+IGlu
ZGV4IGZhNzg0MGYwOS4uNzBjMTkxMmY4IDEwMDY0NAo+IC0tLSBhL2FjaW5jbHVkZS5tNAo+ICsr
KyBiL2FjaW5jbHVkZS5tNAo+IEBAIC03OSw2ICs3OSwxMSBAQCBBQ19ERUZVTihbZ3J1Yl9QUk9H
X09CSkNPUFlfQUJTT0xVVEVdLAo+ICBbQUNfTVNHX0NIRUNLSU5HKFt3aGV0aGVyICR7VEFSR0VU
X09CSkNPUFl9IHdvcmtzIGZvciBhYnNvbHV0ZSBhZGRyZXNzZXNdKQo+ICBBQ19DQUNIRV9WQUwo
Z3J1Yl9jdl9wcm9nX29iamNvcHlfYWJzb2x1dGUsCj4gIFtjYXQgPiBjb25mdGVzdC5jIDw8XEVP
Rgo+ICthc20gKAo+ICsgICAgIi5nbG9ibCBzdGFydCwgX3N0YXJ0LCBfX3N0YXJ0XG4iCj4gKyAg
ICAiLmlmZGVmIGNtYWluOyAuc2V0IHN0YXJ0ID0gX3N0YXJ0ID0gX19zdGFydCA9IGNtYWluXG4u
ZW5kaWZcbiIKPiArICAgICIuaWZkZWYgX2NtYWluOyAuc2V0IHN0YXJ0ID0gX3N0YXJ0ID0gX19z
dGFydCA9IF9jbWFpblxuLmVuZGlmXG4iCj4gKyk7Cj4gIHZvaWQgY21haW4gKHZvaWQpOwo+ICB2
b2lkCj4gIGNtYWluICh2b2lkKQo+IGRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1
cmUuYWMKPiBpbmRleCAxNzkzN2JhZjQuLmEyODJiZjdiZiAxMDA2NDQKPiAtLS0gYS9jb25maWd1
cmUuYWMKPiArKysgYi9jb25maWd1cmUuYWMKPiBAQCAtMTQ2MSw3ICsxNDYxLDYgQEAgZWxpZiB0
ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUgfHwgdGVzdCB4
JGdydWJfY3ZfdGFyZ2V0X2MKPiAgICBUQVJHRVRfSU1HX0xEU0NSSVBUPSckKHRvcF9zcmNkaXIp
JyIvY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MiCj4gICAgVEFSR0VUX0lNR19MREZMQUdTPSIt
V2wsLVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9Igo+ICAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0i
LVdsLC1UJHtzcmNkaXJ9L2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjIgo+IC0gIFRBUkdFVF9J
TUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4dCIKPiAgICBUQVJHRVRfSU1HX0NGTEFHUz0KPiAgZWxz
ZQo+ICAgIFRBUkdFVF9BUFBMRV9MSU5LRVI9MAo+IEBAIC0xNDY5LDcgKzE0NjgsNiBAQCBlbHNl
Cj4gICAgVEFSR0VUX0lNR19MRFNDUklQVD0KPiAgICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1XbCwt
TicKPiAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Jy1XbCwtTicKPiAtICBUQVJHRVRfSU1HX0JB
U0VfTERPUFQ9Ii1XbCwtVHRleHQiCj4gICAgVEFSR0VUX0lNR19DRkxBR1M9Cj4gIGZpCj4gIAo+
IEBAIC0xNzk1LDYgKzE3OTMsMTggQEAgTElCUz0iIgo+ICBncnViX0FTTV9VU0NPUkUKPiAgZ3J1
Yl9QUk9HX1RBUkdFVF9DQwo+ICBpZiB0ZXN0ICJ4JFRBUkdFVF9BUFBMRV9MSU5LRVIiICE9IHgx
IDsgdGhlbgo+ICtBWF9DSEVDS19MSU5LX0ZMQUcoWy1XbCwtLWltYWdlLWJhc2UsMHg0MDAwMDBd
LAo+ICsgICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0taW1hZ2UtYmFzZSJdLAo+ICsg
ICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4dCJdLAo+ICsgICAgW10sCj4gKyAg
ICBbQUNfTEFOR19TT1VSQ0UoWwo+ICthc20gKCIuZ2xvYmwgc3RhcnQ7IHN0YXJ0OiIpOwo+ICth
c20gKCIuZ2xvYmwgX3N0YXJ0OyBfc3RhcnQ6Iik7Cj4gK2FzbSAoIi5nbG9ibCBfX3N0YXJ0OyBf
X3N0YXJ0OiIpOwo+ICt2b2lkIF9fbWFpbiAodm9pZCk7Cj4gK3ZvaWQgX19tYWluICh2b2lkKSB7
fQo+ICtpbnQgbWFpbiAodm9pZCk7Cj4gKyAgICBdKV0pCj4gIGdydWJfUFJPR19PQkpDT1BZX0FC
U09MVVRFCj4gIGZpCj4gIGdydWJfUFJPR19MRF9CVUlMRF9JRF9OT05FCj4gLS0gCj4gMi41MS4y
Cj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
