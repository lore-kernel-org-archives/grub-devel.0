Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BBA14D1CDA1
	for <grub-devel@archiver.kernel.org>; Tue, 22 Oct 2024 07:18:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t399u-0006QA-FY; Tue, 22 Oct 2024 03:18:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t399o-0006Pi-AI
 for grub-devel@gnu.org; Tue, 22 Oct 2024 03:18:20 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t399m-0000wE-0w
 for grub-devel@gnu.org; Tue, 22 Oct 2024 03:18:19 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2fb49510250so49825661fa.0
 for <grub-devel@gnu.org>; Tue, 22 Oct 2024 00:18:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729581493; x=1730186293; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=aX0if5tsAm7dzXpeDZL6plKwTRZnFSRgLXahE2mRb4k=;
 b=DUDprMWSbbyif8ZNr2+qqe8gAZl49opi3aa9FZeqLaNNITKbOA9HNZGxoMIPb1Pwbj
 QnGF5hkG1//uZhlllrYHpdwLEUBo8a+jVQ73qNxpuY8eCRTFPKKxNk9fA7s0AtWD4Djt
 XR9rBnrtPMT8LXXDGuFmS83CcyvYZYsqA0WKaCxI3lvqH2qy27N6HWP25vlL3ylx6u24
 dRglJleesgU6WAGNr4jgFnbmQmmGjmmUemO1BGwHfNSm0MBWyfyr3bx4yk/BEhW0TvqU
 t2TEqmYX8ue8TSWMAb0BF5PHfGikluXyTWAnVwMeJgrdkqWhOJPGHBM3SCXawmwkD07e
 iiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729581493; x=1730186293;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aX0if5tsAm7dzXpeDZL6plKwTRZnFSRgLXahE2mRb4k=;
 b=WLR+GTZIq5Xvi8Zpf+xuxldVCPTi3BaswAiYVqVm/gS1vhnEtiqQolrInq/Sw4pSX+
 Aiosl/fVLRfUs1NaYbrbO4yUT+KmMRviC1Kb6mhvM5jNfHFK2gJQGCY5Go/wz5TmqWGe
 ZukAA3NN6ns5AOq0VQ3YAgoIy8D1/1jTfiTqY36MqH7zrBx9lydMZ16GiMxUWFdvA2l0
 SanfxUmPOVJJzC1JVUpij28tmkpg8+ua/y7rSL3AGP/Jh53P9EckQsRlvVtm2+5CH1+h
 ucRU4lbz8waHLmvXKE1um2QwsSASLBI9IKyUJ1DwpiuvZK1mbj3M+tisq3Xay3Mo/J0n
 GbWA==
X-Gm-Message-State: AOJu0Yyp0gFNA6WRd+T4VmrLwOAvhFDYVwvOdpgFDm4CL2rFKjXV/9fB
 PiLj0yvD06F10HQ1R3habp2q6hDaDXeKm73TTHTXN7OY0BbuK+F+6p/Jk7diKp0=
X-Google-Smtp-Source: AGHT+IEt/ke+jBULzPOOOUmEFDGehIorM4JMajsBImP4q32HAcPof/+5tE/2uQHCH4LdxCSDGprRgA==
X-Received: by 2002:a05:651c:1549:b0:2fb:30d5:669a with SMTP id
 38308e7fff4ca-2fc9322fe1fmr7333771fa.0.1729581493437; 
 Tue, 22 Oct 2024 00:18:13 -0700 (PDT)
Received: from GaryLaptop (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e5ad25c2b2sm5308517a91.5.2024.10.22.00.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Oct 2024 00:18:12 -0700 (PDT)
Date: Tue, 22 Oct 2024 15:18:06 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v20 25/33] util/grub-protect: Add new tool
Message-ID: <76xn526en2dpw32yjj3tor72ofrhkvqydxffka4mstnnho3vdy@cxgoqnoiuisn>
References: <20241021080712.14138-1-glin@suse.com>
 <20241021080712.14138-26-glin@suse.com>
 <0067dcfa-2084-452f-994c-d1371cfe0694@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0067dcfa-2084-452f-994c-d1371cfe0694@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMjEsIDIwMjQgYXQgMDc6MTE6MDBQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiAxMC8yMS8yNCA0OjA3IEFNLCBHYXJ5IExpbiB3cm90ZToKPiA+IEZy
b206IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29tPgo+ID4gCj4gPiBU
byB1dGlsaXplIHRoZSBrZXkgcHJvdGVjdG9ycyBmcmFtZXdvcmssIHRoZXJlIG11c3QgYmUgYSB3
YXkgdG8gcHJvdGVjdAo+ID4gZnVsbC1kaXNrIGVuY3J5cHRpb24ga2V5cyBpbiB0aGUgZmlyc3Qg
cGxhY2UuIFRoZSBncnViLXByb3RlY3QgdG9vbAo+ID4gaW5jbHVkZXMgc3VwcG9ydCBmb3IgdGhl
IFRQTTIga2V5IHByb3RlY3RvciBidXQgb3RoZXIgcHJvdGVjdG9ycyB0aGF0Cj4gPiByZXF1aXJl
IHNldHVwIGFoZWFkIG9mIHRpbWUgY2FuIGJlIHN1cHBvcnRlZCBpbiB0aGUgZnV0dXJlLgo+ID4g
Cj4gPiBGb3IgdGhlIFRQTTIga2V5IHByb3RlY3RvciwgdGhlIGludGVuZGVkIGZsb3cgaXMgZm9y
IGEgdXNlciB0byBoYXZlIGEKPiA+IExVS1MgMSBvciBMVUtTIDItcHJvdGVjdGVkIGZ1bGx5LWVu
Y3J5cHRlZCBkaXNrLiBUaGUgdXNlciB0aGVuIGNyZWF0ZXMgYQo+ID4gbmV3IExVS1Mga2V5IGZp
bGUsIHNheSBieSByZWFkaW5nIC9kZXYvdXJhbmRvbSBpbnRvIGEgZmlsZSwgYW5kIGNyZWF0ZXMK
PiA+IGEgbmV3IExVS1Mga2V5IHNsb3QgZm9yIHRoaXMga2V5LiBUaGVuLCB0aGUgdXNlciBpbnZv
a2VzIHRoZSBncnViLXByb3RlY3QKPiA+IHRvb2wgdG8gc2VhbCB0aGlzIGtleSBmaWxlIHRvIGEg
c2V0IG9mIFBDUnMgdXNpbmcgdGhlIHN5c3RlbSdzIFRQTSAyLjAuCj4gPiBUaGUgcmVzdWx0aW5n
IHNlYWxlZCBrZXkgZmlsZSBpcyBzdG9yZWQgaW4gYW4gdW5lbmNyeXB0ZWQgcGFydGl0aW9uIHN1
Y2gKPiA+IGFzIHRoZSBFRkkgU3lzdGVtIFBhcnRpdGlvbiAoRVNQKSBzbyB0aGF0IEdSVUIgbWF5
IHJlYWQgaXQuIFRoZSB1c2VyIGFsc28KPiA+IGhhcyB0byBlbnN1cmUgdGhlIGNyeXB0b21vdW50
IGNvbW1hbmQgaXMgaW5jbHVkZWQgaW4gR1JVQidzIGJvb3Qgc2NyaXB0Cj4gPiBhbmQgdGhhdCBp
dCBjYXJyaWVzIHRoZSByZXF1aXNpdGUga2V5IHByb3RlY3RvciAoLVApIHBhcmFtZXRlci4KPiA+
IAo+ID4gU2FtcGxlIHVzYWdlOgo+ID4gCj4gPiAkIGRkIGlmPS9kZXYvdXJhbmRvbSBvZj1sdWtz
LWtleSBicz0xIGNvdW50PTMyCj4gPiAkIHN1ZG8gY3J5cHRzZXR1cCBsdWtzQWRkS2V5IC9kZXYv
c2RiMSBsdWtzLWtleSAtLXBia2RmPXBia2RmMiAtLWhhc2g9c2hhNTEyCj4gPiAKPiA+IFRvIHNl
YWwgdGhlIGtleSB3aXRoIFRQTSAyLjAgS2V5IEZpbGUgKHJlY29tbWVuZGVkKToKPiA+IAo+ID4g
JCBzdWRvIGdydWItcHJvdGVjdCAtLWFjdGlvbj1hZGQgXAo+ID4gICAgICAgICAgICAgICAgICAg
ICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gPiAgICAgICAgICAgICAgICAgICAgICAtLXRwbTItcGNy
cz0wLDIsNCw3LDkgXAo+ID4gICAgICAgICAgICAgICAgICAgICAgLS10cG0ya2V5IFwKPiA+ICAg
ICAgICAgICAgICAgICAgICAgIC0tdHBtMi1rZXlmaWxlPWx1a3Mta2V5IFwKPiA+ICAgICAgICAg
ICAgICAgICAgICAgIC0tdHBtMi1vdXRmaWxlPS9ib290L2VmaS9lZmkvZ3J1Yi9zZWFsZWQudHBt
Cj4gPiAKPiA+IE9yLCB0byBzZWFsIHRoZSBrZXkgd2l0aCB0aGUgcmF3IHNlYWxlZCBrZXk6Cj4g
PiAKPiA+ICQgc3VkbyBncnViLXByb3RlY3QgLS1hY3Rpb249YWRkIFwKPiA+ICAgICAgICAgICAg
ICAgICAgICAgIC0tcHJvdGVjdG9yPXRwbTIgXAo+ID4gICAgICAgICAgICAgICAgICAgICAgLS10
cG0yLXBjcnM9MCwyLDQsNyw5IFwKPiA+ICAgICAgICAgICAgICAgICAgICAgIC0tdHBtMi1rZXlm
aWxlPWx1a3Mta2V5IFwKPiA+ICAgICAgICAgICAgICAgICAgICAgIC0tdHBtMi1vdXRmaWxlPS9i
b290L2VmaS9lZmkvZ3J1Yi9zZWFsZWQua2V5Cj4gPiAKPiAKPiA+ICtzdGF0aWMgZ3J1Yl9lcnJf
dAo+ID4gK3Byb3RlY3RfcmVhZF9maWxlIChjb25zdCBjaGFyICpmaWxlcGF0aCwgdm9pZCAqKmJ1
ZmZlciwgc2l6ZV90ICpidWZmZXJfc2l6ZSkKPiA+ICt7Cj4gPiArICBncnViX2Vycl90IGVycjsK
PiA+ICsgIEZJTEUgKmY7Cj4gPiArICBsb25nIGxlbjsKPiA+ICsgIHZvaWQgKmJ1ZjsKPiA+ICsK
PiA+ICsgIGYgPSBmb3BlbiAoZmlsZXBhdGgsICJyYiIpOwo+ID4gKyAgaWYgKGYgPT0gTlVMTCkK
PiAKPiBBbiBlcnJvciBtZXNzYWdlIHNob3VsZCBiZSBlaXRoZXIgcHJpbnRlZCBoZXJlIG9yIHRo
ZSBjYWxsZXIgc2hvdWxkIHByaW50Cj4gb3V0IGFuIGVycm9yLiBPdGhlcndpc2Ugbm8gZXJyb3Ig
bWVzc2FnZSBhcHBlYXJzIGF0IGFsbC4KPiAKUmlnaHQsIHRoZSB1c2VyIG5lZWRzIHRvIGtub3cg
d2hhdCBnb2VzIHdyb25nIHdpdGggZmlsZSByZWFkaW5nLgpJJ2xsIGFkZCBtZXNzYWdlcyBmb3Ig
ZXZlcnkgZXJyb3IgaW4gdGhpcyBmdW5jdGlvbi4KCgo+ID4gKyAgICByZXR1cm4gR1JVQl9FUlJf
RklMRV9OT1RfRk9VTkQ7Cj4gPiArCj4gPiArICBpZiAoZnNlZWsgKGYsIDAsIFNFRUtfRU5EKSkK
PiA+ICsgICAgewo+ID4gKyAgICAgICBlcnIgPSBHUlVCX0VSUl9GSUxFX1JFQURfRVJST1I7Cj4g
PiArICAgICAgIGdvdG8gZXhpdDE7Cj4gPiArICAgIH0KPiA+ICsKPiA+ICsgIGxlbiA9IGZ0ZWxs
IChmKTsKPiA+ICsgIGlmIChsZW4gPD0gMCkKPiA+ICsgICAgewo+ID4gKyAgICAgICBlcnIgPSBH
UlVCX0VSUl9GSUxFX1JFQURfRVJST1I7Cj4gPiArICAgICAgIGdvdG8gZXhpdDE7Cj4gPiArICAg
IH0KPiA+ICsKPiA+ICsgIHJld2luZCAoZik7Cj4gPiArCj4gPiArICBidWYgPSBncnViX21hbGxv
YyAobGVuKTsKPiA+ICsgIGlmIChidWYgPT0gTlVMTCkKPiA+ICsgICAgewo+ID4gKyAgICAgICBl
cnIgPSBHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZOwo+ID4gKyAgICAgICBnb3RvIGV4aXQxOwo+ID4g
KyAgICB9Cj4gPiArCj4gPiArICBpZiAoZnJlYWQgKGJ1ZiwgbGVuLCAxLCBmKSAhPSAxKQo+ID4g
KyAgICB7Cj4gPiArICAgICAgIGVyciA9IEdSVUJfRVJSX0ZJTEVfUkVBRF9FUlJPUjsKPiA+ICsg
ICAgICAgZ290byBleGl0MjsKPiA+ICsgICAgfQo+ID4gKwo+ID4gKyAgKmJ1ZmZlciA9IGJ1ZjsK
PiA+ICsgICpidWZmZXJfc2l6ZSA9IGxlbjsKPiA+ICsKPiA+ICsgIGJ1ZiA9IE5VTEw7Cj4gPiAr
ICBlcnIgPSBHUlVCX0VSUl9OT05FOwo+ID4gKwo+ID4gKyBleGl0MjoKPiA+ICsgIGdydWJfZnJl
ZSAoYnVmKTsKPiA+ICsKPiA+ICsgZXhpdDE6Cj4gCj4gcHJvYmFibHkgYWxzbyBwcmludCBhbiBl
cnJvciBtZXNzYWdlIGhlcmUgdGhhdCBzb21ldGhpbmcgd2l0aCB0aGUgZmlsZSB3ZW50Cj4gd3Jv
bmcuCj4gCj4gPiArICBmY2xvc2UgKGYpOwo+ID4gKwo+ID4gKyAgcmV0dXJuIGVycjsKPiA+ICt9
Cj4gPiArCj4gPiArc3RhdGljIGdydWJfZXJyX3QKPiA+ICtwcm90ZWN0X3dyaXRlX2ZpbGUgKGNv
bnN0IGNoYXIgKmZpbGVwYXRoLCB2b2lkICpidWZmZXIsIHNpemVfdCBidWZmZXJfc2l6ZSkKPiA+
ICt7Cj4gPiArICBncnViX2Vycl90IGVycjsKPiA+ICsgIEZJTEUgKmY7Cj4gPiArCj4gPiArICBm
ID0gZm9wZW4gKGZpbGVwYXRoLCAid2IiKTsKPiA+ICsgIGlmIChmID09IE5VTEwpCj4gCj4gSGVy
ZSB0aGUgY2FsbGVyIHByaW50cyBvdXQgZXJyLiBHb29kLgo+IAo+ID4gKyAgICByZXR1cm4gR1JV
Ql9FUlJfRklMRV9OT1RfRk9VTkQ7Cj4gPiArCj4gPiArICBpZiAoZndyaXRlIChidWZmZXIsIGJ1
ZmZlcl9zaXplLCAxLCBmKSAhPSAxKQo+ID4gKyAgewo+ID4gKyAgICBlcnIgPSBHUlVCX0VSUl9X
UklURV9FUlJPUjsKPiA+ICsgICAgZ290byBleGl0Owo+ID4gKyAgfQo+ID4gKwo+ID4gKyAgZXJy
ID0gR1JVQl9FUlJfTk9ORTsKPiA+ICsKPiA+ICsgZXhpdDoKPiA+ICsgIGZjbG9zZSAoZik7Cj4g
PiArCj4gPiArICByZXR1cm4gZXJyOwo+ID4gK30KPiA+ICsKPiA+ICtncnViX2Vycl90Cj4gPiAr
Z3J1Yl90Y2cyX2dldF9tYXhfb3V0cHV0X3NpemUgKGdydWJfc2l6ZV90ICpzaXplKQo+ID4gK3sK
PiA+ICsgIGlmIChzaXplID09IE5VTEwpCj4gPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJH
VU1FTlQ7Cj4gPiArCj4gPiArICAqc2l6ZSA9IEdSVUJfVFBNMl9CVUZGRVJfQ0FQQUNJVFk7Cj4g
PiArCj4gPiArICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiA+ICt9Cj4gPiArCj4gPiArZ3J1Yl9l
cnJfdAo+ID4gK2dydWJfdGNnMl9zdWJtaXRfY29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6
ZSwgZ3J1Yl91aW50OF90ICppbnB1dCwKPiA+ICsJCQkgIGdydWJfc2l6ZV90IG91dHB1dF9zaXpl
LCBncnViX3VpbnQ4X3QgKm91dHB1dCkKPiA+ICt7Cj4gPiArICBzdGF0aWMgY29uc3QgZ3J1Yl9z
aXplX3QgaGVhZGVyX3NpemUgPSBzaXplb2YgKGdydWJfdWludDE2X3QpICsKPiA+ICsJCQkJCSAo
MiAqIHNpemVvZihncnViX3VpbnQzMl90KSk7Cj4gPiArCj4gPiArICBpZiAod3JpdGUgKHByb3Rl
Y3Rvcl90cG0yX2ZkLCBpbnB1dCwgaW5wdXRfc2l6ZSkgIT0gaW5wdXRfc2l6ZSkKPiAKPiBBbHNv
IGhlcmUgLi4uCj4gCj4gPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURfREVWSUNFOwo+ID4gKwo+
ID4gKyAgaWYgKHJlYWQgKHByb3RlY3Rvcl90cG0yX2ZkLCBvdXRwdXQsIG91dHB1dF9zaXplKSA8
IGhlYWRlcl9zaXplKQo+IAo+IC4uLiBhbmQgaGVyZSBzaW5jZSB0aGUgKHNpbmdsZSkgY2FsbGVy
IGRvZXMgbm90IHByaW50IGFuIGVycm9yLgo+IApJJ2xsIGFkZCBlcnJvciBtZXNzYWdlcyBmb3Ig
d3JpdGUoKS9yZWFkKCkgaGVyZS4KClRoYW5rcywKCkdhcnkgTGluCgo+ID4gKyAgICByZXR1cm4g
R1JVQl9FUlJfQkFEX0RFVklDRTsKPiA+ICsKPiA+ICsgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+
ID4gK30KPiA+ICsKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
