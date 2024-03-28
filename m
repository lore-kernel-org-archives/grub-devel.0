Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 935C7C54E67
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 15:06:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprKR-0005Wg-4s; Thu, 28 Mar 2024 11:06:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprKP-0005WU-0T
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:06:05 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprKL-0001Rc-3U
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:06:04 -0400
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-1e0b213efa3so9840255ad.0
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 08:06:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711638359; x=1712243159; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/7REdIHOe+En6wvFNrerIGdNSVbHu6MdMdVBnIGdNlA=;
 b=foBKcjA0JuYfpWEW7XQR6K0hyc1CkNjXfLyiJ8K4qMPLczQFpKTa8PMmdUISXNUexF
 ejks8danSqOgoZLUqOgS1rH30Awxo21Kb1TN2hfWehZF/o6ARrQHdnp8kRwbk3/l9sES
 vgfUShrdGbv1tzrqZIKoIDiyOHQC49oLXK4Lo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711638359; x=1712243159;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/7REdIHOe+En6wvFNrerIGdNSVbHu6MdMdVBnIGdNlA=;
 b=VGB6wDRsEUo6Q49AG7YExe1xzDvPooogu6H8OkyN6JYwV+Y9WUBGyhGN9exKgyF/nh
 l0cPrcuGdL2MrTD/Jr5g9vDJMDGZhv4CpmME19vvgrO+iuYk+KxPNBZEfG0M1v/pGo0U
 esakoQn0e/4kzT1C72GTVA3/LkS+sUK9XO7xDsszs8iLNDYn8cNLcqDaPTrUpy0lE1RP
 McM3uN2vxARniAGdYJUldWb0hCp2IF/LPbt7CnMEd+xCuC/xJv1DIF/hNZM/Exc3l5Zs
 drgJXcZTMNrpqorVFGKc5cJ1MQmQu1pxJetJjjWzPZpapufNaQDFmW6kBd1OKgD+xPW8
 BysA==
X-Gm-Message-State: AOJu0YwyZFvxWj75WQY15mGXzUeww/93wtfnRp+L2iEQdPFdcYPYv6nM
 bxYR1MfR7Kx6COb5bq8OTqB/I6R5TJoqY1L/B0fGhdBSwx+R78xJfwOENljzq05x0ru84oP0Ncq
 436SG4VDf/Sk5DgQQVRqilA0Dmbq1j6RfPgjD
X-Google-Smtp-Source: AGHT+IGvI9UkOFFAsRmdvHTRKgZ0gtGVBFyuXu3T+Ew6jFYGp3QeudPmLyCv/+WaK33QtG8mGzefV5AK21bmWCq221c=
X-Received: by 2002:a17:903:11d1:b0:1e0:f51b:12e2 with SMTP id
 q17-20020a17090311d100b001e0f51b12e2mr3556311plh.2.1711638359254; Thu, 28 Mar
 2024 08:05:59 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-3-ross.lagerwall@citrix.com> <Zflj1gEwdeAU45US@macbook>
In-Reply-To: <Zflj1gEwdeAU45US@macbook>
Date: Thu, 28 Mar 2024 15:05:47 +0000
Message-ID: <CAG7k0Eq8WFSysMLsg-=FA1GtSR82afXEfHP+cv6gZ_NGn8LrAg@mail.gmail.com>
Subject: Re: [PATCH 2/7] multiboot2: Allow 64-bit entry tags
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCBNYXIgMTksIDIwMjQgYXQgMTA6MDfigK9BTSBSb2dlciBQYXUgTW9ubsOpIDxyb2dl
ci5wYXVAY2l0cml4LmNvbT4gd3JvdGU6Cj4KPiBPbiBXZWQsIE1hciAxMywgMjAyNCBhdCAwMzow
Nzo0M1BNICswMDAwLCBSb3NzIExhZ2Vyd2FsbCB3cm90ZToKPiA+IEJpbmFyaWVzIG1heSBiZSBi
dWlsdCB3aXRoIGVudHJ5IHBvaW50cyBhYm92ZSA0Ry4gV2hpbGUgYm9vdGxvYWRlcnMgbWF5Cj4g
PiByZWxvY2F0ZSB0aGVtIGJlbG93IDRHLCBpdCBzaG91bGQgYmUgcG9zc2libGUgZm9yIHRoZSBi
aW5hcnkgdG8gc3BlY2lmeQo+ID4gdGhvc2UgZW50cnkgcG9pbnRzLiBUaGVyZWZvcmUsIGV4dGVu
ZCB0aGUgbXVsdGlib290MiBwcm90b2NvbCBzdWNoIHRoYXQKPiA+IDY0IGJpdCBhZGRyZXNzZXMg
YXJlIGFsbG93ZWQgZm9yIGVudHJ5IHBvaW50cy4gVGhlIGV4dGVuc2lvbiBpcyBkb25lIGluCj4g
PiBhIGJhY2t3YXJkcy1jb21wYXRpYmxlIHdheS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBSb3Nz
IExhZ2Vyd2FsbCA8cm9zcy5sYWdlcndhbGxAY2l0cml4LmNvbT4KPiA+IC0tLQo+ID4gIGRvYy9t
dWx0aWJvb3QudGV4aSB8IDMyICsrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tCj4gPiAg
ZG9jL211bHRpYm9vdDIuaCAgIHwgIDYgKysrKystCj4gPiAgMiBmaWxlcyBjaGFuZ2VkLCAyNCBp
bnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZG9jL211
bHRpYm9vdC50ZXhpIGIvZG9jL211bHRpYm9vdC50ZXhpCj4gPiBpbmRleCBkMTI3MTljNzQ0ZWIu
LjA0OWFmYWI1M2MxZiAxMDA2NDQKPiA+IC0tLSBhL2RvYy9tdWx0aWJvb3QudGV4aQo+ID4gKysr
IGIvZG9jL211bHRpYm9vdC50ZXhpCj4gPiBAQCAtNTIyLDEyICs1MjIsMTIgQEAgaGVhZGVyLgo+
ID4KPiA+ICBAZXhhbXBsZQo+ID4gIEBncm91cAo+ID4gLSAgICAgICAgKy0tLS0tLS0tLS0tLS0t
LS0tLS0rCj4gPiAtdTE2ICAgICB8IHR5cGUgPSAzICAgICAgICAgIHwKPiA+IC11MTYgICAgIHwg
ZmxhZ3MgICAgICAgICAgICAgfAo+ID4gLXUzMiAgICAgfCBzaXplICAgICAgICAgICAgICB8Cj4g
PiAtdTMyICAgICB8IGVudHJ5X2FkZHIgICAgICAgIHwKPiA+IC0gICAgICAgICstLS0tLS0tLS0t
LS0tLS0tLS0tKwo+ID4gKyAgICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsKPiA+ICt1MTYg
ICAgICAgfCB0eXBlID0gMyAgICAgICAgICB8Cj4gPiArdTE2ICAgICAgIHwgZmxhZ3MgICAgICAg
ICAgICAgfAo+ID4gK3UzMiAgICAgICB8IHNpemUgICAgICAgICAgICAgIHwKPiA+ICt1MzIgLyB1
NjQgfCBlbnRyeV9hZGRyICAgICAgICB8Cj4gPiArICAgICAgICAgICstLS0tLS0tLS0tLS0tLS0t
LS0tKwo+Cj4gSSBtaWdodCBiZSBjb25mdXNlZCwgYnV0IHRoaXMgZW50cnkgcG9pbnQgaXMgdXNl
ZCBpbiAzMmJpdCBwcm90ZWN0ZWQKPiBtb2RlLCBhbmQgaGVuY2UgYSA2NGJpdCB2YWx1ZSBpcyBz
aW1wbHkgaW1wb3NzaWJsZSB0byB1c2UgYWNjb3JkaW5nIHRvCj4gdGhlIHByb3RvY29sIGluICIz
LjMgSTM4NiBtYWNoaW5lIHN0YXRlIi4KPgo+IFVubGVzcyB0aGF0IHNlY3Rpb24gaXMgZXhwYW5k
ZWQgdG8gZGVzY3JpYmUgb3RoZXIgcHJvdG9jb2xzIHRoYXQgdXNlCj4gdGhlIGVudHJ5IGFkZHJl
c3MgaW4gYSB3YXkgd2hlcmUgNjRiaXRzIGNvdWxkIGJlIG1lYW5pbmdmdWwgaXQgc2VlbXMKPiBw
b2ludGxlc3MgdG8gZXhwYW5kIHRoZSBmaWVsZC4KCkkgY2hhbmdlZCB0aGlzIGJlY2F1c2UgdGhl
IHNhbWUgYmluYXJ5IGlzIGJlaW5nIHVzZWQgZm9yIGJvdGggQklPUyBib290CmFuZCBVRUZJIGJv
b3QsIHRoZXJlZm9yZSBpdCBtYXkgaGF2ZSBhIGJhc2UgYWRkcmVzcyBhYm92ZSA0IEdpQi4KRGVz
cGl0ZSB0aGF0LCBpdCBpcyBleHBlY3RlZCB0aGF0IEdSVUIgd291bGQgcmVsb2NhdGUgdGhlIGJp
bmFyeSBiZWxvdwo0IEdpQiBzbyBCSU9TIGJvb3Qgd291bGQgc3RpbGwgd29yay4KCkhvd2V2ZXIs
IG9uIHJlZmxlY3Rpb24gdGhpcyBpcyBraW5kIG9mIG5hc3R5LiBJJ3ZlIG1hbmFnZWQgdG8gYnVp
bGQgWGVuCmluIHN1Y2ggYSB3YXkgdGhhdCB0aGlzIGlzIG5vIGxvbmdlciBuZWVkZWQgc28gSSBj
YW4gZHJvcCB0aGlzIGNoYW5nZQpmcm9tIHRoZSBuZXh0IHZlcnNpb24gb2YgdGhpcyBzZXJpZXMu
CgpSb3NzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
