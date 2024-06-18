Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48630C27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 06:58:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJSmi-0001cX-RL; Tue, 18 Jun 2024 02:57:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJSmh-0001by-6a
 for grub-devel@gnu.org; Tue, 18 Jun 2024 02:57:39 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJSme-0002Ou-LJ
 for grub-devel@gnu.org; Tue, 18 Jun 2024 02:57:38 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2ebe40673d8so53774811fa.3
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 23:57:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718693854; x=1719298654; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=M1+mnVzUmUhpae6rpDKvt8oGjBfB5WOkvYmz/bl+VGk=;
 b=VOfBlDjVGzFBTNOE0se+5EAxqH+b93zbgLZ9hRmbZVKgrjrSWa7FPR5wBhpLJKPkoJ
 58T1CTsj9LA+d0NrWImhEssAuACiO6XA/MpSNZxtaA7rETRa2PNP98Gc25uqd1WK0p1N
 awg9za6bnV+sBRcwLYTTrlHA/fI8Nh9QQ60pPAXfXGiF9jj4g0qfB+YoA8rD6t99HWtS
 EDij0cmQ9H7QRFKWPNlNXWNgKNlC71KD7kayrHiJckFHIjNuxUYMmBmN5BdkvaForIjO
 k2je1GYe5D4AOploPyceJjt7ZzJ3OZc24QRALp1EgFqJBny++ntqxcVu0BhDkcDS2TIp
 WO6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718693854; x=1719298654;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=M1+mnVzUmUhpae6rpDKvt8oGjBfB5WOkvYmz/bl+VGk=;
 b=okpRd4+lqg/7gfUx4AGe8RFos+PYgQr1AKjHpnas2jickK3jJhl+sOYkaH+olRnRAP
 7mNbrXahC8YFDrVB9VtKgVYYJty29CqJTUItQCR57G6QMaqIhn5Z3byVc/6kV0RhMYWG
 eHemzBVfjjeVyFTe0rmJDnHQdSWg8pfm84lF6Hc5aDvL7dlcxsITeEK0pe+CMki7zS+n
 81v53IZvMZ7+ntntflnyJ2pPx9737V27+bfn1eQ5vnJPcgVWz+lg8nieVXMU3Yhbr21M
 Donx1TSRh46AGZJSXRF6qjMqMq0iDxrzpKsu9ezyvUaOz+0Mqa5QiRRiA+XTDT3HvQGN
 NOew==
X-Gm-Message-State: AOJu0YwE49TLO1bfZ3E8KOvSORXjR256DxOMVIxv8gADklPJy//co2PI
 f9OkJ8YSTTBKnJG3BUZsuCne4E6VljbkKnWIrCuvcN2mrUdEQvq+aDd+NvSqEEg=
X-Google-Smtp-Source: AGHT+IHLUuvUgtHUurUCuqZN9bKMI7zIE0VBQzlbS7lsw77xsf3XuKEE4lr1tQCdxEM9ntbHbMUXTg==
X-Received: by 2002:a2e:3304:0:b0:2eb:e312:5af1 with SMTP id
 38308e7fff4ca-2ec0e5c6e65mr79477541fa.22.1718693853672; 
 Mon, 17 Jun 2024 23:57:33 -0700 (PDT)
Received: from GaryLaptop (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705ccb6b788sm8382729b3a.164.2024.06.17.23.57.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 23:57:33 -0700 (PDT)
Date: Tue, 18 Jun 2024 14:57:28 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v17 06/20] libtasn1: compile into asn1 module
Message-ID: <20240618065728.47ggjw33fxnyye65@GaryLaptop>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-7-glin@suse.com>
 <ZnBX5MTK2f0Q0FiL@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZnBX5MTK2f0Q0FiL@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22d;
 envelope-from=glin@suse.com; helo=mail-lj1-x22d.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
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

T24gTW9uLCBKdW4gMTcsIDIwMjQgYXQgMDU6MzY6MDRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDE0LCAyMDI0IGF0IDAyOjQ1OjM5UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPgo+ID4g
Q3JlYXRlIGEgd3JhcHBlciBmaWxlIHRoYXQgc3BlY2lmaWVzIHRoZSBtb2R1bGUgbGljZW5zZS4K
PiA+IFNldCB1cCB0aGUgbWFrZWZpbGUgc28gaXQgaXMgYnVpbHQuCj4gPgo+ID4gU2lnbmVkLW9m
Zi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBWbGFkaW1pciBTZXJiaW5l
bmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiAKPiBEdWUgdG8gYW1vdW50IG9mIGNoYW5nZXMgdG8g
dGhlIHBhdGNoIEkgdGhpbmsgdGhpcyBSQiBzaG91bGQgYmUgZHJvcHBlZCBub3cuCj4gCldpbGwg
ZHJvcCB0aGlzIFJCIGluIHYxOC4KCj4gVGhvdWdoIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgo+IAo+IFR3byBuaXRzIGJlbG93Li4uCj4gCj4g
PiAtLS0KPiA+ICBhdXRvZ2VuLnNoICAgICAgICAgICAgICAgICAgICAgICAgIHwgMTYgKysrKysr
KysrKysrKysrKwo+ID4gIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgfCAxNSAr
KysrKysrKysrKysrKysKPiA+ICBncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIHwg
MjYgKysrKysrKysrKysrKysrKysrKysrKysrKysKPiA+ICAzIGZpbGVzIGNoYW5nZWQsIDU3IGlu
c2VydGlvbnMoKykKPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MV93cmFwL3dyYXAuYwo+ID4KPiA+IGRpZmYgLS1naXQgYS9hdXRvZ2VuLnNoIGIvYXV0b2dlbi5z
aAo+ID4gaW5kZXggMTk1ZGFhNTQxLi40MzI3MjcyMmYgMTAwNzU1Cj4gPiAtLS0gYS9hdXRvZ2Vu
LnNoCj4gPiArKysgYi9hdXRvZ2VuLnNoCj4gPiBAQCAtNTEsNiArNTEsMjIgQEAgZm9yIHggaW4g
bXBpLWFzbS1kZWZzLmggbXBpaC1hZGQxLmMgbXBpaC1zdWIxLmMgbXBpaC1tdWwxLmMgbXBpaC1t
dWwyLmMgbXBpaC1tdWwKPiA+ICAgICAgY3AgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9t
cGkvZ2VuZXJpYy8iJHgiIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpLyIkeCIKPiA+
ICBkb25lCj4gPgo+ID4gK2VjaG8gIkltcG9ydGluZyBsaWJ0YXNuMS4uLiIKPiA+ICtpZiBbIC1k
IGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1YiBdOyB0aGVuCj4gPiArICBybSAtcmYgZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS1ncnViCj4gPiArZmkKPiA+ICsKPiA+ICtta2RpciAtcCBncnViLWNv
cmUvbGliL2xpYnRhc24xLWdydWIvbGliCj4gPiArY3AgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9s
aWIvKi5bY2hdIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIKPiA+ICtjcCBncnViLWNv
cmUvbGliL2xpYnRhc24xL2xpYnRhc24xLmggZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViLwo+
ID4gKwo+ID4gK2ZvciBwYXRjaCBpbiBcCj4gPiArCTAwMDEtbGlidGFzbjEtZGlzYWJsZS1jb2Rl
LW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaCBcCj4gPiArCTAwMDItbGlidGFzbjEtY2hhbmdlcy1m
b3ItZ3J1Yi1jb21wYXRpYmlsaXR5LnBhdGNoIFwKPiA+ICsJMDAwMy1saWJ0YXNuMS1maXgtdGhl
LXBvdGVudGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaCA7IGRvCj4gPiArICBwYXRjaCAtcDEgLWkg
Z3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLyRwYXRjaAo+ID4gK2RvbmUKPiA+ICsKPiA+
ICBlY2hvICJHZW5lcmF0aW5nIEF1dG9tYWtlIGlucHV0Li4uIgo+ID4KPiA+ICAjIEF1dG9tYWtl
IGRvZXNuJ3QgbGlrZSBpbmNsdWRpbmcgZmlsZXMgZnJvbSBhIHBhdGggb3V0c2lkZSB0aGUgcHJv
amVjdC4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+IGluZGV4IDdmYTk0NDZiZC4uODk5NDQwMDRiIDEw
MDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gPiArKysgYi9ncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+IEBAIC0yNjA1LDMgKzI2MDUsMTggQEAgbW9kdWxl
ID0gewo+ID4gICAgZW5hYmxlID0gZWZpOwo+ID4gICAgZGVwZW5kcyA9IHBhcnRfZ3B0Owo+ID4g
IH07Cj4gPiArCj4gPiArbW9kdWxlID0gewo+ID4gKyAgbmFtZSA9IGFzbjE7Cj4gPiArICBjb21t
b24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvZGVjb2RpbmcuYzsKPiA+ICsgIGNvbW1vbiA9IGxp
Yi9saWJ0YXNuMS1ncnViL2xpYi9jb2RpbmcuYzsKPiA+ICsgIGNvbW1vbiA9IGxpYi9saWJ0YXNu
MS1ncnViL2xpYi9lbGVtZW50LmM7Cj4gPiArICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9s
aWIvc3RydWN0dXJlLmM7Cj4gPiArICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvcGFy
c2VyX2F1eC5jOwo+ID4gKyAgY29tbW9uID0gbGliL2xpYnRhc24xLWdydWIvbGliL2dzdHIuYzsK
PiA+ICsgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS1ncnViL2xpYi9lcnJvcnMuYzsKPiA+ICsgIGNv
bW1vbiA9IGxpYi9saWJ0YXNuMV93cmFwL3dyYXAuYzsKPiA+ICsgIGNmbGFncyA9ICckKENGTEFH
U19QT1NJWCkgJChDRkxBR1NfR05VTElCKSc7Cj4gPiArICAvLyAtV25vLXR5cGUtbGltaXRzIGNv
bWVzIGZyb20gbGlidGFzbjEncyBjb25maWd1cmUuYWMKPiAKPiBQbGVhc2UgdXNlICIvKiAuLi4g
Ki8iIGZvciBjb21tZW50cy4KPiAKV2lsbCBmaXggaXQgaW4gdjE4LgoKPiA+ICsgIGNwcGZsYWdz
ID0gJyQoQ1BQRkxBR1NfUE9TSVgpICQoQ1BQRkxBR1NfR05VTElCKSAtSSQoc3JjZGlyKS9saWIv
bGlidGFzbjEtZ3J1YiAtSSQoc3JjZGlyKS9saWIvbGlidGFzbjEtZ3J1Yi9saWIgLVduby10eXBl
LWxpbWl0cyc7Cj4gPiArfTsKPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwo+ID4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQKPiA+IGluZGV4IDAwMDAwMDAwMC4uNjIyYmE5NDJlCj4gPiAtLS0g
L2Rldi9udWxsCj4gPiArKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCj4g
PiBAQCAtMCwwICsxLDI2IEBACj4gPiArLyoKPiA+ICsgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgo+ID4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMjAgSUJNIENvcnBvcmF0aW9u
Cj4gPiArICoKPiA+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gPiArICogIHRoZSBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2Us
IG9yCj4gPiArICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4gPiArICoK
PiA+ICsgKiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUg
dXNlZnVsLAo+ID4gKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0
aGUgaW1wbGllZCB3YXJyYW50eSBvZgo+ID4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVT
UyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCj4gPiArICogIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCj4gPiArICoKPiA+ICsgKiAgWW91IHNo
b3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UKPiA+ICsgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251
Lm9yZy9saWNlbnNlcy8+Lgo+ID4gKyAqLwo+ID4gKwo+ID4gKyNpbmNsdWRlIDxncnViL2RsLmg+
Cj4gPiArCj4gPiArLyoKPiA+ICsgKiBsaWJ0YXNuMSBpcyBwcm92aWRlZCB1bmRlciBMR1BMMi4x
Kywgd2hpY2ggaXMgY29tcGF0aWJsZQo+ID4gKyAqIHdpdGggR1BMMysuIEFzIEdydWIgYXMgYSB3
aG9sZSBpcyB1bmRlciBHUEwzKywgdGhpcyBtb2R1bGUKPiAKPiBzL0dydWIvR1JVQi8KPiAKZGl0
dG8KClRoYW5rcywKCkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
