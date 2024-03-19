Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F482C54E60
	for <grub-devel@archiver.kernel.org>; Tue, 19 Mar 2024 13:19:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmZMQ-0003Wi-FL; Tue, 19 Mar 2024 09:18:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rmZMO-0003WI-2v
 for grub-devel@gnu.org; Tue, 19 Mar 2024 09:18:32 -0400
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rmZML-0007FR-EM
 for grub-devel@gnu.org; Tue, 19 Mar 2024 09:18:31 -0400
Received: by mail-qv1-xf2d.google.com with SMTP id
 6a1803df08f44-6962a97752eso9119636d6.2
 for <grub-devel@gnu.org>; Tue, 19 Mar 2024 06:18:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710854308; x=1711459108; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=eEZL8Wp7PtGZZCztHBKQg2DIByzevBllOdV4RD3XbXA=;
 b=j/I/wA8if5gy30B84ofxSgx2xBbETuuapw9zWiHFt1SmxDJsf2ZxoTKJN6CP5Cbi59
 PaEvnQlrVjdHKpe5aSokqAvvJH4r2krJe/36bGORkhxmMSWEGUO63i0c9J7SDmlkc/pG
 hVHo+LQDRX1s7IG7dHEuNAnhI3/VCHVQwmpL4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710854308; x=1711459108;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eEZL8Wp7PtGZZCztHBKQg2DIByzevBllOdV4RD3XbXA=;
 b=EPjrd7qsFhRC+czFHdIZJ5filQDeUPo51rl69mQQSIl2c3ELfo/lYm/zJjMp9hsVOX
 b9lpxBJN641azkCuqXMarzZMIpV4Kg7XByLTTh5k0V1w7VbdBJ79NyZ4d8T3Xa7PzcpL
 W9F37AldH5xw9lXQsHPPxZ7nSzFSCtk83IPJ8h4B5sTjf0VA+A8QeEOFyIH1XSlkqJ/3
 /HWGnGYNmUaUTNsDoUH3zolkbkyHFXp9XAWvIdSKBrgovmSRmIfYXeVxnQWEM9YHlrlq
 /LlVOqgFNHpYctWDdasiXTWpN6bB1V0yBh462AkFxANeo+mf6OpQhQv5uL1TyTNdJpCh
 0m1g==
X-Gm-Message-State: AOJu0Yy5IQtrVSfoJyD3czVWBF6V41QUkE/Nfd3sl98mXz8KZX34Jm9E
 HfFIK0wiknqImZfCQVwH2jwzhMYptObrHhu8EPwZ7PW5f0P0vQP9B4WRYojnTRE=
X-Google-Smtp-Source: AGHT+IHSRYQ/BxWWIyxOaaI9zA/WImLgEQdIFCzGFXrRn7xOf6XttcNfvOdEZOc/Xl3c1FD9rTWCdg==
X-Received: by 2002:ad4:58a4:0:b0:691:698e:9299 with SMTP id
 ea4-20020ad458a4000000b00691698e9299mr1938874qvb.61.1710854307946; 
 Tue, 19 Mar 2024 06:18:27 -0700 (PDT)
Received: from localhost ([85.31.135.62]) by smtp.gmail.com with ESMTPSA id
 cz8-20020a056214088800b00691663dbd4csm5984370qvb.78.2024.03.19.06.18.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Mar 2024 06:18:27 -0700 (PDT)
Date: Tue, 19 Mar 2024 14:18:25 +0100
To: Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
Message-ID: <ZfmQf03uKe5DW0L-@macbook>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240313150748.791236-2-ross.lagerwall@citrix.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=roger.pau@cloud.com; helo=mail-qv1-xf2d.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.422,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: =?utf-8?q?Roger_Pau_Monn=C3=A9_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>, grub-devel@gnu.org,
 xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXIgMTMsIDIwMjQgYXQgMDM6MDc6NDJQTSArMDAwMCwgUm9zcyBMYWdlcndhbGwg
d3JvdGU6Cj4gQ3VycmVudGx5LCBtdWx0aWJvb3QyLWNvbXBhdGlibGUgYm9vdGxvYWRlcnMgY2Fu
IGxvYWQgRUxGIGJpbmFyaWVzIGFuZAo+IGEub3V0IGJpbmFyaWVzLiBUaGUgcHJlc2VuY2Ugb2Yg
dGhlIGFkZHJlc3MgaGVhZGVyIHRhZyBkZXRlcm1pbmVzCj4gaG93IHRoZSBib290bG9hZGVyIHRy
aWVzIHRvIGludGVycHJldCB0aGUgYmluYXJ5IChhLm91dCBpZiB0aGUgYWRkcmVzcwo+IHRhZyBp
cyBwcmVzZW50IGVsc2UgRUxGKS4KPiAKPiBBZGQgYSBuZXcgbG9hZCB0eXBlIGhlYWRlciB0YWcg
dGhhdCBleHBsaWNpdGx5IHN0YXRlcyB0aGUgdHlwZSBvZiB0aGUKPiBiaW5hcnkuIEJvb3Rsb2Fk
ZXJzIHNob3VsZCB1c2UgdGhlIGJpbmFyeSB0eXBlIHNwZWNpZmllZCBpbiB0aGUgbG9hZAo+IHR5
cGUgdGFnLiBJZiB0aGUgbG9hZCB0eXBlIHRhZyBpcyBub3QgcHJlc2VudCwgdGhlIGJvb3Rsb2Fk
ZXIgc2hvdWxkCj4gZmFsbCBiYWNrIHRvIHRoZSBwcmV2aW91cyBoZXVyaXN0aWNzLgo+IAo+IElu
IGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9hZCB0eXBlcywgc3Bl
Y2lmeSBhIG5ldwo+IG9wdGlvbmFsIFBFIGJpbmFyeSBsb2FkIHR5cGUuIFRoaXMgbmV3IHR5cGUg
aXMgYSB1c2VmdWwgYWRkaXRpb24gc2luY2UKPiBQRSBiaW5hcmllcyBjYW4gYmUgc2lnbmVkIGFu
ZCB2ZXJpZmllZCAoaS5lLiB1c2VkIHdpdGggU2VjdXJlIEJvb3QpLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IFJvc3MgTGFnZXJ3YWxsIDxyb3NzLmxhZ2Vyd2FsbEBjaXRyaXguY29tPgo+IC0tLQo+ICBk
b2MvbXVsdGlib290LnRleGkgfCAzOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0KPiAgZG9jL211bHRpYm9vdDIuaCAgIHwgMTMgKysrKysrKysrKysrKwo+ICAyIGZpbGVz
IGNoYW5nZWQsIDQ3IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdp
dCBhL2RvYy9tdWx0aWJvb3QudGV4aSBiL2RvYy9tdWx0aWJvb3QudGV4aQo+IGluZGV4IGRmOGEw
ZDA1NmU3Ni4uZDEyNzE5Yzc0NGViIDEwMDY0NAo+IC0tLSBhL2RvYy9tdWx0aWJvb3QudGV4aQo+
ICsrKyBiL2RvYy9tdWx0aWJvb3QudGV4aQo+IEBAIC01MTEsMTEgKzUxMSwxMiBAQCBhc3N1bWVz
IHRoYXQgbm8gYnNzIHNlZ21lbnQgaXMgcHJlc2VudC4KPiAgCj4gIE5vdGU6IFRoaXMgaW5mb3Jt
YXRpb24gZG9lcyBub3QgbmVlZCB0byBiZSBwcm92aWRlZCBpZiB0aGUga2VybmVsIGltYWdlCj4g
IGlzIGluIEBzY3tlbGZ9IGZvcm1hdCwgYnV0IGl0IG11c3QgYmUgcHJvdmlkZWQgaWYgdGhlIGlt
YWdlIGlzIGluIGEub3V0Cj4gLWZvcm1hdCBvciBpbiBzb21lIG90aGVyIGZvcm1hdC4gV2hlbiB0
aGUgYWRkcmVzcyB0YWcgaXMgcHJlc2VudCBpdCBtdXN0Cj4gLWJlIHVzZWQgaW4gb3JkZXIgdG8g
bG9hZCB0aGUgaW1hZ2UsIHJlZ2FyZGxlc3Mgb2Ygd2hldGhlciBhbiBAc2N7ZWxmfQo+IC1oZWFk
ZXIgaXMgYWxzbyBwcmVzZW50LiBDb21wbGlhbnQgYm9vdCBsb2FkZXJzIG11c3QgYmUgYWJsZSB0
byBsb2FkCj4gLWltYWdlcyB0aGF0IGFyZSBlaXRoZXIgaW4gQHNje2VsZn0gZm9ybWF0IG9yIGNv
bnRhaW4gdGhlIGFkZHJlc3MgdGFnCj4gLWVtYmVkZGVkIGluIHRoZSBNdWx0aWJvb3QyIGhlYWRl
ci4KPiArZm9ybWF0IG9yIGluIHNvbWUgb3RoZXIgZm9ybWF0LiBJZiB0aGUgbG9hZCB0eXBlIHRh
ZyBpcyBub3Qgc3BlY2lmaWVkCj4gK2FuZCB0aGUgYWRkcmVzcyB0YWcgaXMgcHJlc2VudCBpdCBt
dXN0IGJlIHVzZWQgaW4gb3JkZXIgdG8gbG9hZCB0aGUKPiAraW1hZ2UsIHJlZ2FyZGxlc3Mgb2Yg
d2hldGhlciBhbiBAc2N7ZWxmfSBoZWFkZXIgaXMgYWxzbyBwcmVzZW50Lgo+ICtDb21wbGlhbnQg
Ym9vdCBsb2FkZXJzIG11c3QgYmUgYWJsZSB0byBsb2FkIGltYWdlcyB0aGF0IGFyZSBlaXRoZXIg
aW4KPiArQHNje2VsZn0gZm9ybWF0IG9yIGNvbnRhaW4gdGhlIGFkZHJlc3MgdGFnIGVtYmVkZGVk
IGluIHRoZSBNdWx0aWJvb3QyCj4gK2hlYWRlci4KPiAgCj4gIEBzdWJzZWN0aW9uIFRoZSBlbnRy
eSBhZGRyZXNzIHRhZyBvZiBNdWx0aWJvb3QyIGhlYWRlcgo+ICAKPiBAQCAtNzMyLDYgKzczMywz
NCBAQCBhbmQgQHNhbXB7Mn0gbWVhbnMgbG9hZCBpbWFnZSBhdCBoaWdoZXN0IHBvc3NpYmxlIGFk
ZHJlc3MgYnV0IG5vdAo+ICBoaWdoZXIgdGhhbiBtYXhfYWRkci4KPiAgQGVuZCB0YWJsZQo+ICAK
PiArQG5vZGUgTG9hZCB0eXBlIHRhZwo+ICtAc3Vic2VjdGlvbiBMb2FkIHR5cGUgdGFnCj4gKwo+
ICtAZXhhbXBsZQo+ICtAZ3JvdXAKPiArICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsKPiAr
dTE2ICAgICB8IHR5cGUgPSAxMSAgICAgICAgIHwKPiArdTE2ICAgICB8IGZsYWdzICAgICAgICAg
ICAgIHwKPiArdTMyICAgICB8IHNpemUgPSAxMiAgICAgICAgIHwKPiArdTMyICAgICB8IGxvYWRf
dHlwZSAgICAgICAgIHwKPiArICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsKPiArQGVuZCBn
cm91cAo+ICtAZW5kIGV4YW1wbGUKPiArCj4gK1RoaXMgdGFnIGluZGljYXRlcyB0aGUgdHlwZSBv
ZiB0aGUgcGF5bG9hZCBhbmQgaG93IHRoZSBib290IGxvYWRlcgo+ICtzaG91bGQgbG9hZCBpdC4K
PiArCj4gK1RoZSBtZWFuaW5nIG9mIGVhY2ggZmllbGQgaXMgYXMgZm9sbG93czoKPiArCj4gK0B0
YWJsZSBAY29kZQo+ICtAaXRlbSBsb2FkX3R5cGUKPiArUmVjb2duaXplZCBsb2FkIHR5cGVzIGFy
ZSBAc2FtcHswfSBmb3IgYWRkcmVzcyAoaS5lLiBsb2FkIGEub3V0IHVzaW5nCj4gK3RoZSBhZGRy
ZXNzIHRhZyksIEBzYW1wezF9IGZvciBFTEYsIGFuZCBAc2FtcHsyfSBmb3IgUEUuIENvbXBsaWFu
dAo+ICtib290bG9hZGVycyBzaG91bGQgaW1wbGVtZW50IHN1cHBvcnQgZm9yIGEub3V0IGFuZCBF
TEYgYXMgYSBtaW5pbXVtLiAgSWYKPiArdGhpcyB0YWcgaXMgbm90IHNwZWNpZmllZCwgdGhlIGJv
b3QgbG9hZGVyIHNob3VsZCBhdHRlbXB0IHRvIGxvYWQgdGhlCj4gK3BheWxvYWQgdXNpbmcgdGhl
IGluZm9ybWF0aW9uIHNwZWNpZmllZCBpbiB0aGUgYWRkcmVzcyB0YWcgaWYgcHJlc2VudCwKPiAr
ZWxzZSBpdCBzaG91bGQgbG9hZCB0aGUgcGF5bG9hZCBhcyBhbiBFTEYgYmluYXJ5LiAgQGVuZCB0
YWJsZQoKSSB3b25kZXIgaWYgaXQgd291bGQgYmUgc2ltcGxlciB0byB1c2UgdGhlIGZvbGxvd2lu
ZyBvcmRlciBpbnN0ZWFkOgoKMS4gQWRkcmVzcyB0YWcKMi4gTG9hZCB0eXBlIHRhZwozLiBFTEYg
aGVhZGVyCgpJdCdzIHBvaW50bGVzcyB0byBhZGQgYSBMb2FkZXIgdHlwZSB0YWcgd2l0aCBsb2Fk
X3R5cGUgPT0gMCwgYXMgdGhhdCdzCmFscmVhZHkgbWFuZGF0ZWQgYnkgdGhlIEFkZHJlc3MgdGFn
LiAgSU9XOiBzaWduYWxpbmcgdGhlIHVzZSBvZiB0aGUKQWRkcmVzcyB0YWcgaGVyZSBpcyBraW5k
IG9mIHBvaW50bGVzcywgaWYgdGhlIGZpZWxkcyBpbiB0aGUgQWRkcmVzcwp0YWcgYXJlIHNldCwg
dGhhdCdzIHRoZSBvbmx5IHNpZ25hbGluZyByZXF1aXJlZCBmb3IgdGhlIGRhdGEgaW4gdGhlCkFk
ZHJlc3MgdGFnIHRvIGJlIHVzZWQuCgpPciBhcmUgd2UgYXR0ZW1wdGluZyB0byBzdXBwb3J0IGlt
YWdlcyB0aGF0IHNldCBBZGRyZXNzIHRhZyBhbmQgTG9hZAp0eXBlIHRhZyAhPSAwIGluIG9yZGVy
IHRvIHVzZSB0aGUgQWRkcmVzcyB0YWcgd2hlbiB0aGUgbG9hZGVyIGRvZXNuJ3QKcmVjb2duaXpl
IHRoZSBMb2FkIHR5cGUgdGFnLCBhbmQgb3RoZXJ3aXNlIHVzZSBhIGRpZmZlcmVudCBmb3JtYXQ/
CgpXb3VsZCBpdCBiZSBzZW5zaWJsZSBmb3IgbXVsdGlib290MiB0byB1c2UgUEUgaW4gcHJlZmVy
ZW5jZSB0byBFTEYgaWYKcHJlc2VudCBvbiB0aGUgaW1hZ2U/ICAod2l0aG91dCByZXF1aXJpbmcg
YW55IHNpZ25hbGluZykuICBJIHdvdWxkCnRoaW5rIHRoaXMgY291bGQgYmUgdHJvdWJsZXNvbWUg
aWYga2VybmVscyBhcmUgc28gZmFyIGV4cGVjdGluZyB0aGUKRUxGIGhlYWRlciB0byBiZSB1c2Vk
IHdpdGggbXVsdGlib290MiwgZXZlbiBpZiB0aGV5IGFsc28gZXhwb3NlIGEgUEUKaGVhZGVyLgoK
VGhhbmtzLCBSb2dlci4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
