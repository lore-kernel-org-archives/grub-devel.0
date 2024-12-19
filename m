Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 36ECBE77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 04:48:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tO8SU-0001Qo-28; Wed, 18 Dec 2024 23:48:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tO8SS-0001Qb-AG
 for grub-devel@gnu.org; Wed, 18 Dec 2024 23:48:20 -0500
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tO8SQ-0001ix-Is
 for grub-devel@gnu.org; Wed, 18 Dec 2024 23:48:20 -0500
Received: by mail-wr1-x443.google.com with SMTP id
 ffacd0b85a97d-388cae9eb9fso178510f8f.3
 for <grub-devel@gnu.org>; Wed, 18 Dec 2024 20:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734583696; x=1735188496; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=PkBHUlgEoBmBT3Aes5PnqsSG6lH6IGlVyUCdvGYRet8=;
 b=c7KlPGHeYKaD3h0n/+eMzZZpey5cB69SMPrsv4CVvt1xVSVPrUDDlRPTgZBMAiGBN0
 vCsi7AkE/btmbyLlnSoN8vXFCEotkz1wa0DELPXzG6GfsOym6luaLH7KXJ0bSvOHOB97
 ZKlbjsVkSQ+bUHEuQtLZBWiaIHN1f2oPjf+BjU9MNC03cBuWMJQXAFvc7cV00d8keHW0
 yetkchkptLqyZwCo1YQ32bPC336V7iRjH/FJxJSgqWKirYOoNtKpVhesDWtEmXnZ/77G
 2ebm7TJSHTyva3LlQPWeUv/i1h7HTMwTjLA4Cje4QupMh3QuXAZk8opNtZNkWPaiapb4
 2xCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734583696; x=1735188496;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PkBHUlgEoBmBT3Aes5PnqsSG6lH6IGlVyUCdvGYRet8=;
 b=emETn9zCiwqsxBm2QO7j+6yR1EO1mU81z6saQoOv5eloH7rcl1o6VsmDI9at1HrZvc
 rbCalIrIVSrwHi95FQblZbKDln6FkQgvKIGpgZP9LZ38W5Hp9EhNFDwI96kEwVQCjPeS
 g3cj+huqJ7SDNsYql//fI8EtHBXShYqcBBenfKiFEFBF2dglZcCTwuesNpozxuLTOaMV
 q5CV7/tsCyEqbdMxz6XqG/4Kke0S6N9BH+TjdaG7VcNu8yo0RT5uwpLl2mCCO4b4CAr1
 yUKghpyO0POieRhxVo3kgQga93uUNiNfMNlV77Ehe2XtKwzseb1BifhvzuwqS338xdLQ
 +OCQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCUOjHxptmMtm+tWd61bZX0kTSVwqlEPxvmfeKiHyFY3iWll6pRfsL+0dS2GtmVQJ8LbNwQLpY9gtwSJ@gnu.org
X-Gm-Message-State: AOJu0Yzz7TRPFs3iMhRZkN9Ml18YNXQ4umjI7o4hOOFxQjW7oCczXbRc
 Iv9l8Sg1M3mD+Yu7XUXn7nOGI8BfBBRr4BgJJj+pY8fvHn/TELj07qO2DPO9gI8=
X-Gm-Gg: ASbGncvVNrifhR64KFsnOBYw4Hkm5qSkAK7E0M6YY+WNritnMPZPzVP2XMKYgMZdv+b
 6iUj7GfZPAhcsCLf/Ou5qn0k67E1f9sZiLDTiCQafwY4vRUpJi0a9AlJ6aK6YikEAbeNP5Es9VS
 4v99LATLQE2vYYoozCRtYenwu8Tn/NGxvp4fRQrXd+UIM84yNY7VsiwuDmj1DrKa65uh18zYaEr
 br3v7XK1Y0cSJKEZryMeoPcI2bw8H4fTYslqPsO68hDR/MokFjH79pgjWJnoO9aG4iAUG5r+oWz
 qgcM1j1o3shBY1ucEOhQGevGR3UY033q+KtmGUzZTtV0qEeD
X-Google-Smtp-Source: AGHT+IEkq3dCsTGzTEPa5xhQohIlF2o2eBzIg/MpMX8j9T6cDBvLEAE25oTkm/HkMLp4tNj5rTwfng==
X-Received: by 2002:a5d:47a9:0:b0:386:32ca:9e22 with SMTP id
 ffacd0b85a97d-38a19b37052mr1418406f8f.41.1734583695708; 
 Wed, 18 Dec 2024 20:48:15 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-219dc962cf4sm3714615ad.25.2024.12.18.20.48.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 18 Dec 2024 20:48:15 -0800 (PST)
Date: Thu, 19 Dec 2024 12:48:12 +0800
To: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas@t-8ch.de>
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
Message-ID: <jcqrtifxjk2adtngyykvyoffh6ab3twulqra4ugq7satddqob7@rngyhl7nuyhk>
Mail-Followup-To: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas@t-8ch.de>, 
 Karel Zak <kzak@redhat.com>, Zdenek Kabelac <zdenek.kabelac@gmail.com>, 
 Glass Su <glass.su@suse.com>, Heming Zhao <heming.zhao@suse.com>, 
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, grub-devel@gnu.org,
 util-linux@vger.kernel.org
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
 <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u__21682.4523567752$1734439545$gmane$org@cc5bu2ij2ia3>
 <dbc7728b-352b-4982-a171-d8f177388a19@gmail.com>
 <hdqz3hun3f5ftfwvimlopkmuujimtz5ilovkuajqesy6p4a7jd@7w6nkryhr2y7>
 <860960db-bb66-453c-a392-1495690bb2ff@t-8ch.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <860960db-bb66-453c-a392-1495690bb2ff@t-8ch.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::443;
 envelope-from=mchang@suse.com; helo=mail-wr1-x443.google.com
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
Cc: Michael Chang <mchang@suse.com>, Karel Zak <kzak@redhat.com>,
 Zdenek Kabelac <zdenek.kabelac@gmail.com>, Glass Su <glass.su@suse.com>,
 Heming Zhao <heming.zhao@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, grub-devel@gnu.org,
 util-linux@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBEZWMgMTgsIDIwMjQgYXQgMDY6MDU6NTRQTSArMDEwMCwgVGhvbWFzIFdlacOfc2No
dWggd3JvdGU6Cj4gT24gMjAyNC0xMi0xOCAxNTo0NDo0NSswMTAwLCBLYXJlbCBaYWsgd3JvdGU6
Cj4gPiBPbiBXZWQsIERlYyAxOCwgMjAyNCBhdCAxMToxMjo1OUFNIEdNVCwgWmRlbmVrIEthYmVs
YWMgd3JvdGU6Cj4gCj4gWy4uXQo+IAo+ID4gPiBBbmQgaW4gdGhlIHNhbWUgd2F5IGJsa2lkIHNo
b3VsZCBleHBvc2UgaW5zdGFsbGVkIGdydWIgbG9hZGVyIC0gY3VycmVudGx5Cj4gPiA+IHRoZSBw
YXJ0aXRpb24gd2l0aCBpbnN0YWxsZWQgZ3J1YiBsb29rcyAnZW1wdHknIHdpdGggYmxraWQuLi4u
Cj4gPiAKPiA+IFRoZSBpc3N1ZSBJIHNlZSBpcyB0aGF0IGJvb3QgbG9hZGVycyBjYW4gY29leGlz
dCB3aXRoIGZpbGVzeXN0ZW1zIG9uCj4gPiB0aGUgc2FtZSBkZXZpY2UuIFRoaXMgY2FuIGxlYWQg
dG8gdW5leHBlY3RlZCB3YXJuaW5ncyB3aGVuIGF0dGVtcHRpbmcKPiA+IHRvIHZpZXcgdGhlIGNv
bnRlbnRzIG9mIHRoZSBkZXZpY2UgdXNpbmcgbWtmcyB0b29scy4KPiAKPiBJc24ndCB0aGlzIHNw
ZWNpZmljYWxseSBhYm91dCB0aGUgZ3J1YiBzZWNvbmQgc3RhZ2Ugb24gR1BUIHN5c3RlbXMKPiBp
bnNpZGUgYSBkZWRpY2F0ZWQgcGFydGl0aW9uPwoKWWVzLCBHUFQgaGFzIG5vIHVuYWxsb2NhdGVk
IHNwYWNlIHNpbWlsYXIgdG8gdGhlIE1CUiBnYXAgaW4gdGhlIE1TRE9TCnBhcnRpdGlvbiB0YWJs
ZSB0aGF0IGNhbiBiZSByZXB1cnBvc2VkIGZvciBncnViIHNlY29uZCBzdGFnZSwgdGhlcmVmb3Jl
CmEgZGVkaWNhdGVkIHBhcnRpdGlvbiBoYXMgdG8gYmUgZGVmaW5lZCBhbmQgYWxsb2NhdGVkLiBB
IHNpbWlsYXIgc2NoZW1lCmlzIGFsc28gdXNlZCBpbiBQb3dlclBDLCB3aGVyZSBhIGRlZGljYXRl
ZCBmaXJtd2FyZSBQUmVQIGJvb3QgcGFydGl0aW9uCm11c3QgYmUgYWxsb2NhdGVkIGZvciB0aGUg
Ym9vdCBjb2RlLgoKU2VlIEFsc286CgpodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIv
bWFudWFsL2dydWIvZ3J1Yi5odG1sI0JJT1MtaW5zdGFsbGF0aW9uCgo+IFRoZXJlIHNob3VsZCBi
ZSBubyB2YWxpZCBjb2V4aXN0ZW5jZSB3aXRoIGEgZmlsZXN5c3RlbS4KPiAKPiBTbyBoYXZpbmcg
YSBwcm9iZSBpbiBibGtpZCBsb29rcyByZWFzb25hYmxlIHRvIG1lLgo+IAo+IE5vdCB0aGF0IGl0
IGhlbHBzIGluIHRoZSBzcGVjaWZpYyBjYXNlIG1lbnRpb25lZCBhYm92ZSwgd2hlcmUgZXZlcnli
b2R5Cj4gaXMgdXNpbmcgLS1mb3JjZSBhbnl3YXlzLgoKVGhhdCdzIHRoZSByZWFzb24gSSB0aGlu
ayBhZGRpbmcgc3VjaCBhIGNoZWNrIGluIGdydWItaW5zdGFsbCBkb2Vzbid0CmhlbHAgYXQgYWxs
LiBBZnRlciBhZGRpbmcgdGhlIGNoZWNrLCBJIGJlbGlldmUgdGhlIHRvb2xzIG1hbmFnaW5nIHRo
ZQpib290bG9hZGVyIGluc3RhbGxhdGlvbiB3aWxsIHN0YXJ0IHRvIHVzZSB3aXBlZnMgb3IgZW5m
b3JjZSAtLWZvcmNlIHRvCmdydWItaW5zdGFsbCB0byBtYWtlIHN1cmUgbm8gbGVmdG92ZXIgY2Fu
IGdldCBpbiB0aGUgd2F5LiBJbiB0aGF0IHNlbnNlLAppdCBzZWVtcyBsaWtlIHVubmVjZXNzYXJ5
IGJyZWFraW5nIGNoYW5nZSB0byB0aGUgdG9vbGluZ3MuCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4g
Cj4gVGhvbWFzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
