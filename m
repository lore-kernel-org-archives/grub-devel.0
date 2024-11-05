Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6AAA2D1CA0E
	for <grub-devel@archiver.kernel.org>; Tue,  5 Nov 2024 02:59:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t89mX-0002AA-Hn; Mon, 04 Nov 2024 21:59:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t89mV-0002A0-9O
 for grub-devel@gnu.org; Mon, 04 Nov 2024 21:58:59 -0500
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t89mS-00052p-Su
 for grub-devel@gnu.org; Mon, 04 Nov 2024 21:58:59 -0500
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-539fb49c64aso6838567e87.0
 for <grub-devel@gnu.org>; Mon, 04 Nov 2024 18:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730775534; x=1731380334; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=hEUv6gvfgz15RPcxyEfL9LsbOC3L9qEB7N9LVUrujos=;
 b=KebzO6KH1f8OmIIO4QWRlWTI/JxqgSa273laRI1Y74kz9sgGLKeVilMzsuD92x40Yp
 ifMH7XXKUF8Fz2ckgohC/Nxm/GdSZGFW7/jr35EWmiLEZZL12CcPU2COq3tcX3ulF9gR
 xWaqtaKkGjsVSU6PbYnxkC4Fc6HR4pJm1uogF90er8pTt1rVx40Y8+joV1iqaMPzCPT4
 CzZw9koz4psVDNnMPeRIUMf43IQdw5SYS+JmF0xGHMy+S3CPbc+JJScNcTQ+Zok6UBpQ
 fgAIyoOu4HIt93EiYurqnaVwuewln3sV+NbzD99/eqUgLlkJy73jegNH3mHiwxcZ4Myz
 qbgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730775534; x=1731380334;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hEUv6gvfgz15RPcxyEfL9LsbOC3L9qEB7N9LVUrujos=;
 b=ohAiTDNg+BzzqrYSXnWg0cIeLyVBm+4LexFsXHKAMhCcu9ilnMolwVomYt35J7tG3Y
 2d4yS4bFGXmLU3Z9KPR488eKlwbdNMLDmLcJmBlqof3qrYaKpQIhEzJqleUMGPbo/4vc
 V8NVC1Tp5KkKtbpNEOsTyUw49KQvrKlRJ+yl5GRm1SblolY21vfcKbX5iGfTWszE/LPh
 ECePxpdbPDaBMXti2VtsXSfGex4s+LHtNGmVWHy28oRx8EsZVXQXyWoUllEaamyKc9I4
 uWyARkM4pCx73IHk9ExuiiP4KAzJAGgcWKdGQoqvTEasjvjVl5sAA63q1VSkzWKN0eIM
 +HTg==
X-Gm-Message-State: AOJu0Yx2Akz+bQiTfLXWFYnFYralsLobqMJsPqbk6J2+hp0t/FOjyLbC
 RcjTI/+onpaifPvkRsDEJZbbFfsCUllD7yaqB/+RMyoFtFSf8LE90S/mI8ppMKU=
X-Google-Smtp-Source: AGHT+IHM1tX6uIHaPqnu0Gh47x26IOe56X98H8WimKob4y+d69Noc/AlJ8p/BUGun+nZ1+p4IzgF1A==
X-Received: by 2002:a05:6512:2351:b0:536:54ff:51c8 with SMTP id
 2adb3069b0e04-53d65de4d48mr9785282e87.17.1730775533832; 
 Mon, 04 Nov 2024 18:58:53 -0800 (PST)
Received: from GaryLaptop (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-211056edc7csm68058675ad.36.2024.11.04.18.58.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Nov 2024 18:58:53 -0800 (PST)
Date: Tue, 5 Nov 2024 10:58:47 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v21 21/33] tss2: Add TPM2 types and Marshal/Unmarshal
 functions
Message-ID: <mjv2dy5yn3z3z2hcp55axt65wz3mqt4ygoml7b7fin62y4mvan@dcpgsk4yvrwi>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-22-glin@suse.com>
 <5935e470-6983-4f09-8c3a-921e3cdf25c0@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5935e470-6983-4f09-8c3a-921e3cdf25c0@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=glin@suse.com; helo=mail-lf1-x12a.google.com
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

T24gTW9uLCBOb3YgMDQsIDIwMjQgYXQgMDE6MjA6NDVQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiAxMS80LzI0IDI6MzEgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVs
IHdyb3RlOgo+ID4gVGhpcyBjb21taXQgYWRkcyB0aGUgbmVjZXNzYXJ5IFRQTTIgdHlwZXMgYW5k
IHN0cnVjdHMgYXMgdGhlIHByZXBhcmF0aW9uCj4gPiBmb3IgdGhlIFRQTTIgU29mdHdhcmUgU3Rh
Y2sgKFRTUzIpIHN1cHBvcnQuIFRoZSBNYXJzaGFsL1VubWFyc2hhbAo+ID4gZnVuY3Rpb25zIGFy
ZSBhbHNvIGFkZGVkIHRvIGhhbmRsZSB0aGUgZGF0YSBzdHJ1Y3R1cmUgdG8gYmUgc3VibWl0dGVk
IHRvCj4gPiBUUE0yIGNvbW1hbmRzIGFuZCB0byBiZSByZWNlaXZlZCBmcm9tIHRoZSByZXNwb25z
ZS4KPiA+IAo+ID4gQ2M6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiA+
IFNpZ25lZC1vZmYtYnk6IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29t
Pgo+ID4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gPiBSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiA+IC0tLQo+ID4g
ICBncnViLWNvcmUvbGliL3RzczIvdHNzMl9tdS5jICAgICAgfCAxMTc0ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrCj4gPiAgIGdydWItY29yZS9saWIvdHNzMi90c3MyX211LmggICAgICB8
ICAzOTcgKysrKysrKysrKwo+ID4gICBncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgg
fCAgNzk2ICsrKysrKysrKysrKysrKysrKysKPiA+ICAgZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJf
dHlwZXMuaCAgIHwgIDQwNCArKysrKysrKysrCj4gPiAgIDQgZmlsZXMgY2hhbmdlZCwgMjc3MSBp
bnNlcnRpb25zKCspCj4gPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3RzczIv
dHNzMl9tdS5jCj4gPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3RzczIvdHNz
Ml9tdS5oCj4gPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3RzczIvdHNzMl9z
dHJ1Y3RzLmgKPiA+ICAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvdHNzMi90c3My
X3R5cGVzLmgKPiA+IAo+IAo+ID4gKwo+ID4gKy8qIEJ1ZmZlciBTaXplIENvbnN0YW50cyAqLwo+
ID4gKyNkZWZpbmUgVFBNX01BWF9QQ1JTICAgICAgICAgICAgICAgICAgICAgIDMyCj4gCj4gVGhp
cyBzaG91bGQgYmUgMjQgYW5kIGl0IHNlZW1zIHRoYXQgaXQgY2FuIGJlIGNoYW5nZWQgZWFzaWx5
Lgo+IApJdCBpcyBmcm9tIHRwbTItdHNzOgpodHRwczovL2dpdGh1Yi5jb20vdHBtMi1zb2Z0d2Fy
ZS90cG0yLXRzcy9ibG9iL21hc3Rlci9pbmNsdWRlL3RzczIvdHNzMl90cG0yX3R5cGVzLmgjTDI1
CgpJJ20gc3RpbGwgdHJ5aW5nIHRvIGZpbmQgb3V0IHdoZXJlIHRoZSBudW1iZXIgaXMgZnJvbS4K
CkdhcnkgTGluCgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4Lmli
bS5jb20+Cj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
