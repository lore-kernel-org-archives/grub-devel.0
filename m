Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50F06CAC5B2
	for <grub-devel@archiver.kernel.org>; Wed, 18 Sep 2024 03:06:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sql0h-0002MI-IZ; Tue, 17 Sep 2024 23:05:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sql0g-0002MA-TV
 for grub-devel@gnu.org; Tue, 17 Sep 2024 23:05:42 -0400
Received: from mail-ej1-x642.google.com ([2a00:1450:4864:20::642])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sql0e-00084u-Qb
 for grub-devel@gnu.org; Tue, 17 Sep 2024 23:05:42 -0400
Received: by mail-ej1-x642.google.com with SMTP id
 a640c23a62f3a-a8a7596b7dfso54893666b.0
 for <grub-devel@gnu.org>; Tue, 17 Sep 2024 20:05:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726628736; x=1727233536; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=RzAUx5jz4gNrShZnTiT7EoGEEPdV4nFdSI//MsP6TG0=;
 b=VWadHT03cxLvx9AI83430O11tK8eOYg6JJotgTEX1A7OFWJl5TfNgsfIEtq9euczfS
 L79qqz1GfAm+neGuI+a5bv+YmxzV0HM9Jbvn0s29LfOHh1e1Nii0xjPa3VhKIoSM0iop
 68Ua4BrIasNjHMspwopyCBya/oJ+7VhmgQC6O7p2LIJ6tk3J/csbLZzrvs6UYl6niePY
 wrLRuKXI1JRpIUCN8UQ4ZzKm9SpQLw4mt66PwZP/2Yh9cnQmgITmGTG9m+GRdD978lHL
 GVTSCeoTpGY25WZgikoEChd7Bn28B1aAVwK6ZLrsujaUIonxWMS4YQPjvQvJUoF0Wg4l
 RWVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726628736; x=1727233536;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=RzAUx5jz4gNrShZnTiT7EoGEEPdV4nFdSI//MsP6TG0=;
 b=nzDXNX3YerhsSjEzRC1kFNCt/bnt26xBVmyfDahyFYkPob08yTEnb/vvnWpbm8/M8E
 5io7KXsHLAx+ndUmYnZ+xvAkqGMi9TczS5wbXVXiiqvFXgIIfi51NoByNzuQGcBYiPln
 dFfVgaWDzwesDfIY6ZpBF1a/VC3dYxVqadwjFUaX5PURB93EznT4Ptc/gBagsHpHc/6O
 kYC+Dr8KI8BUO1gMfQTKP7cJb7RYx3RegbuQemOQt4/MwLoVx+7xn4Dl9BJ0kbKUEUax
 xscFq7wECx4pljoQg4aIT1ecX15q7cSOcr0j9g/xlm5Rc0xOwluu89SDci6n9RIZdIOM
 +1jQ==
X-Gm-Message-State: AOJu0YzFn9JkNQlG5nd9ImKD3ehk9gkDEEiMs03zXIev7LExxZQAOQsr
 tMXPYUbxfTIb95qw7ulANjDi4cK1JnQr5GHJz10fNuqGk+o6gVh1G8RRIhyEX80=
X-Google-Smtp-Source: AGHT+IE/3oVEwmbWeF9BGp//cl+Am9JZxDNJ3ZHCi1l4U17o0gEqZWEbI65b1Vkp/jcota3Q5ekzKQ==
X-Received: by 2002:a17:906:4794:b0:a8d:2fdb:b449 with SMTP id
 a640c23a62f3a-a8ffabc2208mr2734652866b.16.1726628735897; 
 Tue, 17 Sep 2024 20:05:35 -0700 (PDT)
Received: from GaryLaptop (111-240-130-156.dynamic-ip.hinet.net.
 [111.240.130.156]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2dd6094a9dcsm273909a91.50.2024.09.17.20.05.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Sep 2024 20:05:35 -0700 (PDT)
Date: Wed, 18 Sep 2024 11:05:29 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20240918030529.6nu6ftomlgkdw7c4@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
 <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
 <20240916033543.gzfture5q4ljuw4b@GaryLaptop>
 <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::642;
 envelope-from=glin@suse.com; helo=mail-ej1-x642.google.com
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
d29ya3MuCj4gClVyZ2gsIHRoZSBjYXN0IGxvb2tzIHdyb25nLiBJJ2xsIHJlbW92ZSB0aGUgY2Fz
dC4KCkdhcnkgTGluCgo+ICQgZ2NjIC0tdmVyc2lvbgo+IGdjYyAoVWJ1bnR1IDkuNC4wLTF1YnVu
dHUxfjIwLjA0LjIpIDkuNC4wCj4gQ29weXJpZ2h0IChDKSAyMDE5IEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgo+IFRoaXMgaXMgZnJlZSBzb2Z0d2FyZTsgc2VlIHRoZSBzb3VyY2UgZm9y
IGNvcHlpbmcgY29uZGl0aW9ucy4gIFRoZXJlIGlzIE5PCj4gd2FycmFudHk7IG5vdCBldmVuIGZv
ciBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuCj4g
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
