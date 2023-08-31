Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D219CC83F10
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 09:32:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbe2M-0004me-Px; Thu, 31 Aug 2023 05:32:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qbe2K-0004mL-Jb
 for grub-devel@gnu.org; Thu, 31 Aug 2023 05:32:24 -0400
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qbe2I-0004xo-1N
 for grub-devel@gnu.org; Thu, 31 Aug 2023 05:32:24 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 58964B82171
 for <grub-devel@gnu.org>; Thu, 31 Aug 2023 09:32:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9B1C433C7
 for <grub-devel@gnu.org>; Thu, 31 Aug 2023 09:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1693474338;
 bh=pcnRYJqS00Lgf8labLW9XEY6ygnoXB02LMzhFqd4KjY=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=bijTZq6CrP5rq8yi5J7JTEFXs0ffDakX9SbPgkTT21NVQd8WPD0s01sNzlmHqJw0Q
 Lqn0/7OG0nmcWfgOLmMYoiNITt8MqmyvnfVWvPVLf4V0V1CwTpnBSEFpGCWIEtbUlP
 Py85/vp5HAA3uMFVXLawj0opTUbr6Z1q5TuDU4pljPDvlNU/sQG83tvNzoF8EdoOF2
 a/HhcqqucHLFH547kco5pOYLOBhucjQnTcu4XtpniX6XwmDpQtHNC9kopQw9fS6GpP
 +JmFanq1RpmQIHX4HrReie/odiMHm1Zdr3a6caRVncZV86VLP1sFLoDLC8gerC2Ohc
 KJoLXjs41BXpg==
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-50087d47d4dso1225285e87.1
 for <grub-devel@gnu.org>; Thu, 31 Aug 2023 02:32:18 -0700 (PDT)
X-Gm-Message-State: AOJu0YykuQkfgqe8u+xq/p9XHjLYmvBW2m+cTyqPy63lwltYMBzzSW9F
 /siRpPcmQLkP9aoizldh/4gQWzWT+mpKr+npr84=
X-Google-Smtp-Source: AGHT+IE8GcKDB/W+tUmIfpi3hOUvhE3PPmwG/5+R0SpuuYggkTqdo8EmbxVvnAccnEsOLv9/B8LoYAd/gftXesVB1Ew=
X-Received: by 2002:a19:2d45:0:b0:500:7c2a:30da with SMTP id
 t5-20020a192d45000000b005007c2a30damr3177642lft.60.1693474336119; Thu, 31 Aug
 2023 02:32:16 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <CAMj1kXFujZ16Yg6iWW6o_nDaP8UMWXphOO-on1ZkAywW-1gbFA@mail.gmail.com>
 <20230830143804.yecbqhusro5xu4er@tomti.i.net-space.pl>
 <CAEaD8JN5Go6zM_ZK-3PyD==MOP74HbEUk6t7QJpkky5AorgZ=w@mail.gmail.com>
In-Reply-To: <CAEaD8JN5Go6zM_ZK-3PyD==MOP74HbEUk6t7QJpkky5AorgZ=w@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 31 Aug 2023 11:32:05 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFLpyNRTaNWR+wDQRZd_ppOnaqh03RNdOdw60-xrQUBEg@mail.gmail.com>
Message-ID: <CAMj1kXFLpyNRTaNWR+wDQRZd_ppOnaqh03RNdOdw60-xrQUBEg@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, Oliver Steffen <osteffen@redhat.com>, 
 Laszlo Ersek <lersek@redhat.com>, Frank Scheiner <frank.scheiner@web.de>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCAzMCBBdWcgMjAyMyBhdCAyMTowNywgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVu
a28KPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPgo+Cj4KPiBMZSBtZXIuIDMwIGFvw7t0IDIw
MjMsIDE2OjM4LCBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IGEgw6ljcml0IDoK
Pj4KPj4gT24gV2VkLCBBdWcgMzAsIDIwMjMgYXQgMDQ6MjM6MzZQTSArMDIwMCwgQXJkIEJpZXNo
ZXV2ZWwgd3JvdGU6Cj4+ID4gT24gV2VkLCAzMCBBdWcgMjAyMyBhdCAxNjoxOCwgRGFuaWVsIEtp
cGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPj4gPiA+Cj4+ID4gPiBPbiBGcmksIEF1
ZyAyNSwgMjAyMyBhdCAwNTo1MDo1OEFNIC0wNzAwLCBPbGl2ZXIgU3RlZmZlbiB3cm90ZToKPj4g
PiA+ID4gUXVvdGluZyBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0wOC0xNSAx
ODoxNDoxMSkKPj4gPiA+Cj4+ID4gPiBbLi4uXQo+PiA+ID4KPj4gPiA+ID4gSSBhbSBub3Qgc3Vy
ZSB3aGF0IHRoZSBiZXN0IHdheSBmb3J3YXJkIGlzIG5vdywgYnV0IHdlIGF0IGxlYXN0IGhhdmUg
dGhlCj4+ID4gPiA+IHBhdGNoZXMgZnJvbSBWbGFkaW1pciAodGhhbmtzISkuCj4+ID4gPiA+Cj4+
ID4gPiA+IFBlZHJvLCBBZHJpYW4sIGNvdWxkIHlvdSAtIGlmIHlvdSBnZXQgYSBjaGFuY2UgLSB0
cnkgdGhlbSB3aXRoIGEgNCBieXRlCj4+ID4gPiA+IGFsaWdubWVudCB0b28/Cj4+ID4gPgo+PiA+
ID4gWWVzLCB0aGF0IHdvdWxkIGJlIHBlcmZlY3QuIElmIEl0YW5pdW0gd29ya3MgdGhlbiBJIHN1
Z2dlc3QgdG8gYWxpZ24KPj4gPiA+IEdVSURzIHRvIDQgYnl0ZXMuIFRoaXMgYWxpZ25tZW50IGlz
IHVzZWQgaW4gdGhlIGtlcm5lbCBmb3IgbW9yZSB0aGFuCj4+ID4gPiA0IHllYXJzIGFuZCBpdCBs
b29rcyBub2JvZHkgY29tcGxhaW5zLi4uCj4+ID4gPgo+PiA+ID4gUGVkcm8sIEFkcmlhbiwgY291
bGQgeW91IGNoYW5nZSBHVUlEcyBhbGlnbm1lbnQgaW4gVmxhZGltaXIncyBwYXRjaGVzIHRvCj4+
ID4gPiA0IGFuZCB0ZXN0IHRoZW0gb24gSXRhbml1bT8KPj4gPiA+Cj4+ID4KPj4gPiBOb3RlIHRo
YXQgaXRhbml1bSBpcyBhIDY0LWJpdCBhcmNoaXRlY3R1cmUsIHdoZXJlYXMgdGhlIHBvdGVudGlh
bAo+PiA+IGFsaWdubWVudC9wYWRkaW5nIGlzc3VlIEkgcmFpc2VkIG9ubHkgb2NjdXJzIG9uIDMy
LWJpdCBzeXN0ZW1zLgo+Pgo+PiBZZWFoLCBJIGtub3cuIEJ1dCBJSVJDIHlvdXIgTGludXgga2Vy
bmVsIHBhdGNoIGFsaWducyBHVUlEcyB0byA0IGJ5dGVzCj4+IGV2ZW4gb24gSXRhbml1bS4gU28s
IGhvdyBkb2VzIGl0IHdvcmsgb24gNjQtYml0IGFyY2hpdGVjdHVyZSBhbmQgbm9ib2R5Cj4+IGNv
bXBsYWluZWQgZm9yIG1vcmUgdGhhbiA0IHllYXJzLi4uIEhtbW0uLi4KPgo+Cj4gVW5hbGlnbmVk
IGFjY2VzcyBjYXVzZXMgYW4gZXhjZXB0aW9uLiBJbiBHUlVCIGl0IGxlYWRzIHRvIHVuaGFuZGxl
ZCBleGNlcHRpb24uIExpbnV4IGNhdGNoZXMgZXhjZXB0aW9uIGFuZCBlbXVsYXRlcyB1bmFsaWdu
ZWQgYWNjZXNzLiBJdCdzIHR5cGljYWwgZm9yIFJJU0MgcGxhdGZvcm1zCgpObyBpdCBkb2VzIG5v
dCwgYXQgbGVhc3Qgbm90IGluIHRoZSBnZW5lcmFsIGNhc2UuCgpFdmVyeSBMaW51eCBhcmNoIGV4
Y2VwdCBJQS02NCBzdXBwb3J0cyBib290aW5nIHZpYSB0aGUgRUZJIHN0dWIsIHdoaWNoCmlzIExp
bnV4IGtlcm5lbCBjb2RlIHRoYXQgZXhlY3V0ZXMgaW4gdGhlIGNvbnRleHQgb2YgdGhlIEVGSSBi
b290CnNlcnZpY2VzLiBBbnkgdW5hbGlnbmVkIGFjY2Vzc2VzIG9jY3VycmluZyBpbiB0aGlzIHBo
YXNlIHdpbGwgYmUKaGFuZGxlZCBieSB0aGUgc3lzdGVtIGZpcm13YXJlIGluIHRoZSBleGFjdCBz
YW1lIHdheSBhcyBhbiB1bmFsaWduZWQKYWNjZXNzIGNhdXNlZCBieSBhIG1pc2FsaWduZWQgR1VJ
RCBwcm92aWRlZCBieSBHUlVCLiBUaGlzIGlzIHdoeSB0aGUKTGludXggRUZJIGNvZGUgbmVlZGVk
IHRvIGJlIGZpeGVkLgoKSUEtNjQgZGV2aWF0ZXMgaW4gdGhpcyByZWdhcmQgYmVjYXVzZSBpdCBw
cmVkYXRlcyB0aGUgaW50cm9kdWN0aW9uIG9mCnRoZSBFRkkgc3R1YiwgYW5kIHRoZSBvbmx5IEVG
SSBjYWxscyB0aGF0IG9jY3VyIGZyb20gTGludXggYXJlIHJ1bnRpbWUKc2VydmljZXMgY2FsbHMu
IEFueSB1bmFsaWduZWQgdHJhcHMgb2NjdXJyaW5nIGluIHRoYXQgY29udGV4dCB3aWxsCmluZGVl
ZCBiZSBmaXhlZCB1cCBieSB0aGUga2VybmVsLCBhbmQgdGhpcyBleHBsYWlucyB3aHkgbmVpdGhl
ciB0aGUKb3JpZ2luYWwgdW5hbGlnbmVkIEdVSURzIG5vciB0aGUgNC1ieXRlIGFsaWduZWQgb25l
cyBMaW51eCBoYXMgYmVlbgp1c2luZyBmb3IgdGhlIHBhc3QgZm91ciB5ZWFycyBldmVyIGNyZWF0
ZWQgYW55IHByb2JsZW1zIG9uIElBLTY0CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
