Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A0281CFB440
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 06:07:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxgtJ-0003JZ-KR; Mon, 07 Oct 2024 02:06:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sxgtH-0003J6-Fv
 for grub-devel@gnu.org; Mon, 07 Oct 2024 02:06:43 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sxgtE-0004iF-Do
 for grub-devel@gnu.org; Mon, 07 Oct 2024 02:06:42 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-42cb9a0c300so36047145e9.0
 for <grub-devel@gnu.org>; Sun, 06 Oct 2024 23:06:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1728281198; x=1728885998; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=cLt2fpUaJftunUajrkagCLDVrTOtiWUUkczJyPZi19I=;
 b=dzP+yEQJAqdkmBs+VMV25Lh7VApi/5FFK5+xEjt3k/zC4withiJFrAUdYDst1sioXZ
 3fttrhNrqA2ovyDpQl/Qv28NNisykpw0ru2qfNVdrxogYx6cDhwRxwJ+zf4k2gVywa7G
 lXoR9Q3TNfK8ID2Qr1ILsse+NxxpZvOCgo3cGnh6oAaQrAX3lC5MajhJi02pdBipUB2W
 Hnx9wyktMSf2ZLIs00Z+anWYRqBHay59MsBW7YyboaFqVhhOg2IG2iYazQa7loZXiqf4
 Tg7eSkeYjyllzGJKWL4wJDUonX3Rp3AZTfbx1FmDG6qxOymFsBIzT3r/vuCNHZs+inpE
 J6Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728281198; x=1728885998;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=cLt2fpUaJftunUajrkagCLDVrTOtiWUUkczJyPZi19I=;
 b=aji2DXhVMtiQ2Bt2I+0VEhlpLxSB0M4Sc7UVpC5EGiKgTPo8KZSRAQCvYsXl39w1zY
 VfsjyHnRW/MrlasDgSy2zXoiZma/GW0IVJDw6yM1nNxQmhF+OL8QwbmItReUXJgm5p7+
 YLWTFdcB+iJ0bw8a+zl1Twa0JM1yAvbTG669ySXfpuc+noIGY06cXKqmzKgC5k3JvAPV
 X8chFuCjfqCtJzJ58EFRZlJZakujTfwnolXuOB6SwHCOAXvl2nHjQnQiKmGpXgLANjP5
 mQz2TZV3e3H/4pkcM7vSG68E6xXyLcCcSYQC7MSX5xh9h30CPh9mlwY06Co5jeAtOFWl
 aZcw==
X-Gm-Message-State: AOJu0YxTbeRIEuc0/3Qfn28hf9wCqSsW1TanCMgrl+U0bzOEwQkqsMRp
 QNqqiI93k+8lK7D/qmBff7RxAU01TA1RjGLloWtSV68HVwDmMrQTUewS+CttkOw=
X-Google-Smtp-Source: AGHT+IGUvW1W0JP1EHn9SUgA5D2+Ki2TM8BvckVanzfsJCxNFmfP2Gk7TcokzIyxMm8rg6ABcuitEg==
X-Received: by 2002:a5d:6e84:0:b0:37c:d1b6:a261 with SMTP id
 ffacd0b85a97d-37d0e8f561bmr5767466f8f.59.1728281197677; 
 Sun, 06 Oct 2024 23:06:37 -0700 (PDT)
Received: from GaryLaptop (111-240-144-4.dynamic-ip.hinet.net. [111.240.144.4])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7e9f682149csm4155022a12.30.2024.10.06.23.06.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Oct 2024 23:06:37 -0700 (PDT)
Date: Mon, 7 Oct 2024 14:06:30 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v19 21/33] tss2: Add TPM2 Software Stack (TSS2) support
Message-ID: <x3el5vdudpmiuezfxhjpek2q4d7jdmkxy2uk44ugd26dv2v5nl@ku32ps6ke2ji>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-22-glin@suse.com>
 <b01a9dbc-c1ea-4a48-b263-528926e91922@linux.ibm.com>
 <20240918072844.7m6rvfwz775eni4g@GaryLaptop>
 <20241001144834.np2dgsdwoa6mdifv@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241001144834.np2dgsdwoa6mdifv@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=glin@suse.com; helo=mail-wm1-x334.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMDEsIDIwMjQgYXQgMDQ6NDg6MzRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgU2VwIDE4LCAyMDI0IGF0IDAzOjI4OjQ0UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gT24gVHVlLCBTZXAgMTcsIDIwMjQgYXQgMTE6MTQ6
MzNQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiA+ID4gT24gOS82LzI0IDU6MTEgQU0s
IEdhcnkgTGluIHdyb3RlOgo+ID4gPiA+IEEgVHJ1c3RlZCBQbGF0Zm9ybSBNb2R1bGUgKFRQTSkg
U29mdHdhcmUgU3RhY2sgKFRTUykgcHJvdmlkZXMgbG9naWMgdG8KPiA+ID4gPiBjb21wb3NlIGFu
ZCBzdWJtaXQgVFBNIGNvbW1hbmRzIGFuZCBwYXJzZSByZXBvbnNlcy4KPiA+ID4gPgo+ID4gPgo+
ID4gPiA+ICtzdGF0aWMgVFBNX1JDX3QKPiA+ID4gPiArdHBtMl9zdWJtaXRfY29tbWFuZF9yZWFs
IChjb25zdCBUUE1JX1NUX0NPTU1BTkRfVEFHX3QgdGFnLAo+ID4gPiA+ICsJCQkgIGNvbnN0IFRQ
TV9DQ190IGNvbW1hbmRDb2RlLAo+ID4gPiA+ICsJCQkgIFRQTV9SQ190ICpyZXNwb25zZUNvZGUs
Cj4gPiA+ID4gKwkJCSAgY29uc3Qgc3RydWN0IGdydWJfdHBtMl9idWZmZXIgKmluLAo+ID4gPiA+
ICsJCQkgIHN0cnVjdCBncnViX3RwbTJfYnVmZmVyICpvdXQpCj4gPiA+ID4gK3sKPiA+ID4gPiAr
ICBncnViX2Vycl90IGVycjsKPiA+ID4gPiArICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciBidWY7
Cj4gPiA+ID4gKyAgVFBNSV9TVF9DT01NQU5EX1RBR190IHRhZ19vdXQ7Cj4gPiA+ID4gKyAgZ3J1
Yl91aW50MzJfdCBjb21tYW5kX3NpemU7Cj4gPiA+ID4gKyAgZ3J1Yl9zaXplX3QgbWF4X291dHB1
dF9zaXplOwo+ID4gPiA+ICsKPiA+ID4gPiArICAvKiBNYXJzaGFsICovCj4gPiA+ID4gKyAgZ3J1
Yl90cG0yX2J1ZmZlcl9pbml0ICgmYnVmKTsKPiA+ID4gPiArICBncnViX3RwbTJfYnVmZmVyX3Bh
Y2tfdTE2ICgmYnVmLCB0YWcpOwo+ID4gPiA+ICsgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIg
KCZidWYsIDApOwo+ID4gPiA+ICsgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZidWYsIGNv
bW1hbmRDb2RlKTsKPiA+ID4gPiArICBncnViX3RwbTJfYnVmZmVyX3BhY2sgKCZidWYsIGluLT5k
YXRhLCBpbi0+c2l6ZSk7Cj4gPiA+ID4gKwo+ID4gPiA+ICsgIGlmIChidWYuZXJyb3IgIT0gMCkK
PiA+ID4gPiArICAgIHJldHVybiBUUE1fUkNfRkFJTFVSRTsKPiA+ID4gPiArCj4gPiA+ID4gKyAg
Y29tbWFuZF9zaXplID0gZ3J1Yl9zd2FwX2J5dGVzMzIgKGJ1Zi5zaXplKTsKPiA+ID4gPiArICBn
cnViX21lbWNweSAoJmJ1Zi5kYXRhW3NpemVvZiAoZ3J1Yl91aW50MTZfdCldLCAmY29tbWFuZF9z
aXplLAo+ID4gPiA+ICsJICAgICAgIHNpemVvZiAoY29tbWFuZF9zaXplKSk7Cj4gPiA+Cj4gPiA+
IFRoaXMgaXMgb2RkLiBTbyBVRUZJIHJlcXVpcmVzIHRoYXQgdGhlIGNvbW1hbmQgc2l6ZSBpcyBp
biBsaXR0bGUgZW5kaWFuCj4gPiA+IHdoaWxlIHRoZSBUUE0gY29tbWFuZHMgYXJlIHR5cGljYWxs
eSBhbGwgaW4gYmlnIGVuZGlhbiBmb3JtYXQ/IElmIHNvLCBjb3VsZAo+ID4gPiB5b3UgcHVzaCB0
aGlzIGludG8gdGhlIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZD8gT3RoZXIgZmlybXdhcmUgZG9l
c24ndCBuZWVkCj4gPiA+IHRoaXMgb2RkIGVuZGlhbmVzcyBzd2l0Y2ggYW5kIGNvdWxkIGp1c3Qg
bGVhdmUgdGhlIHNpemUgYXMtaXMgYW5kIGp1c3QgcGFzcwo+ID4gPiB0aGUgVFBNIGNvbW1hbmQg
dG8gdGhlIGRldmljZSB3aXRob3V0IHN3aXRjaGluZyBlbmRpYW5lc3MgYWdhaW4uCj4gPgo+ID4g
RUZJX1RDRzJfUFJPVE9DT0wuU3VibWl0Q29tbWFuZCgpIGV4cGVjdHMgdGhlIGxpdHRsZS1lbmRp
YW4KPiA+IElucHV0UGFyYW1ldGVyQmxvY2tTaXplLCBhbmQgSW5wdXRQYXJhbWV0ZXJCbG9jayBp
biBiaWctZW5kaWFuIGZvciB0aGUKPiA+IFRQTSBjb21tYW5kIHN0cmVhbS4KPiA+Cj4gPiBBY3R1
YWxseSwgdGhlIGNvZGUgaXMgYWxzbyBuZWVkZWQgd2hlbiBydW5uaW5nIGdydWItZW11IG9uIGEK
PiA+IGxpdHRsZS1lbmRpYW4gc3lzdGVtLiBNYXliZSB3ZSBjYW4gYWRkIGFuIGFkZGl0aW9uYWwg
Y2hlY2sgZm9yIHRoZQo+ID4gZW5kaWFubmVzcyBoZXJlIGFuZCBvbmx5IHJ1biB0aGUgY29kZSBm
b3IgdGhlIGxpdHRsZS1lbmRpYW4gc3lzdGVtcy4KPiAKPiBXaHkgZG8gbm90IGRlZmluZSBncnVi
X2NwdV90b190cG0zMigpL2dydWJfdHBtX3RvX2NwdTMyKCkgZXQgY29uc29yZXMKPiBtYWNyb3Mg
YW5kIG1ha2UgdGhlbSBub29wIG9uIHNvbWUgYXJjaHM/Cj4gCkFjdHVhbGx5IEkgZm91bmQgdGhh
dCBncnViX2NwdV90b19iZTMyKCkgaXMgc3VmZmljaWVudCBoZXJlIHNpbmNlIFRQTQpleHBlY3Rz
IGJpZyBlbmRpYW4gaW50ZWdlcnMuIGdydWJfYmVfdG9fY3B1MTYoKSBhbmQgZ3J1Yl9iZV90b19j
cHUzMigpCmFyZSBhbHJlYWR5IHVzZWQgZm9yIGJ1ZmZlciB1bnBhY2tpbmcuCgpHYXJ5IExpbgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
