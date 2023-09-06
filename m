Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7054EB8FB5
	for <grub-devel@archiver.kernel.org>; Wed,  6 Sep 2023 09:22:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qdoiL-0002sc-SO; Wed, 06 Sep 2023 05:20:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qdoiK-0002hb-3r
 for grub-devel@gnu.org; Wed, 06 Sep 2023 05:20:44 -0400
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qdohx-0006FF-LQ
 for grub-devel@gnu.org; Wed, 06 Sep 2023 05:20:41 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 667DBB8197A
 for <grub-devel@gnu.org>; Wed,  6 Sep 2023 09:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D1CDC433C8
 for <grub-devel@gnu.org>; Wed,  6 Sep 2023 09:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1693992008;
 bh=TfXrfmWYf4icMCGICPn2iYxjI+ItaYxkix8Tmj/4FQQ=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=CMQLRtmtbhLgHGr6LolOUbDgrRtiN9giDAHNUJJlS4TvjvuRrJ5HJkLJqQC/LwMwu
 120ykP/rri6Ia5mKywVAsMrPGgZZQDYU5lD66Ja/7cRSrO78SVv9SzA3h1iTNKZcz/
 DbZVa3/htubTjLpj3BU3qHrrYuKBVDDfPVD030hq/bJX5ksSQvoCzXPV4dv7cVu3jH
 g50f/1PND+L+NxPKp9Cx1n5PDj2MAQInYynosZWRbA+SpY7vyPDup6y9ZfAa3doX7p
 i25cZb9d8AWA/pO5ziZuHunDVHjiKTSxzLbOeij9U5+qwnvXdFByYVBwWNRyObRRa/
 prS4GQ41zBJkQ==
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-2ba1e9b1fa9so56394501fa.3
 for <grub-devel@gnu.org>; Wed, 06 Sep 2023 02:20:08 -0700 (PDT)
X-Gm-Message-State: AOJu0YxKVo1p/rjbRSh9hc91QPaDbgqXHUSeVGDPqPPxvOTHRWwiMfh5
 dvAOxuyqlIRKwegtt9Dxl5Rhm5TMPXdYNxBmvTM=
X-Google-Smtp-Source: AGHT+IFRQHaX/WScyUaMaiR0XmeAKBu6AocvuNwsfNkzm77vpmDyLec766vqxsuaCttnInipnRwKbIxkkVk1nXWQh10=
X-Received: by 2002:a2e:3213:0:b0:2bc:b448:b8c0 with SMTP id
 y19-20020a2e3213000000b002bcb448b8c0mr1730825ljy.34.1693992006123; Wed, 06
 Sep 2023 02:20:06 -0700 (PDT)
MIME-Version: 1.0
References: <20230803132409.2259897-1-ardb@kernel.org>
 <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
In-Reply-To: <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 6 Sep 2023 11:19:55 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFZ_oAHHgFSJtV6R-D7+Bfow7=7Xs5unoHj9oeFZsZ8ew@mail.gmail.com>
Message-ID: <CAMj1kXFZ_oAHHgFSJtV6R-D7+Bfow7=7Xs5unoHj9oeFZsZ8ew@mail.gmail.com>
Subject: Re: [PATCH] loader/i386/linux: Prefer entry in long mode when booting
 via EFI
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, 
 Julian Andres Klode <julian.klode@canonical.com>
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCAyMSBBdWcgMjAyMyBhdCAyMDoxMCwgQXJkIEJpZXNoZXV2ZWwgPGFyZGJAa2VybmVs
Lm9yZz4gd3JvdGU6Cj4KPiBPbiBUaHUsIDMgQXVnIDIwMjMgYXQgMTU6MjQsIEFyZCBCaWVzaGV1
dmVsIDxhcmRiQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4KPiA+IFRoZSB4ODZfNjQgTGludXgga2Vy
bmVsIGNhbiBiZSBib290ZWQgaW4gMzItYml0IG1vZGUsIGluIHdoaWNoIGNhc2UgdGhlCj4gPiBz
dGFydHVwIGNvZGUgY3JlYXRlcyBhIHNldCBvZiBwcmVsaW1pbmFyeSBwYWdlIHRhYmxlcyB0aGF0
IG1hcCB0aGUgZmlyc3QKPiA+IDFHaUIgb2YgcGh5c2ljYWwgbWVtb3J5IDE6MSwgYW5kIGVuYWJs
ZXMgcGFnaW5nLiBUaGlzIGlzIGEgcHJlcmVxdWlzaXRlCj4gPiBmb3IgNjQtYml0IGV4ZWN1dGlv
biwgYW5kIGNhbiB0aGVyZWZvcmUgb25seSBiZSBpbXBsZW1lbnRlZCBpbiAzMi1iaXQKPiA+IGNv
ZGUuCj4gPgo+ID4gVGhlIHg4Nl82NCBMaW51eCBrZXJuZWwgY2FuIGFsc28gYmUgYm9vdGVkIGlu
IDY0LWJpdCBtb2RlIGRpcmVjdGx5OiB0aGlzCj4gPiBpbXBsaWVzIHRoYXQgcGFnaW5nIGlzIGFs
cmVhZHkgZW5hYmxlZCwgYW5kIGl0IGlzIHRoZSByZXNwb25zaWJpbGl0eSBvZgo+ID4gdGhlIGJv
b3Rsb2FkZXIgdG8gZW5zdXJlIHRoYXQgdGhlIHRoZSBhY3RpdmUgcGFnZSB0YWJsZXMgY292ZXIg
dGhlCj4gPiBlbnRpcmUgbG9hZGVkIGltYWdlLCBpbmNsdWRpbmcgaXRzIEJTUyBzcGFjZSwgdGhl
IHNpemUgb2Ygd2hpY2ggaXMKPiA+IGRlc2NyaWJlZCBpbiB0aGUgaW1hZ2UncyBzZXR1cCBoZWFk
ZXIuCj4gPgo+ID4gR2l2ZW4gdGhhdCB0aGUgRUZJIHNwZWMgbWFuZGF0ZXMgZXhlY3V0aW9uIGlu
IGxvbmcgbW9kZSBmb3IgeDg2XzY0LCBhbmQKPiA+IHN0aXB1bGF0ZXMgdGhhdCBhbGwgc3lzdGVt
IG1lbW9yeSBpcyBtYXBwZWQgMToxLCB0aGUgTGludXgveDg2Cj4gPiByZXF1aXJlbWVudHMgZm9y
IDY0LWJpdCBlbnRyeSBjYW4gYmUgbWV0IHRyaXZpYWxseSB3aGVuIGJvb3Rpbmcgb24KPiA+IHg4
Nl82NCB2aWEgRUZJLiBTbyBlbnRlciB2aWEgdGhlIDY0LWJpdCBlbnRyeXBvaW50IGluIHRoaXMg
Y2FzZS4KPiA+Cj4gPiBUaGlzIGludm9sdmVzIGluc3BlY3RpbmcgdGhlIHhsb2FkZmxhZ3MgZmll
bGQgaW4gdGhlIHNldHVwIGhlYWRlciB0bwo+ID4gY2hlY2sgd2hldGhlciB0aGUgNjQtYml0IGVu
dHJ5cG9pbnQgaXMgc3VwcG9ydGVkLiBUaGlzIGZpZWxkIHdhcwo+ID4gaW50cm9kdWNlZCBpbiBM
aW51eCB2ZXJzaW9uIHYzLjggKGVhcmx5IDIwMTMpCj4gPgo+ID4gVGhpcyBjaGFuZ2UgZW5zdXJl
cyB0aGF0IGFsbCBFRkkgZmlybXdhcmUgdGFibGVzIGFuZCBvdGhlciBhc3NldHMgcGFzc2VkCj4g
PiBieSB0aGUgZmlybXdhcmUgb3IgYm9vdGxvYWRlciBpbiBtZW1vcnkgcmVtYWluIG1hcHBlZCBh
bmQgYWNjZXNzaWJsZQo+ID4gdGhyb3VnaG91dCB0aGUgZWFybHkgc3RhcnR1cCBjb2RlLiAoTm90
ZSB0aGF0IExpbnV4J3MgMzItYml0IHN0YXJ0dXAKPiA+IGNvZGUgY3JlYXRlcyBtdWx0aXBsZSBz
aGFkb3cgbWFwcGluZ3Mgb2YgdGhlIGZpcnN0IDFHaUIgb2YgcGh5c2ljYWwKPiA+IG1lbW9yeSB1
cCB0byB0aGUgNCBHaUIgbWFyayBzbyBhbnl0aGluZyB0aGF0IHJlc2lkZXMgdGhlcmUgYmVjb21l
cwo+ID4gaW5hY2Nlc3NpYmxlIHVudGlsIHRoZSA2NC1iaXQgc3RhcnR1cCBjb2RlIHJlcGxhY2Vz
IHRoZSBwcmVsaW1pbmFyeQo+ID4gbWFwcGluZ3Mgd2l0aCBtb3JlIGFjY3VyYXRlIG9uZXMpCj4g
Pgo+ID4gQXZvaWRpbmcgdGhlIGRyb3Agb3V0IG9mIGxvbmcgbW9kZSB3aWxsIGFsc28gYmUgbmVl
ZGVkIHRvIHN1cHBvcnQKPiA+IHVwY29taW5nIENQVSBkZXNpZ25zIHRoYXQgbm8gbG9uZ2VyIGlt
cGxlbWVudCAzMi1iaXQgbW9kZSBhdCBhbGwgKGFzCj4gPiByZWNlbnRseSBhbm5vdW5jZWQgYnkg
SW50ZWwgWzBdKQo+ID4KPiA+IFswXSBodHRwczovL3d3dy5pbnRlbC5jb20vY29udGVudC93d3cv
dXMvZW4vZGV2ZWxvcGVyL2FydGljbGVzL3RlY2huaWNhbC9lbnZpc2lvbmluZy1mdXR1cmUtc2lt
cGxpZmllZC1hcmNoaXRlY3R1cmUuaHRtbAo+ID4KPiA+IENjOiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgo+ID4gQ2M6IEp1bGlhbiBBbmRyZXMgS2xvZGUgPGp1bGlhbi5r
bG9kZUBjYW5vbmljYWwuY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogQXJkIEJpZXNoZXV2ZWwgPGFy
ZGJAa2VybmVsLm9yZz4KPgo+IFBpbmc/Cj4KClBpbmc/CgpUaGlzIHNob3VsZCBwcmVmZXJhYmx5
IGJlIHBhcnQgb2YgdGhlIHJlbGVhc2Ugc28gd2UgYXZvaWQgZmFpbGluZyBiYWNrCnRvIDMyLWJp
dCBlbnRyeSBmb3IgY29uZmlndXJhdGlvbnMgdGhhdCBtYXkgaGF2ZSBiZWVuIHVzaW5nIHRoZQpo
YW5kb3ZlciBwcm90b2NvbCBpbiB0aGUgcGFzdC4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
