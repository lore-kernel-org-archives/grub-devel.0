Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92651CD11BF
	for <grub-devel@archiver.kernel.org>; Tue, 19 Mar 2024 14:47:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmakH-0003E2-Qc; Tue, 19 Mar 2024 10:47:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rmakG-0003Dr-Ji
 for grub-devel@gnu.org; Tue, 19 Mar 2024 10:47:16 -0400
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rmakE-00030q-0d
 for grub-devel@gnu.org; Tue, 19 Mar 2024 10:47:16 -0400
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-6e6afb754fcso5340143b3a.3
 for <grub-devel@gnu.org>; Tue, 19 Mar 2024 07:47:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710859631; x=1711464431; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8jsKJd82DUZkFP7wnygY+3TeSxyW9m/47rfwZdNiYZs=;
 b=NA/dwoe0+RK1Whm+sKAT6x5V1nVU/diz3Kk1C4biwURHiZoDj/Nb9e9fbqRTBgr09s
 IypEfqWozdzvgTf0U4JHBpjeD044EE5OG0NdDopjLR43/yWLzeAZGrZjtaF383Bm6LgX
 XaqTqkSQqqALmRYU621TtC4w6CiPJ1tWuguQs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710859631; x=1711464431;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8jsKJd82DUZkFP7wnygY+3TeSxyW9m/47rfwZdNiYZs=;
 b=KmiY+L2CZ2oXqkoHOgeCRk06JixV1fE1fR1+IWDQSHiowuPQbQ8eeJA2xh/0l7quww
 g7MCialqUuU33wyiq5FBrgQmzNjhzz0jjlJuDYV2Zq2kwL8PnMZe98LvOgUGotnGRBbE
 6c4Y6ohBaS6OV5s4o9Sp50G9Olt4bsCjsNBzl89QXI0k2tHR1rpkSzoGsR6Rulqs5ZcL
 XHcbq+8TOugnVHcUTaMlcXi+xOFwcpZk48jAP5ZxwsqNFzXhQAKPYcCmJ+GInTY2I37M
 tSgi2yhsI72BiDRyQlQbwjziGuyjrLl4imeUm/QhfawjKrObkCxQBL6iY9RgKWKtGr3U
 +0Jw==
X-Gm-Message-State: AOJu0Yz97zZX7HTIZHi6YTb3TH4PgvLZjxuQzFsd0vuBJRg4spXEF8TA
 UI8ZgILpUnplhtTl5oRWGm5Tny3x9YudeYrOmGAbpU2Xy3Gs5NKErMuNmv9Juj/R/EQE801aZER
 cU8ZlDiGxzK3GydEoufv8jtrC3FHV/qvCV0D6
X-Google-Smtp-Source: AGHT+IHNRSHxTMVVlcshVQrkMNGe2s0Ed89GE9qM8/pjRO509T6EfpFtjLGxNzQ6EACmIblQYCZZNd6/gdQERW0uhQg=
X-Received: by 2002:a05:6a00:27aa:b0:6e7:f4:3661 with SMTP id
 bd42-20020a056a0027aa00b006e700f43661mr13672189pfb.13.1710859631537; Tue, 19
 Mar 2024 07:47:11 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com> <ZfmQf03uKe5DW0L-@macbook>
In-Reply-To: <ZfmQf03uKe5DW0L-@macbook>
Date: Tue, 19 Mar 2024 14:46:59 +0000
Message-ID: <CAG7k0EopCdrQGLVYXDejorMTe9rhjJNXxaqj21N326fhBtgVFw@mail.gmail.com>
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.422,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, grub-devel@gnu.org,
 xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXIgMTksIDIwMjQgYXQgMToxOOKAr1BNIFJvZ2VyIFBhdSBNb25uw6kgPHJvZ2Vy
LnBhdUBjaXRyaXguY29tPiB3cm90ZToKPgo+IE9uIFdlZCwgTWFyIDEzLCAyMDI0IGF0IDAzOjA3
OjQyUE0gKzAwMDAsIFJvc3MgTGFnZXJ3YWxsIHdyb3RlOgo+ID4gQ3VycmVudGx5LCBtdWx0aWJv
b3QyLWNvbXBhdGlibGUgYm9vdGxvYWRlcnMgY2FuIGxvYWQgRUxGIGJpbmFyaWVzIGFuZAo+ID4g
YS5vdXQgYmluYXJpZXMuIFRoZSBwcmVzZW5jZSBvZiB0aGUgYWRkcmVzcyBoZWFkZXIgdGFnIGRl
dGVybWluZXMKPiA+IGhvdyB0aGUgYm9vdGxvYWRlciB0cmllcyB0byBpbnRlcnByZXQgdGhlIGJp
bmFyeSAoYS5vdXQgaWYgdGhlIGFkZHJlc3MKPiA+IHRhZyBpcyBwcmVzZW50IGVsc2UgRUxGKS4K
PiA+Cj4gPiBBZGQgYSBuZXcgbG9hZCB0eXBlIGhlYWRlciB0YWcgdGhhdCBleHBsaWNpdGx5IHN0
YXRlcyB0aGUgdHlwZSBvZiB0aGUKPiA+IGJpbmFyeS4gQm9vdGxvYWRlcnMgc2hvdWxkIHVzZSB0
aGUgYmluYXJ5IHR5cGUgc3BlY2lmaWVkIGluIHRoZSBsb2FkCj4gPiB0eXBlIHRhZy4gSWYgdGhl
IGxvYWQgdHlwZSB0YWcgaXMgbm90IHByZXNlbnQsIHRoZSBib290bG9hZGVyIHNob3VsZAo+ID4g
ZmFsbCBiYWNrIHRvIHRoZSBwcmV2aW91cyBoZXVyaXN0aWNzLgo+ID4KPiA+IEluIGFkZGl0aW9u
IHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9hZCB0eXBlcywgc3BlY2lmeSBhIG5l
dwo+ID4gb3B0aW9uYWwgUEUgYmluYXJ5IGxvYWQgdHlwZS4gVGhpcyBuZXcgdHlwZSBpcyBhIHVz
ZWZ1bCBhZGRpdGlvbiBzaW5jZQo+ID4gUEUgYmluYXJpZXMgY2FuIGJlIHNpZ25lZCBhbmQgdmVy
aWZpZWQgKGkuZS4gdXNlZCB3aXRoIFNlY3VyZSBCb290KS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5
OiBSb3NzIExhZ2Vyd2FsbCA8cm9zcy5sYWdlcndhbGxAY2l0cml4LmNvbT4KPiA+IC0tLQo+ID4g
IGRvYy9tdWx0aWJvb3QudGV4aSB8IDM5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KystLS0tLQo+ID4gIGRvYy9tdWx0aWJvb3QyLmggICB8IDEzICsrKysrKysrKysrKysKPiA+ICAy
IGZpbGVzIGNoYW5nZWQsIDQ3IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCj4gPgo+ID4g
ZGlmZiAtLWdpdCBhL2RvYy9tdWx0aWJvb3QudGV4aSBiL2RvYy9tdWx0aWJvb3QudGV4aQo+ID4g
aW5kZXggZGY4YTBkMDU2ZTc2Li5kMTI3MTljNzQ0ZWIgMTAwNjQ0Cj4gPiAtLS0gYS9kb2MvbXVs
dGlib290LnRleGkKPiA+ICsrKyBiL2RvYy9tdWx0aWJvb3QudGV4aQo+ID4gQEAgLTUxMSwxMSAr
NTExLDEyIEBAIGFzc3VtZXMgdGhhdCBubyBic3Mgc2VnbWVudCBpcyBwcmVzZW50Lgo+ID4KPiA+
ICBOb3RlOiBUaGlzIGluZm9ybWF0aW9uIGRvZXMgbm90IG5lZWQgdG8gYmUgcHJvdmlkZWQgaWYg
dGhlIGtlcm5lbCBpbWFnZQo+ID4gIGlzIGluIEBzY3tlbGZ9IGZvcm1hdCwgYnV0IGl0IG11c3Qg
YmUgcHJvdmlkZWQgaWYgdGhlIGltYWdlIGlzIGluIGEub3V0Cj4gPiAtZm9ybWF0IG9yIGluIHNv
bWUgb3RoZXIgZm9ybWF0LiBXaGVuIHRoZSBhZGRyZXNzIHRhZyBpcyBwcmVzZW50IGl0IG11c3QK
PiA+IC1iZSB1c2VkIGluIG9yZGVyIHRvIGxvYWQgdGhlIGltYWdlLCByZWdhcmRsZXNzIG9mIHdo
ZXRoZXIgYW4gQHNje2VsZn0KPiA+IC1oZWFkZXIgaXMgYWxzbyBwcmVzZW50LiBDb21wbGlhbnQg
Ym9vdCBsb2FkZXJzIG11c3QgYmUgYWJsZSB0byBsb2FkCj4gPiAtaW1hZ2VzIHRoYXQgYXJlIGVp
dGhlciBpbiBAc2N7ZWxmfSBmb3JtYXQgb3IgY29udGFpbiB0aGUgYWRkcmVzcyB0YWcKPiA+IC1l
bWJlZGRlZCBpbiB0aGUgTXVsdGlib290MiBoZWFkZXIuCj4gPiArZm9ybWF0IG9yIGluIHNvbWUg
b3RoZXIgZm9ybWF0LiBJZiB0aGUgbG9hZCB0eXBlIHRhZyBpcyBub3Qgc3BlY2lmaWVkCj4gPiAr
YW5kIHRoZSBhZGRyZXNzIHRhZyBpcyBwcmVzZW50IGl0IG11c3QgYmUgdXNlZCBpbiBvcmRlciB0
byBsb2FkIHRoZQo+ID4gK2ltYWdlLCByZWdhcmRsZXNzIG9mIHdoZXRoZXIgYW4gQHNje2VsZn0g
aGVhZGVyIGlzIGFsc28gcHJlc2VudC4KPiA+ICtDb21wbGlhbnQgYm9vdCBsb2FkZXJzIG11c3Qg
YmUgYWJsZSB0byBsb2FkIGltYWdlcyB0aGF0IGFyZSBlaXRoZXIgaW4KPiA+ICtAc2N7ZWxmfSBm
b3JtYXQgb3IgY29udGFpbiB0aGUgYWRkcmVzcyB0YWcgZW1iZWRkZWQgaW4gdGhlIE11bHRpYm9v
dDIKPiA+ICtoZWFkZXIuCj4gPgo+ID4gIEBzdWJzZWN0aW9uIFRoZSBlbnRyeSBhZGRyZXNzIHRh
ZyBvZiBNdWx0aWJvb3QyIGhlYWRlcgo+ID4KPiA+IEBAIC03MzIsNiArNzMzLDM0IEBAIGFuZCBA
c2FtcHsyfSBtZWFucyBsb2FkIGltYWdlIGF0IGhpZ2hlc3QgcG9zc2libGUgYWRkcmVzcyBidXQg
bm90Cj4gPiAgaGlnaGVyIHRoYW4gbWF4X2FkZHIuCj4gPiAgQGVuZCB0YWJsZQo+ID4KPiA+ICtA
bm9kZSBMb2FkIHR5cGUgdGFnCj4gPiArQHN1YnNlY3Rpb24gTG9hZCB0eXBlIHRhZwo+ID4gKwo+
ID4gK0BleGFtcGxlCj4gPiArQGdyb3VwCj4gPiArICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0t
LSsKPiA+ICt1MTYgICAgIHwgdHlwZSA9IDExICAgICAgICAgfAo+ID4gK3UxNiAgICAgfCBmbGFn
cyAgICAgICAgICAgICB8Cj4gPiArdTMyICAgICB8IHNpemUgPSAxMiAgICAgICAgIHwKPiA+ICt1
MzIgICAgIHwgbG9hZF90eXBlICAgICAgICAgfAo+ID4gKyAgICAgICAgKy0tLS0tLS0tLS0tLS0t
LS0tLS0rCj4gPiArQGVuZCBncm91cAo+ID4gK0BlbmQgZXhhbXBsZQo+ID4gKwo+ID4gK1RoaXMg
dGFnIGluZGljYXRlcyB0aGUgdHlwZSBvZiB0aGUgcGF5bG9hZCBhbmQgaG93IHRoZSBib290IGxv
YWRlcgo+ID4gK3Nob3VsZCBsb2FkIGl0Lgo+ID4gKwo+ID4gK1RoZSBtZWFuaW5nIG9mIGVhY2gg
ZmllbGQgaXMgYXMgZm9sbG93czoKPiA+ICsKPiA+ICtAdGFibGUgQGNvZGUKPiA+ICtAaXRlbSBs
b2FkX3R5cGUKPiA+ICtSZWNvZ25pemVkIGxvYWQgdHlwZXMgYXJlIEBzYW1wezB9IGZvciBhZGRy
ZXNzIChpLmUuIGxvYWQgYS5vdXQgdXNpbmcKPiA+ICt0aGUgYWRkcmVzcyB0YWcpLCBAc2FtcHsx
fSBmb3IgRUxGLCBhbmQgQHNhbXB7Mn0gZm9yIFBFLiBDb21wbGlhbnQKPiA+ICtib290bG9hZGVy
cyBzaG91bGQgaW1wbGVtZW50IHN1cHBvcnQgZm9yIGEub3V0IGFuZCBFTEYgYXMgYSBtaW5pbXVt
LiAgSWYKPiA+ICt0aGlzIHRhZyBpcyBub3Qgc3BlY2lmaWVkLCB0aGUgYm9vdCBsb2FkZXIgc2hv
dWxkIGF0dGVtcHQgdG8gbG9hZCB0aGUKPiA+ICtwYXlsb2FkIHVzaW5nIHRoZSBpbmZvcm1hdGlv
biBzcGVjaWZpZWQgaW4gdGhlIGFkZHJlc3MgdGFnIGlmIHByZXNlbnQsCj4gPiArZWxzZSBpdCBz
aG91bGQgbG9hZCB0aGUgcGF5bG9hZCBhcyBhbiBFTEYgYmluYXJ5LiAgQGVuZCB0YWJsZQo+Cj4g
SSB3b25kZXIgaWYgaXQgd291bGQgYmUgc2ltcGxlciB0byB1c2UgdGhlIGZvbGxvd2luZyBvcmRl
ciBpbnN0ZWFkOgo+Cj4gMS4gQWRkcmVzcyB0YWcKPiAyLiBMb2FkIHR5cGUgdGFnCj4gMy4gRUxG
IGhlYWRlcgo+Cj4gSXQncyBwb2ludGxlc3MgdG8gYWRkIGEgTG9hZGVyIHR5cGUgdGFnIHdpdGgg
bG9hZF90eXBlID09IDAsIGFzIHRoYXQncwo+IGFscmVhZHkgbWFuZGF0ZWQgYnkgdGhlIEFkZHJl
c3MgdGFnLiAgSU9XOiBzaWduYWxpbmcgdGhlIHVzZSBvZiB0aGUKPiBBZGRyZXNzIHRhZyBoZXJl
IGlzIGtpbmQgb2YgcG9pbnRsZXNzLCBpZiB0aGUgZmllbGRzIGluIHRoZSBBZGRyZXNzCj4gdGFn
IGFyZSBzZXQsIHRoYXQncyB0aGUgb25seSBzaWduYWxpbmcgcmVxdWlyZWQgZm9yIHRoZSBkYXRh
IGluIHRoZQo+IEFkZHJlc3MgdGFnIHRvIGJlIHVzZWQuCj4KPiBPciBhcmUgd2UgYXR0ZW1wdGlu
ZyB0byBzdXBwb3J0IGltYWdlcyB0aGF0IHNldCBBZGRyZXNzIHRhZyBhbmQgTG9hZAo+IHR5cGUg
dGFnICE9IDAgaW4gb3JkZXIgdG8gdXNlIHRoZSBBZGRyZXNzIHRhZyB3aGVuIHRoZSBsb2FkZXIg
ZG9lc24ndAo+IHJlY29nbml6ZSB0aGUgTG9hZCB0eXBlIHRhZywgYW5kIG90aGVyd2lzZSB1c2Ug
YSBkaWZmZXJlbnQgZm9ybWF0PwoKTm8sIHRoYXQgd2Fzbid0IG15IGludGVudGlvbi4gTXkgaW50
ZW50aW9uIGZvciB0aGUgbG9hZCB0eXBlIHRhZyB3YXMKdG8gaGF2ZSBvbmUgdGFnIHRoYXQgdW5h
bWJpZ3VvdXNseSBkZXNjcmliZXMgdGhlIHBheWxvYWQgZm9ybWF0IGFuZCBpZgp0aGF0IGlzIG1p
c3NpbmcsIGZhbGwgYmFjayB0byB0aGUgcHJldmlvdXMgbG9naWMgZm9yIGNvbXBhdGliaWxpdHku
Ckl0IGF2b2lkcyBtb3JlIGNvbXBsaWNhdGVkIGhldXJpc3RpY3MgaWYgZGlmZmVyZW50IHBheWxv
YWQgdHlwZXMgYXJlCmFkZGVkIGluIHRoZSBmdXR1cmUuCgo+Cj4gV291bGQgaXQgYmUgc2Vuc2li
bGUgZm9yIG11bHRpYm9vdDIgdG8gdXNlIFBFIGluIHByZWZlcmVuY2UgdG8gRUxGIGlmCj4gcHJl
c2VudCBvbiB0aGUgaW1hZ2U/ICAod2l0aG91dCByZXF1aXJpbmcgYW55IHNpZ25hbGluZykuICBJ
IHdvdWxkCj4gdGhpbmsgdGhpcyBjb3VsZCBiZSB0cm91Ymxlc29tZSBpZiBrZXJuZWxzIGFyZSBz
byBmYXIgZXhwZWN0aW5nIHRoZQo+IEVMRiBoZWFkZXIgdG8gYmUgdXNlZCB3aXRoIG11bHRpYm9v
dDIsIGV2ZW4gaWYgdGhleSBhbHNvIGV4cG9zZSBhIFBFCj4gaGVhZGVyLgo+CgpBRkFJSyBhbiBF
TEYgaW1hZ2UgY2FuJ3QgYWxzbyBiZSBhIHZhbGlkIFBFL0NPRkYgaW1hZ2Ugc2luY2UgdGhleSBo
YXZlCmRpZmZlcmVudCBtYWdpYyBudW1iZXJzIGF0IHRoZSBzdGFydCBvZiB0aGUgaW1hZ2UuIFBl
cmhhcHMgaXQgd291bGQKYmUgc2ltcGxlciB0byBhdm9pZCBpbnRyb2R1Y2luZyB0aGUgbG9hZCB0
eXBlIHRhZyBhbmQganVzdCBsb2FkIHRoZQpwYXlsb2FkIGJhc2VkIG9uIHRoZSBtYWdpYyBudW1i
ZXI/CgpSb3NzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
