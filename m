Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05862C3DA7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 06:19:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seTob-0004uN-B6; Thu, 15 Aug 2024 02:18:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seToa-0004u2-Ln
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:18:28 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seToY-00025Y-U1
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:18:28 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2f1798eaee6so5830651fa.0
 for <grub-devel@gnu.org>; Wed, 14 Aug 2024 23:18:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1723702704; x=1724307504; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=YUbRgm6t5UaMi1wj/7D34cVxo20WIvJnGd8w6ypJoYc=;
 b=HLlzeAnMdPLKDV61wQK38Asg2gZMuv19C0W+96s9WrL6tSWF55RxzxsNRGFO+7iFFp
 4RygLUCTOIeSThnYvdcONecowwdTGKg9UyyKbqat08inPOEREUG+zNYAhdGSZ+Hjo4BG
 dBGMcrrKhoEYEKSoC88GY0+YuYUmJv0WCHS4qwu0gLutSKFQggiVNWiK7VfRSL9jXBhO
 3Gv1GR4mjhIZLklgB8gsMEOknGNr9uQWkSRQjdMDt8d6/5C9EerQIork51lApqeRvFRs
 d1891O4xCMbC79+oXTJ0SR4EbtG5IUKPx0A00EfyiPSKNdFO6Ei9lfYeGtMaA5w5H9M6
 Rj+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723702704; x=1724307504;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YUbRgm6t5UaMi1wj/7D34cVxo20WIvJnGd8w6ypJoYc=;
 b=rAO/gn24Z43hCSPRyV0g8QMjVOt+nYHZ6vixPJxKxbRZJ5aRiDM+zaNVEhZkezV/MX
 wX6BkOshHQCLSfMeIYpea344oLOVGvjJb9IUkOFOG1W7UvqmVjOk1gAexhjtyuNI/7il
 +ZvlAcZMLfS+8ajsVp9jbtJnVj5Ez04n2Z0/5Emi+YCkLsx1k+g7/mlSlo12RZCgLYcT
 4wLzBmD3YZilXNvsXFuKv20DdPtKdIwEV3/PQIDsmLHEp0vmLbxnKGxPW1BOtGJ75mIz
 KFVQBFQf5tnoM9V8a4dkY0UPYwV8ikd/+1qc9zrEmKvi2xo8v7XeBFwFgVEMTW65gYB4
 y6SA==
X-Gm-Message-State: AOJu0YwazwpjQ9ZHS1yYBoFn+edAYBEtESW99eTEnHnF5yL7DwTRxEml
 SWWgwXWCiIQJZ2zoJZpwQS+A9cdlKfzP1zOpLlEaVMJuFFBMfyiNmkeaNoGkEuE=
X-Google-Smtp-Source: AGHT+IGCnNWK0amEwFIvBM9/gw4KoBnhe+swBTCHW2LlbZTMGNsCU3WaYEOZB64QwtITLUujEGh4Pg==
X-Received: by 2002:a2e:320e:0:b0:2ef:22e6:234b with SMTP id
 38308e7fff4ca-2f3aa1cb5ecmr29609801fa.26.1723702703306; 
 Wed, 14 Aug 2024 23:18:23 -0700 (PDT)
Received: from GaryLaptop (111-240-141-84.dynamic-ip.hinet.net.
 [111.240.141.84]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7127ae6c0bdsm491034b3a.90.2024.08.14.23.18.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Aug 2024 23:18:22 -0700 (PDT)
Date: Thu, 15 Aug 2024 14:18:17 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 04/25] libtasn1: use bound-checked _asn1_str_cat()
Message-ID: <20240815061817.7t47ksaynayuxldv@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-5-glin@suse.com>
 <20240814154008.biwulzoz6swvz4dz@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240814154008.biwulzoz6swvz4dz@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NDA6MDhQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE4OjQ3UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gUmVtb3ZlIF9hc24xX3N0cmNhdCgpIGFuZCByZXBs
YWNlIHN0cmNhdCgpIHdpdGggdGhlIGJvdW5kLWNoZWNrZWQKPiA+IF9hc24xX3N0cl9jYXQoKSBl
eGNlcHQgdGhlIG9uZSBpbnNpZGUgX2FzbjFfc3RyX2NhdCgpLiBUaGF0IHN0cmNhdAo+IAo+IHMv
c3RyY2F0L3N0cmNhdCgpLwo+IAo+ID4gaXMgcmVwbGFjZWQgd2l0aCBzdHJjcHkuCj4gCj4gcy9z
dHJjcHkvc3RyY3B5KCkvCj4gCldpbGwgZml4IHRoZW0gaW4gdGhlIG5leHQgdmVyc2lvbi4KCj4g
VGhpcyBjb21taXQgbWVzc2FnZSBhbmQgb25lIGJlbG93IG1pc3MgZXhwbGFuYXRpb24gd2h5IHRo
ZXNlIGNoYW5nZXMgYXJlCj4gbmVlZGVkLiAKT2ssIEknbGwgYWRkIG1vcmUgZGV0YWlscyBhYm91
dCB0aGUgY2hhbmdlLgoKPiBBbmQgSSB0aGluayB0aGlzIHBhdGNoIHNob3VsZCBiZSBzcGxpdCBp
bnRvIHR3by4uLgpUaGUgY2hhbmdlcyBhcmUgYWxsIGFib3V0IHRoZSBzYW1lIHRoaW5nOiByZXBs
YWNpbmcgc3RyY2F0KCkgd2l0aCBhCmJvdW5kLWNoZWNrZWQgZnVuY3Rpb24uIFdoYXQga2luZCBv
ZiBzcGxpdHRpbmcgd291ZCB5b3Ugc3VnZ2VzdD8KCkdhcnkgTGluCgo+IAo+ID4gU2lnbmVkLW9m
Zi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+IC0tLQo+ID4gIC4uLmFzbjEtdXNlLWJvdW5kLWNo
ZWNrZWQtX2FzbjFfc3RyX2NhdC5wYXRjaCB8IDg1ICsrKysrKysrKysrKysrKysrKysKPiA+ICAx
IGZpbGUgY2hhbmdlZCwgODUgaW5zZXJ0aW9ucygrKQo+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS11c2UtYm91bmQtY2hl
Y2tlZC1fYXNuMV9zdHJfY2F0LnBhdGNoCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9s
aWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24xLXVzZS1ib3VuZC1jaGVja2VkLV9hc24x
X3N0cl9jYXQucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0
YXNuMS11c2UtYm91bmQtY2hlY2tlZC1fYXNuMV9zdHJfY2F0LnBhdGNoCj4gPiBuZXcgZmlsZSBt
b2RlIDEwMDY0NAo+ID4gaW5kZXggMDAwMDAwMDAwLi44N2JiMTNlMDYKPiA+IC0tLSAvZGV2L251
bGwKPiA+ICsrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24x
LXVzZS1ib3VuZC1jaGVja2VkLV9hc24xX3N0cl9jYXQucGF0Y2gKPiA+IEBAIC0wLDAgKzEsODUg
QEAKPiA+ICtGcm9tIGQ4N2Q4ZTc4MzcxZTNhZmJkZDg3NjE5MzI5NWFiOWUzZjYwYzE0MGIgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCj4gPiArRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+
Cj4gPiArRGF0ZTogVHVlLCAyNSBKdW4gMjAyNCAxNjoyNzo1NyArMDgwMAo+ID4gK1N1YmplY3Q6
IFtQQVRDSCAyLzZdIGxpYnRhc24xOiB1c2UgYm91bmQtY2hlY2tlZCBfYXNuMV9zdHJfY2F0KCkK
PiA+ICsKPiA+ICtSZW1vdmUgX2FzbjFfc3RyY2F0KCkgYW5kIHJlcGxhY2Ugc3RyY2F0KCkgd2l0
aCB0aGUgYm91bmQtY2hlY2tlZAo+ID4gK19hc24xX3N0cl9jYXQoKSBleGNlcHQgdGhlIG9uZSBp
bnNpZGUgX2FzbjFfc3RyX2NhdCgpLiBUaGF0IHN0cmNhdAo+ID4gK2lzIHJlcGxhY2VkIHdpdGgg
c3RyY3B5Lgo+ID4gKwo+ID4gK1NpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRl
bnMubmV0Pgo+ID4gK1NpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IAo+
IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
