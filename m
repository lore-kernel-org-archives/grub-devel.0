Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB637EEAA56
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 16:55:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgpcm-0007aE-IO; Thu, 14 Sep 2023 12:55:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qgpcj-0007Zc-LP
 for grub-devel@gnu.org; Thu, 14 Sep 2023 12:55:26 -0400
Received: from ams.source.kernel.org ([145.40.68.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qgpch-0005Fp-F6
 for grub-devel@gnu.org; Thu, 14 Sep 2023 12:55:25 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 46132B82A16
 for <grub-devel@gnu.org>; Thu, 14 Sep 2023 16:55:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF3DC43391
 for <grub-devel@gnu.org>; Thu, 14 Sep 2023 16:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1694710512;
 bh=RqYp6cdo9aaAzm2DVWQva4otCW6X8eyfFm4lznmEMZE=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=UzLMWASqMhRWiRwXxlRteKpnD3DFbud8c/3rJ3g6f9Lw3CTsE7oxB5mcrBAolIf/R
 9cjPvBpBPOz9FxiID+ES8jQDgk5JxkEM/Pr7CCiopzd0Icm9bAk7odlyU23cBdjad0
 WjukrERqKo9YziG+e5Ur21/2ttyxxZin6oP3OB2gadE8SwZgiJmIZw3nSjehh2lWOy
 LGF9kWLxLi7r7vYFzBvnqwnl97VTLcI0ojDOOzAW9Pb8vfP6xfoHhox79C8owdLcVL
 A7cTkXcCYKkt/CFSCQmH8ovA+P5cnZjydy6v1DJm2orCCewO5oxNCSH9boqgHvIMA7
 bEgca9jqlxQ/w==
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-2bfc1d8f2d2so15130761fa.0
 for <grub-devel@gnu.org>; Thu, 14 Sep 2023 09:55:11 -0700 (PDT)
X-Gm-Message-State: AOJu0Yzy/64l3d5OkKp236X0PyYhtM9JaV2aUCQTt/2g90fzPfbxBpXp
 2UuY4oLVBXZpN/MXK9PHZLHxZ+LqlGYm45XsWA8=
X-Google-Smtp-Source: AGHT+IFdMiCVodM6nECtQPBKREPmMNN0pjG+gKvrRJpckfuZIyqkyfbC9KSRQPwkXvU2xX2WdtvaRZCz3Qx6nKS4oR8=
X-Received: by 2002:a2e:9084:0:b0:2bc:d059:bc08 with SMTP id
 l4-20020a2e9084000000b002bcd059bc08mr946918ljg.6.1694710510226; Thu, 14 Sep
 2023 09:55:10 -0700 (PDT)
MIME-Version: 1.0
References: <20230803132409.2259897-1-ardb@kernel.org>
 <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
 <CAEaD8JPnHC+HkvqJww+97wEjFmb7_E2_sozDhH9LSPyv_GqfAA@mail.gmail.com>
 <20230914163054.rb6jfclx3ppedmqn@tomti.i.net-space.pl>
In-Reply-To: <20230914163054.rb6jfclx3ppedmqn@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 14 Sep 2023 18:54:59 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEKAQyAgD8kcqMmtbNUd0Oaom6XGmH-Fr+O_7kxN=0iDg@mail.gmail.com>
Message-ID: <CAMj1kXEKAQyAgD8kcqMmtbNUd0Oaom6XGmH-Fr+O_7kxN=0iDg@mail.gmail.com>
Subject: Re: [PATCH] loader/i386/linux: Prefer entry in long mode when booting
 via EFI
To: Daniel Kiper <dkiper@net-space.pl>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, julian.klode@canonical.com
Received-SPF: pass client-ip=145.40.68.75; envelope-from=ardb@kernel.org;
 helo=ams.source.kernel.org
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

T24gVGh1LCAxNCBTZXB0IDIwMjMgYXQgMTg6MzEsIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1z
cGFjZS5wbD4gd3JvdGU6Cj4KPiBPbiBNb24sIEF1ZyAyMSwgMjAyMyBhdCAwOTo1MToxM1BNICsw
MjAwLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90ZToKPiA+IEkgdGhpbmsgd2Ug
bmVlZCB0byBzdGFydCBoYXZpbmcgb3B0aW9ucyB0byBzcGVjaWZ5IHdoaWNoIGVudHJ5IHRvIHVz
ZS4gRS5nCj4gPiBsaW51eCAtLW5vLWVmaS1zdHViIC92bWxpbnV6Cj4gPiBUaGlzIGlzIHByb2Jh
Ymx5IG5lZWRlZCB0byBzdXBwb3J0IG90aGVyIHVzZXJzIG9mIExpbnV4IHByb3RvY29sCj4KPiBJ
ZiBzb21lYm9keSBuZWVkcyB0aGF0IHRoaW5nIHRoZXkgY2FuIGFkZCBpdCBsYXRlci4KPgo+IEZv
ciBub3cgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+
Li4uCj4KPiBUaG91Z2guLi4KPgo+ID4gTGUgbHVuLiAyMSBhb8O7dCAyMDIzLCAyMDoxMiwgQXJk
IEJpZXNoZXV2ZWwgPGFyZGJAa2VybmVsLm9yZz4gYSDDqWNyaXQgOgo+ID4gICAgICBPbiBUaHUs
IDMgQXVnIDIwMjMgYXQgMTU6MjQsIEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+IHdy
b3RlOgo+ID4gICAgICA+Cj4gPiAgICAgID4gVGhlIHg4Nl82NCBMaW51eCBrZXJuZWwgY2FuIGJl
IGJvb3RlZCBpbiAzMi1iaXQgbW9kZSwgaW4gd2hpY2ggY2FzZQo+ID4gICAgICB0aGUKPiA+ICAg
ICAgPiBzdGFydHVwIGNvZGUgY3JlYXRlcyBhIHNldCBvZiBwcmVsaW1pbmFyeSBwYWdlIHRhYmxl
cyB0aGF0IG1hcCB0aGUKPiA+ICAgICAgZmlyc3QKPiA+ICAgICAgPiAxR2lCIG9mIHBoeXNpY2Fs
IG1lbW9yeSAxOjEsIGFuZCBlbmFibGVzIHBhZ2luZy4gVGhpcyBpcyBhCj4gPiAgICAgIHByZXJl
cXVpc2l0ZQo+ID4gICAgICA+IGZvciA2NC1iaXQgZXhlY3V0aW9uLCBhbmQgY2FuIHRoZXJlZm9y
ZSBvbmx5IGJlIGltcGxlbWVudGVkIGluIDMyLQo+ID4gICAgICBiaXQKPiA+ICAgICAgPiBjb2Rl
Lgo+ID4gICAgICA+Cj4gPiAgICAgID4gVGhlIHg4Nl82NCBMaW51eCBrZXJuZWwgY2FuIGFsc28g
YmUgYm9vdGVkIGluIDY0LWJpdCBtb2RlIGRpcmVjdGx5Ogo+ID4gICAgICB0aGlzCj4gPiAgICAg
ID4gaW1wbGllcyB0aGF0IHBhZ2luZyBpcyBhbHJlYWR5IGVuYWJsZWQsIGFuZCBpdCBpcyB0aGUK
PiA+ICAgICAgcmVzcG9uc2liaWxpdHkgb2YKPiA+ICAgICAgPiB0aGUgYm9vdGxvYWRlciB0byBl
bnN1cmUgdGhhdCB0aGUgdGhlIGFjdGl2ZSBwYWdlIHRhYmxlcyBjb3ZlciB0aGUKPiA+ICAgICAg
PiBlbnRpcmUgbG9hZGVkIGltYWdlLCBpbmNsdWRpbmcgaXRzIEJTUyBzcGFjZSwgdGhlIHNpemUg
b2Ygd2hpY2ggaXMKPiA+ICAgICAgPiBkZXNjcmliZWQgaW4gdGhlIGltYWdlJ3Mgc2V0dXAgaGVh
ZGVyLgo+ID4gICAgICA+Cj4gPiAgICAgID4gR2l2ZW4gdGhhdCB0aGUgRUZJIHNwZWMgbWFuZGF0
ZXMgZXhlY3V0aW9uIGluIGxvbmcgbW9kZSBmb3IgeDg2XzY0LAo+ID4gICAgICBhbmQKPiA+ICAg
ICAgPiBzdGlwdWxhdGVzIHRoYXQgYWxsIHN5c3RlbSBtZW1vcnkgaXMgbWFwcGVkIDE6MSwgdGhl
IExpbnV4L3g4Ngo+ID4gICAgICA+IHJlcXVpcmVtZW50cyBmb3IgNjQtYml0IGVudHJ5IGNhbiBi
ZSBtZXQgdHJpdmlhbGx5IHdoZW4gYm9vdGluZyBvbgo+ID4gICAgICA+IHg4Nl82NCB2aWEgRUZJ
LiBTbyBlbnRlciB2aWEgdGhlIDY0LWJpdCBlbnRyeXBvaW50IGluIHRoaXMgY2FzZS4KPiA+ICAg
ICAgPgo+ID4gICAgICA+IFRoaXMgaW52b2x2ZXMgaW5zcGVjdGluZyB0aGUgeGxvYWRmbGFncyBm
aWVsZCBpbiB0aGUgc2V0dXAgaGVhZGVyCj4gPiAgICAgIHRvCj4gPiAgICAgID4gY2hlY2sgd2hl
dGhlciB0aGUgNjQtYml0IGVudHJ5cG9pbnQgaXMgc3VwcG9ydGVkLiBUaGlzIGZpZWxkIHdhcwo+
ID4gICAgICA+IGludHJvZHVjZWQgaW4gTGludXggdmVyc2lvbiB2My44IChlYXJseSAyMDEzKQo+
ID4gICAgICA+Cj4gPiAgICAgID4gVGhpcyBjaGFuZ2UgZW5zdXJlcyB0aGF0IGFsbCBFRkkgZmly
bXdhcmUgdGFibGVzIGFuZCBvdGhlciBhc3NldHMKPiA+ICAgICAgcGFzc2VkCj4gPiAgICAgID4g
YnkgdGhlIGZpcm13YXJlIG9yIGJvb3Rsb2FkZXIgaW4gbWVtb3J5IHJlbWFpbiBtYXBwZWQgYW5k
Cj4gPiAgICAgIGFjY2Vzc2libGUKPiA+ICAgICAgPiB0aHJvdWdob3V0IHRoZSBlYXJseSBzdGFy
dHVwIGNvZGUuIChOb3RlIHRoYXQgTGludXgncyAzMi1iaXQKPiA+ICAgICAgc3RhcnR1cAo+ID4g
ICAgICA+IGNvZGUgY3JlYXRlcyBtdWx0aXBsZSBzaGFkb3cgbWFwcGluZ3Mgb2YgdGhlIGZpcnN0
IDFHaUIgb2YgcGh5c2ljYWwKPiA+ICAgICAgPiBtZW1vcnkgdXAgdG8gdGhlIDQgR2lCIG1hcmsg
c28gYW55dGhpbmcgdGhhdCByZXNpZGVzIHRoZXJlIGJlY29tZXMKPiA+ICAgICAgPiBpbmFjY2Vz
c2libGUgdW50aWwgdGhlIDY0LWJpdCBzdGFydHVwIGNvZGUgcmVwbGFjZXMgdGhlIHByZWxpbWlu
YXJ5Cj4gPiAgICAgID4gbWFwcGluZ3Mgd2l0aCBtb3JlIGFjY3VyYXRlIG9uZXMpCj4gPiAgICAg
ID4KPiA+ICAgICAgPiBBdm9pZGluZyB0aGUgZHJvcCBvdXQgb2YgbG9uZyBtb2RlIHdpbGwgYWxz
byBiZSBuZWVkZWQgdG8gc3VwcG9ydAo+ID4gICAgICA+IHVwY29taW5nIENQVSBkZXNpZ25zIHRo
YXQgbm8gbG9uZ2VyIGltcGxlbWVudCAzMi1iaXQgbW9kZSBhdCBhbGwKPiA+ICAgICAgKGFzCj4g
PiAgICAgID4gcmVjZW50bHkgYW5ub3VuY2VkIGJ5IEludGVsIFswXSkKPiA+ICAgICAgPgo+ID4g
ICAgICA+IFswXSBodHRwczovL3d3dy5pbnRlbC5jb20vY29udGVudC93d3cvdXMvZW4vZGV2ZWxv
cGVyL2FydGljbGVzLwo+ID4gICAgICB0ZWNobmljYWwvZW52aXNpb25pbmctZnV0dXJlLXNpbXBs
aWZpZWQtYXJjaGl0ZWN0dXJlLmh0bWwKPiA+ICAgICAgPgo+ID4gICAgICA+IENjOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4gICAgICA+IENjOiBKdWxpYW4gQW5k
cmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2FsLmNvbT4KPiA+ICAgICAgPiBTaWduZWQt
b2ZmLWJ5OiBBcmQgQmllc2hldXZlbCA8YXJkYkBrZXJuZWwub3JnPgo+ID4KPiA+ICAgICAgUGlu
Zz8KPiA+Cj4gPiAgICAgID4gLS0tCj4gPiAgICAgID4gIGdydWItY29yZS9sb2FkZXIvaTM4Ni9s
aW51eC5jIHwgMTIgKysrKysrKysrKysrCj4gPiAgICAgID4gIGluY2x1ZGUvZ3J1Yi9pMzg2L2xp
bnV4LmggICAgIHwgMTUgKysrKysrKysrKysrKy0tCj4gPiAgICAgID4gIDIgZmlsZXMgY2hhbmdl
ZCwgMjUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiA+ICAgICAgPgo+ID4gICAgICA+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYyBiL2dydWItY29yZS9s
b2FkZXIvaTM4Ni8KPiA+ICAgICAgbGludXguYwo+ID4gICAgICA+IGluZGV4IDk5NzY0N2EzMzMy
NmVlYjguLmE4M2NjNTJhNjU2ZDU4N2IgMTAwNjQ0Cj4gPiAgICAgID4gLS0tIGEvZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L2xpbnV4LmMKPiA+ICAgICAgPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2kz
ODYvbGludXguYwo+ID4gICAgICA+IEBAIC02MjQsNiArNjI0LDE4IEBAIGdydWJfbGludXhfYm9v
dCAodm9pZCkKPiA+ICAgICAgPiAgICB9Cj4gPiAgICAgID4gICNlbmRpZgo+ID4gICAgICA+Cj4g
PiAgICAgID4gKyNpZiBkZWZpbmVkIChHUlVCX01BQ0hJTkVfRUZJKSAmJiBkZWZpbmVkIChfX3g4
Nl82NF9fKQo+Cj4gLi4uIEkgd291bGQgcHV0ICJkZWZpbmVkIChfX3g4Nl82NF9fKSIgZmlyc3Qg
aW4gdGhlIGNvbmRpdGlvbi4gSSBjYW4KPiBtYWtlIGl0IGZvciB5b3UgYmVmb3JlIHB1c2guCj4K
ClRoYXQncyBmaW5lLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
