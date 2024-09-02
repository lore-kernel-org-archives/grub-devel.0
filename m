Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8691CD13CF
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 07:16:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sl1Ht-00049N-SV; Mon, 02 Sep 2024 03:15:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sl1Hi-0003NN-UK
 for grub-devel@gnu.org; Mon, 02 Sep 2024 03:15:36 -0400
Received: from mail-lj1-x241.google.com ([2a00:1450:4864:20::241])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sl1Hf-0003ym-V8
 for grub-devel@gnu.org; Mon, 02 Sep 2024 03:15:34 -0400
Received: by mail-lj1-x241.google.com with SMTP id
 38308e7fff4ca-2f4f24263acso56874581fa.0
 for <grub-devel@gnu.org>; Mon, 02 Sep 2024 00:15:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725261329; x=1725866129; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=63A0tWgJoVu0ZAW/U5VgJXZQhW8/tP3j0nVyxAc9z4g=;
 b=LXroEYoYohl7aLdN2e+YTWlWmkvrMrhkP5lhCT03Kc0ddP1uHoMhHbFjTMqMo2t/jd
 g2kXuLdSRMv1+/FHL6rfnLHNFtTEg5UtYzrJDOoJpnIuBoW6jSJSO9f21wGgwndxygZp
 5SD0wAHFlTup0BcRRp76sfyDN59RxeCXLGJ2t7w5XkaBX27xHcdSjXGkSUya1PqTjDcr
 dC5CBHrkb7Z6q9u/C7CBG2d1hgkwoYSUt/pO60+r2ZrxrAQgPItJvy5fEWL9jVkgv0il
 EE43/WQUcRw4G2Ff4aUsnNvWaZ6LO+KuMnGVJpneADhsUnU2Gk7J3JcQdFJQlH7Imz17
 U2Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725261329; x=1725866129;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=63A0tWgJoVu0ZAW/U5VgJXZQhW8/tP3j0nVyxAc9z4g=;
 b=u1zZv+VFQZSmacxFMyxmn7eDCEvS/XczhX0xSwuLPG22lyj7AfjWWv3Vfg9PL0/qco
 3vscigmGPzJt+/bZZzdrYbelenNh4guUT4+TJ+hBgRd9yDu0QPWelBIEca2+WlSHIohg
 Yt9ymA4CdKFtRFhoC44NrRgFDRQbXUFUNiYEQtEE9JjWGIshITY4X1o7oR89cSxi90Y7
 bGa1Phbek4WCRD9aFwetpXPAfU5EMzmAPkJ9msHt1fzowrufeV3Q5xYNHb1aPeMoLXXF
 0DbKWp5ZmyUbO7ysX2ZzoBe+P2Pq/A3WwT2kGykdGm08RO0xm9M4e7AVGmGqSbkgJFht
 gG4Q==
X-Gm-Message-State: AOJu0Yw4EjVGwgU5VOLBkt1WhYi7ECZ1hLGuIepfhv9+xVyF0UXSvdVo
 jIhNFaiId0nLsmi0Est5uYsd5MurP+Xz1acvyC4a3XDhgV8vWXPF8u4kpIvzP50=
X-Google-Smtp-Source: AGHT+IH2cOfNTwniqvzZQB2Zm/g4aRB8RnWl5Yye85bhCJuEL78LeMV+XfMmAd7qP5jWp43HuhNXbA==
X-Received: by 2002:a05:6512:2255:b0:533:4676:c225 with SMTP id
 2adb3069b0e04-53546bdebe3mr7288344e87.41.1725261328780; 
 Mon, 02 Sep 2024 00:15:28 -0700 (PDT)
Received: from GaryLaptop (111-240-137-250.dynamic-ip.hinet.net.
 [111.240.137.250]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a898900f5desm518316766b.57.2024.09.02.00.15.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 02 Sep 2024 00:15:28 -0700 (PDT)
Date: Mon, 2 Sep 2024 15:15:20 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 19/25] tpm2_key_protector: Support authorized policy
Message-ID: <20240902071520.m2pzqjv7f3lgvhan@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-20-glin@suse.com>
 <20240830155553.2vry6qzuzxuvm5z6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240830155553.2vry6qzuzxuvm5z6@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::241;
 envelope-from=glin@suse.com; helo=mail-lj1-x241.google.com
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
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMzAsIDIwMjQgYXQgMDU6NTU6NTNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE5OjAyUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gVGhpcyBjb21taXQgaGFuZGxlcyB0aGUgVFBNMl9Q
b2xpY3lBdXRob3JpemUgY29tbWFuZCBmcm9tIHRoZSBrZXkgZmlsZQo+ID4gaW4gVFBNIDIuMCBL
ZXkgRmlsZSBmb3JtYXQuCj4gPgo+ID4gVFBNMl9Qb2xpY3lBdXRob3JpemUgaXMgdGhlIGVzc2Vu
dGlhbCBjb21tYW5kIHRvIHN1cHBvcnQgYXV0aG9yaXplZAo+ID4gcG9saWN5IHdoaWNoIGFsbG93
cyB0aGUgdXNlcnMgdG8gc2lnbiBUUE0gcG9saWNpZXMgd2l0aCB0aGVpciBvd24ga2V5cy4KPiA+
IFBlciBUUE0gMi4wIEtleSBGaWxlKCoxKSwgQ29tbWFuZFBvbGljeSBmb3IgVFBNMl9Qb2xpY3lB
dXRob3JpemUKPiA+IGNvbXByaXNlcyAnVFBNMkJfUFVCTElDIHB1YmtleScsICdUUE0yQl9ESUdF
U1QgcG9saWN5X3JlZicsIGFuZAo+ID4gJ1RQTVRfU0lHTkFUVVJFIHNpZ25hdHVyZScuIFRvIHZl
cmlmeSB0aGUgc2lnbmF0dXJlLCB0aGUgY3VycmVudCBwb2xpY3kKPiA+IGRpZ2VzdCBpcyBoYXNo
ZWQgd2l0aCB0aGUgaGFzaCBhbGdvcml0aG0gd3JpdHRlbiBpbiAnc2lnbmF0dXJlJywgYW5kIHRo
ZW4KPiA+ICdzaWduYXR1cmUnIGlzIHZlcmlmaWVkIHdpdGggdGhlIGhhc2hlZCBwb2xpY3kgZGln
ZXN0IGFuZCAncHVia2V5Jy4gT25jZQo+ID4gVFBNIGFjY2VwdHMgJ3NpZ25hdHVyZScsIFRQTTJf
UG9saWN5QXV0aG9yaXplIGlzIGludm9rZWQgdG8gYXV0aG9yaXplIHRoZQo+ID4gc2lnbmVkIHBv
bGljeS4KPiA+Cj4gPiBUbyBjcmVhdGUgdGhlIGtleSBmaWxlIHdpdGggYXV0aG9yaXplZCBwb2xp
Y3ksIGhlcmUgYXJlIHRoZSBwY3Itb3JhY2xlKCoyKQo+ID4gY29tbWFuZHM6Cj4gPgo+ID4gICAj
IEdlbmVyYXRlIHRoZSBSU0Ega2V5IGFuZCBjcmVhdGUgdGhlIGF1dGhvcml6ZWQgcG9saWN5IGZp
bGUKPiA+ICAgJCBwY3Itb3JhY2xlIFwKPiA+IAktLXJzYS1nZW5lcmF0ZS1rZXkgXAo+ID4gCS0t
cHJpdmF0ZS1rZXkgcG9saWN5LWtleS5wZW0gXAo+ID4gCS0tYXV0aCBhdXRob3JpemVkLnBvbGlj
eSBcCj4gPiAJY3JlYXRlLWF1dGhvcml6ZWQtcG9saWN5IDAsMiw0LDcsOQo+ID4KPiA+ICAgIyBT
ZWFsIHRoZSBzZWNyZXQgd2l0aCB0aGUgYXV0aG9yaXplZCBwb2xpY3kKPiA+ICAgJCBwY3Itb3Jh
Y2xlIFwKPiA+IAktLWtleS1mb3JtYXQgdHBtMi4wIFwKPiA+IAktLWF1dGggYXV0aG9yaXplZC5w
b2xpY3kgXAo+ID4gCS0taW5wdXQgZGlzay1zZWNyZXQudHh0IFwKPiA+IAktLW91dHB1dCBzZWFs
ZWQua2V5IFwKPiA+IAlzZWFsLXNlY3JldAo+ID4KPiA+ICAgIyBTaWduIHRoZSBwcmVkaWN0ZWQg
UENSIHBvbGljeQo+ID4gICAkIHBjci1vcmFjbGUgXAo+ID4gCS0ta2V5LWZvcm1hdCB0cG0yLjAg
XAo+ID4gCS0tcHJpdmF0ZS1rZXkgcG9saWN5LWtleS5wZW0gXAo+ID4gCS0tZnJvbSBldmVudGxv
ZyBcCj4gPiAJLS1zdG9wLWV2ZW50ICJncnViLWZpbGU9Z3J1Yi5jZmciIFwKPiA+IAktLWFmdGVy
IFwKPiA+IAktLWlucHV0IHNlYWxlZC5rZXkgXAo+ID4gCS0tb3V0cHV0IHNlYWxlZC50cG0gXAo+
ID4gCXNpZ24gMCwyLDQsNyw5Cj4gPgo+ID4gVGhlbiBzcGVjaWZ5IHRoZSBrZXkgZmlsZSBhbmQg
dGhlIGtleSBwcm90ZWN0b3IgdG8gZ3J1Yi5jZmcgaW4gdGhlIEVGSQo+ID4gc3lzdGVtIHBhcnRp
dGlvbjoKPiA+Cj4gPiB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtYSBSU0EgLS10cG0ya2V5PSho
ZDAsZ3B0MSkvYm9vdC9ncnViMi9zZWFsZWQudHBtCj4gPiBjcnlwdG9tb3VudCAtdSA8UEFSVF9V
VUlEPiAtUCB0cG0yCj4gPgo+ID4gRm9yIGFueSBjaGFuZ2UgaW4gdGhlIGJvb3QgY29tcG9uZW50
cywganVzdCBydW4gdGhlICdzaWduJyBjb21tYW5kIGFnYWluCj4gPiB0byB1cGRhdGUgdGhlIHNp
Z25hdHVyZSBpbiBzZWFsZWQudHBtLCBhbmQgVFBNIGNhbiB1bnNlYWwgdGhlIGtleSBmaWxlCj4g
PiB3aXRoIHRoZSB1cGRhdGVkIFBDUiBwb2xpY3kuCj4gCj4gQWdhaW4sIHRoaXMgc2hvdWxkIGxh
bmQgaW4gdGhlIEdSVUIgZG9jcyBhcyB3ZWxsLi4uCj4gClN1cmUsIHRoZSBkb2N1bWVudCB3aWxs
IGJlIGluIHRoZSBuZXh0IHZlcnNpb24uCgo+ID4gKCoxKSBodHRwczovL3d3dy5oYW5zZW5wYXJ0
bmVyc2hpcC5jb20vZHJhZnQtYm90dG9tbGV5LXRwbTIta2V5cy5odG1sCj4gPiAoKjIpIGh0dHBz
Oi8vZ2l0aHViLmNvbS9va2lyY2gvcGNyLW9yYWNsZQo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KPiA+IC0tLQo+ID4gIC4uLi9jb21tYW5kcy90cG0yX2tleV9w
cm90ZWN0b3IvbW9kdWxlLmMgICAgICB8IDcyICsrKysrKysrKysrKysrKysrKysKPiA+ICAxIGZp
bGUgY2hhbmdlZCwgNzIgaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwo+ID4gaW5kZXggNzk0NDA0NzRiLi5hOTgx
MDljNDMgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVj
dG9yL21vZHVsZS5jCj4gPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVj
dG9yL21vZHVsZS5jCj4gPiBAQCAtNjE4LDYgKzYxOCw3NSBAQCBncnViX3RwbTJfcHJvdGVjdG9y
X3BvbGljeXBjciAoVFBNSV9TSF9BVVRIX1NFU1NJT04gc2Vzc2lvbiwKPiA+ICAgIHJldHVybiBH
UlVCX0VSUl9OT05FOwo+ID4gIH0KPiA+Cj4gPiArc3RhdGljIGdydWJfZXJyX3QKPiA+ICtncnVi
X3RwbTJfcHJvdGVjdG9yX3BvbGljeWF1dGhvcml6ZSAoVFBNSV9TSF9BVVRIX1NFU1NJT04gc2Vz
c2lvbiwKPiA+ICsJCQkJICAgICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciAqY21kX2J1ZikKPiA+
ICt7Cj4gPiArICBUUE0yQl9QVUJMSUMgcHVia2V5Owo+ID4gKyAgVFBNMkJfRElHRVNUIHBvbGlj
eV9yZWY7Cj4gPiArICBUUE1UX1NJR05BVFVSRSBzaWduYXR1cmU7Cj4gPiArICBUUE0yQl9ESUdF
U1QgcGNyX3BvbGljeTsKPiA+ICsgIFRQTTJCX0RJR0VTVCBwY3JfcG9saWN5X2hhc2g7Cj4gPiAr
ICBUUE1JX0FMR19IQVNIIHNpZ19oYXNoOwo+ID4gKyAgVFBNVF9US19WRVJJRklFRCB2ZXJpZmlj
YXRpb25fdGlja2V0Owo+ID4gKyAgVFBNX0hBTkRMRSBwdWJrZXlfaGFuZGxlID0gMDsKPiA+ICsg
IFRQTTJCX05BTUUgcHVibmFtZTsKPiA+ICsgIFRQTV9SQyByYzsKPiA+ICsgIGdydWJfZXJyX3Qg
ZXJyOwo+ID4gKwo+ID4gKyAgZ3J1Yl9Uc3MyX01VX1RQTTJCX1BVQkxJQ19Vbm1hcnNoYWwgKGNt
ZF9idWYsICZwdWJrZXkpOwo+ID4gKyAgZ3J1Yl9Uc3MyX01VX1RQTTJCX0RJR0VTVF9Vbm1hcnNo
YWwgKGNtZF9idWYsICZwb2xpY3lfcmVmKTsKPiA+ICsgIGdydWJfVHNzMl9NVV9UUE1UX1NJR05B
VFVSRV9Vbm1hcnNoYWwgKGNtZF9idWYsICZzaWduYXR1cmUpOwo+ID4gKyAgaWYgKGNtZF9idWYt
PmVycm9yICE9IDApCj4gPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJH
VU1FTlQsIE5fKCJGYWlsZWQgdG8gdW5tYXJzaGFsIHRoZSBidWZmZXIgZm9yIFRQTTJfUG9saWN5
QXV0aG9yaXplIikpOwo+ID4gKwo+ID4gKyAgLyogUmV0cmlldmUgUG9saWN5IERpZ2VzdCAqLwo+
ID4gKyAgcmMgPSBUUE0yX1BvbGljeUdldERpZ2VzdCAoc2Vzc2lvbiwgTlVMTCwgJnBjcl9wb2xp
Y3ksIE5VTEwpOwo+ID4gKyAgaWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQo+ID4gKyAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oIkZhaWxlZCB0byBnZXQgcG9s
aWN5IGRpZ2VzdCAoVFBNMl9Qb2xpY3lHZXREaWdlc3Q6IDB4JXgpLiIpLCByYyk7Cj4gPiArCj4g
PiArICAvKiBDYWxjdWxhdGUgdGhlIGRpZ2VzdCBvZiB0aGUgcG9sY3kgZm9yIFZlcmlmeVNpZ25h
dHVyZSAqLwo+ID4gKyAgc2lnX2hhc2ggPSBUUE1UX1NJR05BVFVSRV9nZXRfaGFzaF9hbGcgKCZz
aWduYXR1cmUpOwo+ID4gKyAgaWYgKHNpZ19oYXNoID09IFRQTV9BTEdfTlVMTCkKPiA+ICsgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oIkZhaWxlZCB0byBn
ZXQgdGhlIGhhc2ggYWxnb3JpdGhtIG9mIHRoZSBzaWduYXR1cmUiKSk7Cj4gPiArCj4gPiArICBy
YyA9IFRQTTJfSGFzaCAoTlVMTCwgKFRQTTJCX01BWF9CVUZGRVIgKikmcGNyX3BvbGljeSwgc2ln
X2hhc2gsCj4gCj4gQSBuaXQsIHdyb25nIGNhc3QgY29kaW5nIHN0eWxlLi4uCj4gCldpbGwgZml4
IGl0IGluIHRoZSBuZXh0IHZlcnNpb24uCgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
