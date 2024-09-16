Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CB4FC3ABCB
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 03:36:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sq2Wu-0000pP-CX; Sun, 15 Sep 2024 23:36:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sq2Wo-0000ov-DB
 for grub-devel@gnu.org; Sun, 15 Sep 2024 23:35:55 -0400
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sq2Wm-0005xR-FE
 for grub-devel@gnu.org; Sun, 15 Sep 2024 23:35:54 -0400
Received: by mail-wm1-x343.google.com with SMTP id
 5b1f17b1804b1-42e5e758093so5738395e9.1
 for <grub-devel@gnu.org>; Sun, 15 Sep 2024 20:35:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726457750; x=1727062550; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=1WbjxNZOx36L9k6QjR3QYV9raKROCjJ97FPFRGaXaV0=;
 b=Ltfur7/P/HxLCqRpQWd40h2pWTKjpUTVGTPmnnPaD82kubsqw/JjqJwmjrmqyIPTPA
 01LjoOjJuG2HneunMdjaUaqn99E1PXtPv7Wf2Ipx0WUPW/4ObsSRNEpjNYcUERSrCEhB
 b3w2WKN+VAuW7IUIlibMr3KstFQRI5swzDsm3fEnZWw2zIYxIqNOOHhltgkj3OlGOhci
 SjGd072/rZBM6KjvV9nwi16J7DUB/yjTcCbB8ICTTaVu8k2s7JGWnGWzIBee9nZWeq59
 wDotzQx3jXXleHFKgkTWBXRDmG5rg3N81dKE/fp6eK9AYavAM01vAtJOkQ1jOdBK3Qi4
 JHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726457750; x=1727062550;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1WbjxNZOx36L9k6QjR3QYV9raKROCjJ97FPFRGaXaV0=;
 b=AImdp1Hm6xWaSEUVPjDltw+vnQ0eoEZhPOODlpBHjbqXBqQdnkE5Nl+2KVWnphSSy0
 4RGGHF0VafrV85G3g2iKF3lo+hHQWbmBu05czPz23Vn9lGNHseHAq0iRB9mVAr/iYdDC
 GIz3eHvMinnqK6OWCI9TsOF40ZwP6DrxpF6JUpP0SaldL38vjxe66Em6HKLfud9NSeg7
 NzWjlSSjBeSdyWiSbMVDOXyZXRfBTp7cV7PI03QYvORk/M9B93A/16ZUpG9Xyh+AgktL
 74jdMm8qCSKEXLw7RoGZsajfMo96Om7Hm2c0mRGVvbYnGkOFGjvpghSL1LhgYZs8Zidy
 QUOA==
X-Gm-Message-State: AOJu0YxSVrpeLd/5VWieAYFJGVSf4Sp60+JvsJrQKZUiM+uSv/gcsuRV
 xUddRcLRayJYXK93uzepa8qZN6I2EhnoqP3JGQgY+C79ySjeZSAkhV/HmDqIaFg=
X-Google-Smtp-Source: AGHT+IECvTFSnEOgaEpewlc6Gd7R6PBpTo1YZ9X9qV7OZbzcMwYWfBUkBIMdfaghlR8Is9/SCgUybA==
X-Received: by 2002:a5d:5f88:0:b0:36b:c126:fe6d with SMTP id
 ffacd0b85a97d-378d61e2b70mr5725710f8f.24.1726457749463; 
 Sun, 15 Sep 2024 20:35:49 -0700 (PDT)
Received: from GaryLaptop (111-240-129-159.dynamic-ip.hinet.net.
 [111.240.129.159]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7db4999e8dasm2820514a12.84.2024.09.15.20.35.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 15 Sep 2024 20:35:48 -0700 (PDT)
Date: Mon, 16 Sep 2024 11:35:43 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20240916033543.gzfture5q4ljuw4b@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
 <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
Received-SPF: pass client-ip=2a00:1450:4864:20::343;
 envelope-from=glin@suse.com; helo=mail-wm1-x343.google.com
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

T24gTW9uLCBTZXAgMTYsIDIwMjQgYXQgMTA6MjQ6MDNBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gRnJpLCBTZXAgMTMsIDIwMjQgYXQgMTA6MzI6MzlBTSAtMDQwMCwgU3RlZmFuIEJlcmdl
ciB3cm90ZToKPiA+IAo+ID4gCj4gPiBPbiA5LzYvMjQgNToxMCBBTSwgR2FyeSBMaW4gd3JvdGU6
Cj4gPiA+IEdJVCByZXBvIGZvciB2MTk6IGh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvdHJl
ZS90cG0yLXVubG9jay12MTkKPiA+ID4gCj4gPiA+IFRoaXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2Vk
IG9uICJBdXRvbWF0aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVkIGJ5Cj4gPiA+IEhlcm5h
biBHYXR0YSB0byBpbnRyb2R1Y2UgdGhlIGtleSBwcm90ZWN0b3IgZnJhbWV3b3JrIGFuZCBUUE0y
IHN0YWNrCj4gPiA+IHRvIEdSVUIyLCBhbmQgdGhpcyBjb3VsZCBiZSBhIHVzZWZ1bCBmZWF0dXJl
IGZvciB0aGUgc3lzdGVtcyB0bwo+ID4gPiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVuY3J5cHRpb24u
Cj4gPiA+IAo+ID4gPiBUbyBzdXBwb3J0IFRQTSAyLjAgS2V5IEZpbGUgZm9ybWF0KCoyKSwgcGF0
Y2ggMX43LDktMTYgYXJlIGdyYWJiZWQgZnJvbQo+ID4gPiBEYW5pZWwgQXh0ZW5zJ3MgImFwcGVu
ZGVkIHNpZ25hdHVyZSBzZWN1cmUgYm9vdCBzdXBwb3J0IiAoKjMpIHRvIGltcG9ydAo+ID4gPiBs
aWJ0YXNuMSBpbnRvIGdydWIyLiBCZXNpZGVzLCB0aGUgbGlidGFzbjEgdmVyc2lvbiBpcyB1cGdy
YWRlZCB0bwo+ID4gPiA0LjE5LjAgaW5zdGVhZCBvZiA0LjE2LjAgaW4gdGhlIG9yaWdpbmFsIHBh
dGNoLgo+ID4gCj4gPiAKPiA+IEkgd2FzIGdvaW5nIHRvIHRyeSBpdCBvdXQgbm93IChvbiBhIHBw
YzY0IG1hY2hpbmUpIGJ1dCBmYWlsIHRvIGNvbmZpZ3VyZSBpdC4KPiA+IFRoZSBjb25maWd1cmUg
YW5kIGJ1aWxkIHdvcmsgb24gdGlwIG9mIG1hc3Rlci4KPiA+IAo+ID4gPiBnaXQgY2xlYW4gLXhk
ZiA7IC4vYm9vdHN0cmFwICYmIC4vY29uZmlndXJlIC0tcHJlZml4PS91c3IKPiA+IFsuLi5dCj4g
PiBVc2luZyBweXRob24zLi4uCj4gPiBJbXBvcnRpbmcgdW5pY29kZS4uLgo+ID4gSW1wb3J0aW5n
IGxpYmdjcnlwdC4uLgo+ID4gSW1wb3J0aW5nIGxpYnRhc24xLi4uCj4gPiBjcDogY2Fubm90IHN0
YXQgJ2dydWItY29yZS9saWIvbGlidGFzbjEvbGliLyouW2NoXSc6IE5vIHN1Y2ggZmlsZSBvcgo+
ID4gZGlyZWN0b3J5Cj4gVGhhdCdzIHdlaXJkLiBUaGUgc2Vjb25kIHBhdGNoLCAibGlidGFzbjE6
IGltcG9ydCBsaWJ0YXNuMS00LjE5LjAiLAo+IGltcG9ydHMgdGhlIGxpYnRhc24xIGZpbGVzIGlu
dG8gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS8sIGFuZCB0aG9zZQo+IHNvdXJjZSBmaWxlcyBhcmUg
c3VwcG9zZWQgdG8gZXhpc3Qgd2hlbiBhcHBseWluZyB0aGUgcGF0Y2ggbWVudGlvbmVkCj4gYmVs
b3cuCj4gCj4gSSdsbCBkbyBhIHRob3JvdWdoIGNoZWNrIGZvciB0aGF0Li4uCj4gCkkgc3VjY2Vz
c2Z1bGx5IGJ1aWx0IHRoZSBwYXRjaGVzIG9uIGEgZnJlc2hseS1jbG9uZWQgZ3J1YiBnaXQgcmVw
by4KU2luY2UgeW91IG1lbnRpb25lZCBwcGM2NCwgSSB3b25kZXIgaWYgaXQncyBjYXVzZWQgYnkg
dGhlIGNvbmZsaWN0cyB3aXRoCnRoZSBQb3dlclBDIFNlY3VyZSBCb290IHBhdGNoZXM/CgpHYXJ5
IExpbgoKPiBHYXJ5IExpbgo+IAo+ID4gcnVubmluZzogQVVUT1BPSU5UPXRydWUgTElCVE9PTEla
RT10cnVlIGF1dG9yZWNvbmYgLS12ZXJib3NlIC0taW5zdGFsbAo+ID4gLS1mb3JjZSAtSSBtNCAg
LS1uby1yZWN1cnNpdmUKPiA+IGF1dG9yZWNvbmY6IEVudGVyaW5nIGRpcmVjdG9yeSBgLicKPiA+
IGF1dG9yZWNvbmY6IHJ1bm5pbmc6IHRydWUgLS1mb3JjZQo+ID4gYXV0b3JlY29uZjogcnVubmlu
ZzogYWNsb2NhbCAtSSBtNCAtLWZvcmNlIC1JIG00Cj4gPiBhdXRvcmVjb25mOiBjb25maWd1cmUu
YWM6IHRyYWNpbmcKPiA+IGF1dG9yZWNvbmY6IGNvbmZpZ3VyZS5hYzogbm90IHVzaW5nIExpYnRv
b2wKPiA+IGF1dG9yZWNvbmY6IHJ1bm5pbmc6IC91c3IvYmluL2F1dG9jb25mIC0taW5jbHVkZT1t
NCAtLWZvcmNlCj4gPiBhdXRvcmVjb25mOiBydW5uaW5nOiAvdXNyL2Jpbi9hdXRvaGVhZGVyIC0t
aW5jbHVkZT1tNCAtLWZvcmNlCj4gPiBhdXRvcmVjb25mOiBydW5uaW5nOiBhdXRvbWFrZSAtLWFk
ZC1taXNzaW5nIC0tY29weSAtLWZvcmNlLW1pc3NpbmcKPiA+IGNvbmZpZ3VyZS5hYzo1MDogaW5z
dGFsbGluZyAnYnVpbGQtYXV4L2NvbmZpZy5ndWVzcycKPiA+IGNvbmZpZ3VyZS5hYzo1MDogaW5z
dGFsbGluZyAnYnVpbGQtYXV4L2NvbmZpZy5zdWInCj4gPiBjb25maWd1cmUuYWM6NTY6IGluc3Rh
bGxpbmcgJ2J1aWxkLWF1eC9pbnN0YWxsLXNoJwo+ID4gY29uZmlndXJlLmFjOjU2OiBpbnN0YWxs
aW5nICdidWlsZC1hdXgvbWlzc2luZycKPiA+IGF1dG9tYWtlOiBlcnJvcjogY2Fubm90IG9wZW4g
PCBNYWtlZmlsZS51dGlsLmFtOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5Cj4gPiBhdXRvcmVj
b25mOiBhdXRvbWFrZSBmYWlsZWQgd2l0aCBleGl0IHN0YXR1czogMQo+ID4gLi9ib290c3RyYXA6
IGF1dG9yZWNvbmYgZmFpbGVkCj4gPiAKPiA+IAo+ID4gCj4gPiBCaXNlY3RpbmcgdGhlIHNlcmll
cyBvZiBwYXRjaGVzIHdpdGggdGhlIGFib3ZlIGNvbW1hbmQgbGluZSBydW4gYXQgZWFjaCBzdGVw
Cj4gPiBsZWFkcyB0bzoKPiA+IAo+ID4gNzBmZmYxZjBkMDRmNTc2OTIxNjE5ZmRkYWYwNjZkMWYy
YzczMjU1YyBpcyB0aGUgZmlyc3QgYmFkIGNvbW1pdAo+ID4gY29tbWl0IDcwZmZmMWYwZDA0ZjU3
NjkyMTYxOWZkZGFmMDY2ZDFmMmM3MzI1NWMKPiA+IEF1dGhvcjogRGFuaWVsIEF4dGVucyA8ZGph
QGF4dGVucy5uZXQ+Cj4gPiBEYXRlOiAgIEZyaSBTZXAgNiAxNzoxMTowNyAyMDI0ICswODAwCj4g
PiAKPiA+ICAgICBsaWJ0YXNuMTogY29tcGlsZSBpbnRvIGFzbjEgbW9kdWxlCj4gPiAKPiA+ICAg
ICBDcmVhdGUgYSB3cmFwcGVyIGZpbGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNl
Lgo+ID4gICAgIFNldCB1cCB0aGUgbWFrZWZpbGUgc28gaXQgaXMgYnVpbHQuCj4gPiAKPiA+ICAg
ICBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiA+ICAgICBT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+ICAgICBSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiA+IAo+ID4gIGF1dG9n
ZW4uc2ggICAgICAgICAgICAgICAgICAgICAgICAgfCAxOSArKysrKysrKysrKysrKysrKysrCj4g
PiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysr
Kwo+ID4gIGdydWItY29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMgfCAyNyArKysrKysrKysr
KysrKysrKysrKysrKysrKysKPiA+ICAzIGZpbGVzIGNoYW5nZWQsIDYxIGluc2VydGlvbnMoKykK
PiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAu
Ywo+ID4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
