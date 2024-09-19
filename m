Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A468FCE8D5D
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 07:59:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srC4V-0006DE-K2; Thu, 19 Sep 2024 03:59:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1srC4T-0006D1-KQ
 for grub-devel@gnu.org; Thu, 19 Sep 2024 03:59:25 -0400
Received: from mail-ej1-x644.google.com ([2a00:1450:4864:20::644])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1srC4Q-0004IH-OM
 for grub-devel@gnu.org; Thu, 19 Sep 2024 03:59:25 -0400
Received: by mail-ej1-x644.google.com with SMTP id
 a640c23a62f3a-a8a7596b7dfso97448066b.0
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 00:59:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726732760; x=1727337560; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=zbdtn17O7Ij0wEAEHT3FxTV+8RFyN1mQbDEBlskKKq4=;
 b=W91SLoeubvolTqjrQSSFbXFSJoyia62AQ49pWVjZ9Mftyp2JQA3qUteUDCtEEG183o
 7QfWryAD8Hnq9vjbu3qjenj8ns+4siVw7Scws7S7sWJQ0ehGSYW5c7UdfF8osQqoxo4l
 H+jZCJV+nMrPYInyVSjDkGCMd/9UZf/8PXqABn1F7ewMZfqpf9wbjkOdYWLayriVbucM
 U697TYT0Q9swdhrxkfpHGf5tqCcJwdPa6U757MHQaIzHtktu/pt9zjzpVXj+9O2Dt/QQ
 5xG22pGGTPech4+vMp3Et/PEXibB01KxY2q3DG6o6CFCsHsqci7qAY8Y71FHz54Hk2tZ
 Hjsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726732760; x=1727337560;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=zbdtn17O7Ij0wEAEHT3FxTV+8RFyN1mQbDEBlskKKq4=;
 b=p03PJ2I9c8PNyIKpKAqNhTAxNQCVsF5J6WJP8IXq9+HCGRS+Phxl0pG9BMH6THp804
 83nPcAqpzSeVjvc7XODYcLa+sXnkQc5Rpc7XU+MO0eTVzrpbdEcIkZjKVm9Boffk24qX
 lcY1CJPb6+NwNqydF1aXGXTbBk9GYnpDq0RmEn8vA0IMXJIi2B4imy/7jfRyNFVd50yE
 4EO8WntvD8ZMWx6OMwtkShbeqTi3sXWFyonkGUxihdyUV2otpzqd7fXSkDAa6IpAkObE
 8NkcIi+9UZKWWkX6pzJ9qFxx2setqc8WbqnfD4Z5H3eDGD9rv0zpikkYEJaRNb19xMjx
 3OyA==
X-Gm-Message-State: AOJu0YyGEvbDx0G/HSOas3NV9DjIvu+yXZGobUyjd6DzEIaovn7h/y3t
 aVjzFrDRFQMKcX42vHzTo/fejs3MOmpmXaz5ro4b1KkqI/3u05xK8kAAx88TX2w=
X-Google-Smtp-Source: AGHT+IFRMWVteiY7Yv3vgR5/juvfboGe1kXP4cKZpI8WJdcBF47JqneAJkvoOcXeNFhWEOnBEoIEXw==
X-Received: by 2002:a17:907:9408:b0:a8d:498f:640 with SMTP id
 a640c23a62f3a-a90c1d6ec4dmr217002166b.21.1726732760311; 
 Thu, 19 Sep 2024 00:59:20 -0700 (PDT)
Received: from GaryLaptop (111-240-130-156.dynamic-ip.hinet.net.
 [111.240.130.156]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7db4998b386sm7391856a12.61.2024.09.19.00.59.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 00:59:19 -0700 (PDT)
Date: Thu, 19 Sep 2024 15:59:13 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20240919075913.yitzyto7i5t2jzsl@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
 <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
 <20240916033543.gzfture5q4ljuw4b@GaryLaptop>
 <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::644;
 envelope-from=glin@suse.com; helo=mail-ej1-x644.google.com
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

T24gTW9uLCBTZXAgMTYsIDIwMjQgYXQgMDE6NDI6MThQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA5LzE1LzI0IDExOjM1IFBNLCBHYXJ5IExpbiB3cm90ZToKPiA+IE9u
IE1vbiwgU2VwIDE2LCAyMDI0IGF0IDEwOjI0OjAzQU0gKzA4MDAsIEdhcnkgTGluIHdyb3RlOgo+
ID4gPiBPbiBGcmksIFNlcCAxMywgMjAyNCBhdCAxMDozMjozOUFNIC0wNDAwLCBTdGVmYW4gQmVy
Z2VyIHdyb3RlOgo+ID4gPiA+IAo+ID4gPiA+IAo+ID4gPiA+IE9uIDkvNi8yNCA1OjEwIEFNLCBH
YXJ5IExpbiB3cm90ZToKPiA+ID4gPiA+IEdJVCByZXBvIGZvciB2MTk6IGh0dHBzOi8vZ2l0aHVi
LmNvbS9sY3AvZ3J1YjIvdHJlZS90cG0yLXVubG9jay12MTkKPiA+ID4gPiA+IAo+ID4gPiA+ID4g
VGhpcyBwYXRjaCBzZXJpZXMgaXMgYmFzZWQgb24gIkF1dG9tYXRpYyBUUE0gRGlzayBVbmxvY2si
KCoxKSBwb3N0ZWQgYnkKPiA+ID4gPiA+IEhlcm5hbiBHYXR0YSB0byBpbnRyb2R1Y2UgdGhlIGtl
eSBwcm90ZWN0b3IgZnJhbWV3b3JrIGFuZCBUUE0yIHN0YWNrCj4gPiA+ID4gPiB0byBHUlVCMiwg
YW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMgdG8KPiA+
ID4gPiA+IGltcGxlbWVudCBmdWxsIGRpc2sgZW5jcnlwdGlvbi4KPiA+ID4gPiA+IAo+ID4gPiA+
ID4gVG8gc3VwcG9ydCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCgqMiksIHBhdGNoIDF+Nyw5LTE2
IGFyZSBncmFiYmVkIGZyb20KPiA+ID4gPiA+IERhbmllbCBBeHRlbnMncyAiYXBwZW5kZWQgc2ln
bmF0dXJlIHNlY3VyZSBib290IHN1cHBvcnQiICgqMykgdG8gaW1wb3J0Cj4gPiA+ID4gPiBsaWJ0
YXNuMSBpbnRvIGdydWIyLiBCZXNpZGVzLCB0aGUgbGlidGFzbjEgdmVyc2lvbiBpcyB1cGdyYWRl
ZCB0bwo+ID4gPiA+ID4gNC4xOS4wIGluc3RlYWQgb2YgNC4xNi4wIGluIHRoZSBvcmlnaW5hbCBw
YXRjaC4KPiA+ID4gPiAKPiA+ID4gPiAKPiA+ID4gPiBJIHdhcyBnb2luZyB0byB0cnkgaXQgb3V0
IG5vdyAob24gYSBwcGM2NCBtYWNoaW5lKSBidXQgZmFpbCB0byBjb25maWd1cmUgaXQuCj4gPiA+
ID4gVGhlIGNvbmZpZ3VyZSBhbmQgYnVpbGQgd29yayBvbiB0aXAgb2YgbWFzdGVyLgo+ID4gPiA+
IAo+ID4gPiA+ID4gZ2l0IGNsZWFuIC14ZGYgOyAuL2Jvb3RzdHJhcCAmJiAuL2NvbmZpZ3VyZSAt
LXByZWZpeD0vdXNyCj4gPiA+ID4gWy4uLl0KPiA+ID4gPiBVc2luZyBweXRob24zLi4uCj4gPiA+
ID4gSW1wb3J0aW5nIHVuaWNvZGUuLi4KPiA+ID4gPiBJbXBvcnRpbmcgbGliZ2NyeXB0Li4uCj4g
PiA+ID4gSW1wb3J0aW5nIGxpYnRhc24xLi4uCj4gPiA+ID4gY3A6IGNhbm5vdCBzdGF0ICdncnVi
LWNvcmUvbGliL2xpYnRhc24xL2xpYi8qLltjaF0nOiBObyBzdWNoIGZpbGUgb3IKPiA+ID4gPiBk
aXJlY3RvcnkKPiA+ID4gVGhhdCdzIHdlaXJkLiBUaGUgc2Vjb25kIHBhdGNoLCAibGlidGFzbjE6
IGltcG9ydCBsaWJ0YXNuMS00LjE5LjAiLAo+ID4gPiBpbXBvcnRzIHRoZSBsaWJ0YXNuMSBmaWxl
cyBpbnRvIGdydWItY29yZS9saWIvbGlidGFzbjEvLCBhbmQgdGhvc2UKPiA+ID4gc291cmNlIGZp
bGVzIGFyZSBzdXBwb3NlZCB0byBleGlzdCB3aGVuIGFwcGx5aW5nIHRoZSBwYXRjaCBtZW50aW9u
ZWQKPiA+ID4gYmVsb3cuCj4gPiA+IAo+ID4gPiBJJ2xsIGRvIGEgdGhvcm91Z2ggY2hlY2sgZm9y
IHRoYXQuLi4KPiA+ID4gCj4gPiBJIHN1Y2Nlc3NmdWxseSBidWlsdCB0aGUgcGF0Y2hlcyBvbiBh
IGZyZXNobHktY2xvbmVkIGdydWIgZ2l0IHJlcG8uCj4gPiBTaW5jZSB5b3UgbWVudGlvbmVkIHBw
YzY0LCBJIHdvbmRlciBpZiBpdCdzIGNhdXNlZCBieSB0aGUgY29uZmxpY3RzIHdpdGgKPiA+IHRo
ZSBQb3dlclBDIFNlY3VyZSBCb290IHBhdGNoZXM/Cj4gCj4gSSB0b29rIHlvdXIgc2VyaWVzIGZy
b20gdGhlIG1haWxpbmcgbGlzdCB3aXRoIHRoZSBiNCB0b29sLiBGb3Igc29tZSByZWFzb24KPiAw
Mi8zMyBpcyBtaXNzaW5nIHRoZXJlLCBtYXliZSBiZWNhdXNlIGl0IGlzIHRvbyBiaWcuCj4gCj4g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC8yMDI0MDkxNjAzMzU0My5nemZ0dXJl
NXE0bGp1dzRiQEdhcnlMYXB0b3AvVC8jdAo+IAo+IEkgY2hlY2tlZCBvdXQgeW91ciByZXBvIGJy
YW5jaCBhbmQgdGhlcmUgSSBjYW4gY29uZmlndXJlIGJ1dCB0aGVuIHJ1biBpbnRvCj4gdGhpcyBp
c3N1ZSBoZXJlOgo+IAo+IHRlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jOiBJbiBmdW5j
dGlvbiDigJh0ZXN0X292ZXJmbG934oCZOgo+IHRlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxv
dy5jOjQ4OjUwOiBlcnJvcjogbGVmdCBzaGlmdCBvZiBuZWdhdGl2ZSB2YWx1ZQo+IFstV2Vycm9y
PXNoaWZ0LW5lZ2F0aXZlLXZhbHVlXQo+ICAgIDQ4IHwgICAgICAgdW5zaWduZWQgbG9uZyBudW0g
PSAoKGxvbmcpIEdSVUJfVUlOVF9NQVgpIDw8IDI7Cj4gICAgICAgfCAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXn4KPiBjYzE6IGFsbCB3YXJuaW5ncyBi
ZWluZyB0cmVhdGVkIGFzIGVycm9ycwo+IAo+IEl0J3MgdGhlIGNhc3QgdG8gJ2xvbmcnIHRoYXQg
dGhpcyBnY2MgY29tcGxhaW5zIGFib3V0LiBJZiBJIHJlbW92ZSB0aGUgY2FzdAo+IHRoZW4gaXQg
d29ya3MuCj4gCkhtbSB0aGUgY2FzdCBpcyBhY3R1YWxseSBpbmhlcml0ZWQgZnJvbSB0aGUgb3Jp
Z2luYWwgdGVzdCBmcm9tCmxpYnRhc24xLCBhbmQgbXkgcGF0Y2gganVzdCByZXBsYWNlcyBVSU5U
X01BWCB3aXRoIEdSVUJfVUlOVF9NQVguCgpUaGUgb3JpZ2luYWwgcGF0Y2ggZnJvbSBEYW5pZWwg
QXh0ZW5zIHJlcGxhY2VzIHRoZSBpZiBzdGF0ZW1lbnQgd2l0aAonI2lmJzoKCi0gIGlmIChMT05H
X01BWCA+IElOVF9NQVgpCisjaWYgKEdSVUJfTE9OR19NQVggPiBHUlVCX0lOVF9NQVgpCisgICAg
IHsKKy0gICAgICB1bnNpZ25lZCBsb25nIG51bSA9ICgobG9uZykgVUlOVF9NQVgpIDw8IDI7Cisr
ICAgICAgdW5zaWduZWQgbG9uZyBudW0gPSAoKGxvbmcpIEdSVUJfVUlOVF9NQVgpIDw8IDI7Ci4u
LgorICAgICB9CisrI2VuZGlmCgpNYXliZSBJIHNob3VsZCByZXN0b3JlIHRoYXQgcGFydCB0byBh
dm9pZCB0aGUgY2FzdCBlcnJvciBpbiBzb21lCmFyY2hpdGVjdHVyZXMuCgpHYXJ5IExpbgoKPiAk
IGdjYyAtLXZlcnNpb24KPiBnY2MgKFVidW50dSA5LjQuMC0xdWJ1bnR1MX4yMC4wNC4yKSA5LjQu
MAo+IENvcHlyaWdodCAoQykgMjAxOSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KPiBU
aGlzIGlzIGZyZWUgc29mdHdhcmU7IHNlZSB0aGUgc291cmNlIGZvciBjb3B5aW5nIGNvbmRpdGlv
bnMuICBUaGVyZSBpcyBOTwo+IHdhcnJhbnR5OyBub3QgZXZlbiBmb3IgTUVSQ0hBTlRBQklMSVRZ
IG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLgo+IAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
