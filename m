Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3ABACC25B76
	for <grub-devel@archiver.kernel.org>; Tue, 11 Jun 2024 07:11:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGvez-00054s-UM; Tue, 11 Jun 2024 03:11:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sGvew-00054T-Lb
 for grub-devel@gnu.org; Tue, 11 Jun 2024 03:11:10 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sGveq-0005I4-SD
 for grub-devel@gnu.org; Tue, 11 Jun 2024 03:11:07 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2ebeefb9b56so8771891fa.0
 for <grub-devel@gnu.org>; Tue, 11 Jun 2024 00:11:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718089861; x=1718694661; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=gQONb5nddgOhmNHstyFvjSVL5IKC0ZxxCXEKsMjYWro=;
 b=VzSlquBxR1yfwftR194MW5zEIJ4ckZdfoGcMhqtojJ+diANrXMb8E6mujmAeRNjflN
 6bCqIPCjr47jk3jyXTYfcBbftwhfnpzRVHbeIh6hcs/T+Qquh8bGFgOzzv8qCV29aMXY
 Tl/5UI0dF+0r+OaEq0l04YcGJr0VPxtcevMum7YGQbMmRmsftiWnkwXZYZVI1s8/2HHP
 pbMhR+om3ISJ53sVUnpSMhX3bZsLtln5JUajU7x6XwH7tY7VKuH2sE6RrfWVdAihdhL3
 cnSOX9tU1oUqdkG4wYnMK0vdiTECTHX2/tFcpBLNHtWwFvvpuSlsNBPDbLXSLdhrIkOW
 20Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718089861; x=1718694661;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gQONb5nddgOhmNHstyFvjSVL5IKC0ZxxCXEKsMjYWro=;
 b=rcrilvtvMqL/3i/7ayTiSoXR/4sR6K5QsUQoQu4Jd3U3Ma2RtGnIfyRmy5FnMuAdtt
 IjARhSlLix53WGea4dcstddakqHRIRd5MLd7i1zYB4LdnMX9vyITPlR/yTwIbSwT7F1D
 djTAD4ugVOkk+yhMsZ7vPu6pnhW1XuXX8q4vMhO2vzhubSU+Mf95ipor0oqZLZp8wMcv
 YnessFHogWfZNgs4h2pM4If4+y7Di07+ZPzB/Ovy/IPOPAus5wT9zp570Nu97EPUXBNw
 xVRB95502e98ibdFnq2kXAZ4i1IxiBWQhq+91NWYKeGlky7qharuAQfSb5kyf6a+Wcwp
 EMGg==
X-Gm-Message-State: AOJu0YzCuYMMVR6RY0M6gReMioZYsuG2n6rSB991/tVTmVVbXemHchob
 T6l0BxS0mp2kYDTplBqeDB+g96bqEHwDixhG2hwMNCiT0iLX/86KWc/6yyHE8Jo=
X-Google-Smtp-Source: AGHT+IHvWdMDdD2E3DSlZ9vuWOnz8GDlqISOqrBdFTGnC4SQjzyZejw3G4xnBNgo2kDB5XlDIWr20w==
X-Received: by 2002:a2e:b615:0:b0:2eb:d77a:850c with SMTP id
 38308e7fff4ca-2ebd77a88b7mr63812951fa.4.1718089861505; 
 Tue, 11 Jun 2024 00:11:01 -0700 (PDT)
Received: from GaryLaptop (111-240-133-243.dynamic-ip.hinet.net.
 [111.240.133.243]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-703fd394e95sm8206489b3a.56.2024.06.11.00.10.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 11 Jun 2024 00:11:00 -0700 (PDT)
Date: Tue, 11 Jun 2024 15:10:56 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v16 03/20] libtasn1: disable code not needed in grub
Message-ID: <20240611071056.sicgcjp55b4znvot@GaryLaptop>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-4-glin@suse.com>
 <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
 <20240607030731.6uhmo37emosamrro@GaryLaptop>
 <ZmMV3iX3UsG9AD3o@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZmMV3iX3UsG9AD3o@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::236;
 envelope-from=glin@suse.com; helo=mail-lj1-x236.google.com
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

T24gRnJpLCBKdW4gMDcsIDIwMjQgYXQgMDQ6MTQ6NTRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDA3LCAyMDI0IGF0IDExOjA3OjMxQU0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gT24gV2VkLCBKdW4gMDUsIDIwMjQgYXQgMDU6MTg6MzJQTSArMDIwMCwgRGFu
aWVsIEtpcGVyIHdyb3RlOgo+ID4gPiBPbiBXZWQsIE1heSAxNSwgMjAyNCBhdCAwMTowNjo1NVBN
ICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiA+ID4gPiBGcm9tOiBEYW5pZWwgQXh0ZW5zIDxkamFA
YXh0ZW5zLm5ldD4KPiA+ID4gPgo+ID4gPiA+IFdlIGRvbid0IGV4cGVjdCB0byBiZSBhYmxlIHRv
IHdyaXRlIEFTTi4xLCBvbmx5IHJlYWQgaXQsCj4gPiA+ID4gc28gd2UgY2FuIGRpc2FibGUgc29t
ZSBjb2RlLgo+ID4gPiA+Cj4gPiA+ID4gRG8gdGhhdCB3aXRoICNpZiAwLyNlbmRpZiwgcmF0aGVy
IHRoYW4gZGVsZXRpb24uIFRoaXMgbWVhbnMKPiA+ID4gPiB0aGF0IHRoZSBkaWZmZXJlbmNlIGJl
dHdlZW4gdXBzdHJlYW0gYW5kIGdydWIgaXMgc21hbGxlciwKPiA+ID4gPiB3aGljaCBzaG91bGQg
bWFrZSB1cGRhdGluZyBsaWJ0YXNuMSBlYXNpZXIgaW4gdGhlIGZ1dHVyZS4KPiA+ID4gPgo+ID4g
PiA+IFdpdGggdGhlc2UgZXhjbHVzaW9ucyB3ZSBhbHNvIGF2b2lkIHRoZSBuZWVkIGZvciBtaW5t
YXguaCwKPiA+ID4gPiB3aGljaCBpcyBjb252ZW5pZW50IGJlY2F1c2UgaXQgbWVhbnMgd2UgZG9u
J3QgaGF2ZSB0bwo+ID4gPiA+IGltcG9ydCBpdCBmcm9tIGdudWxpYi4KPiA+ID4KPiA+ID4gVGhp
cyBhbmQgdHdvIGZvbGxvd2luZyBwYXRjaGVzIHNob3VsZCBiZSBwdXQgaW4gc2VwYXJhdGUgZmls
ZXMgaW4gdGhlCj4gPiA+IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcyBkaXJlY3Rvcnku
IFRoZSBnbnVsaWIgaXMgZ29vZCBleGFtcGxlCj4gPiA+IGhvdyBpdCBzaG91bGQgYmUgZG9uZS4K
PiA+ID4KPiA+IFRob3NlIHBhdGNoZXMgYXJlIGFkZGVkIHRvIGxpYnRhc24xLXBhdGNoZXMgaW4g
YW5vdGhlciBwYXRjaCB3aXRoIHRoZQo+ID4gdGl0bGUgImxpYnRhc24xOiBBZGQgdGhlIGRvY3Vt
ZW50YXRpb24iIHdoaWNoIG1lbnRpb25zIGhvdyBsaWJ0YXNuMSBpcwo+ID4gdXBkYXRlZC4KPiAK
PiBPSywgdGhlbiB1c2UgdGhlbSBhcyBnbnVsaWIgZG9lcy4gT2YgY291cnNlIGFkZCB0aGUgcGF0
Y2hlcyBvbmUgYnkgb25lCj4gdG8gdGhlIEdSVUIgc291cmNlIGNvZGUuCj4gCkRvZXMgaXQgbWVh
biB0aGF0IEkgc2hvdWxkIHVzZSBib290c3RyYXAgdG8gY2hlY2sgb3V0IGxpYnRhc24xIGFuZCB0
aGVuCmFwcGx5IHRoZSBwYXRjaGVzPwoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
