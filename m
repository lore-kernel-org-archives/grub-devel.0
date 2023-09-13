Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B02BEDEC46
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 11:43:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgOHE-0000xz-IN; Wed, 13 Sep 2023 07:43:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qgOHA-0000wA-Hp
 for grub-devel@gnu.org; Wed, 13 Sep 2023 07:43:20 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qgOH6-0001cQ-UF
 for grub-devel@gnu.org; Wed, 13 Sep 2023 07:43:19 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id ABFC9617B9
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 11:43:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1301FC433CB
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 11:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1694605393;
 bh=h69ap18ESy+WFFZa/5Jdo+DONoiJrJq4ig/eD5HTr0Q=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=ekPdh/daW9KGGn5v9x/3rgza1HsnZ4+9oqZyD/RQPn2QaC982Rv4niLJgUo13+RNT
 tGefHSb4eZty9mcgt7t++x3HhnCcw7WXLAnLrqufMv/yVdLN2CScSsU/zzQtc6ZQkB
 dLaNvfMIYGuCkSQw8OfTUEZVwt02ujF/JEfC3r4pHYa8AIJofrXFuZoKUECmJPIcCf
 CVJoaFS/iSDsVWJifETosqN0bmxe8DeQCT3BgBVfYtMkyG2nN1lTCXvVBQi94OWH2n
 NxavCApJXNJXmNcImeUJAeLCdmqSPD5ii0m8cz/2z5gGYVdIYxnqbIuur9WT/LC+4F
 QZjOU5960ghfw==
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-2bfb12b24e5so18699341fa.0
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 04:43:12 -0700 (PDT)
X-Gm-Message-State: AOJu0YyuJoyYnKM+alq8vBOusE4dWvbW6quRlMcRydRhmmvOPaUhslZM
 035yTv9o0OfDa82104mH0xhSDEV1kzavFlLtl/s=
X-Google-Smtp-Source: AGHT+IH5rTX/K3hr1zoA67giQhuZ9hfZbOgVATuaB99rNHO6ANDu9mlVYtNFpznQ+78JipT5wQ5ZbF4E8sR0t89UqyM=
X-Received: by 2002:a2e:b053:0:b0:2bc:e961:a383 with SMTP id
 d19-20020a2eb053000000b002bce961a383mr1937661ljl.52.1694605391054; Wed, 13
 Sep 2023 04:43:11 -0700 (PDT)
MIME-Version: 1.0
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
 <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
 <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
 <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
 <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
 <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
 <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
 <CAEaD8JOFV_wDUb=c2ComeCVviiHD=5ENRCwPch=TcxGz2PLvqg@mail.gmail.com>
In-Reply-To: <CAEaD8JOFV_wDUb=c2ComeCVviiHD=5ENRCwPch=TcxGz2PLvqg@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 13 Sep 2023 13:42:59 +0200
X-Gmail-Original-Message-ID: <CAMj1kXF-uZd5uBFkSMfX5YhWhCM5hZWYwy+prPztix0fc+zYAA@mail.gmail.com>
Message-ID: <CAMj1kXF-uZd5uBFkSMfX5YhWhCM5hZWYwy+prPztix0fc+zYAA@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>, 
 Frank Scheiner <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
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

T24gV2VkLCAxMyBTZXB0IDIwMjMgYXQgMTM6NDIsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5l
bmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPgo+Cj4gTGUgbWVyLiAxMyBzZXB0LiAy
MDIzLCAxMjozMywgQXJkIEJpZXNoZXV2ZWwgPGFyZGJAa2VybmVsLm9yZz4gYSDDqWNyaXQgOgo+
Pgo+PiBPbiBXZWQsIDEzIFNlcHQgMjAyMyBhdCAxMjoxOCwgSm9obiBQYXVsIEFkcmlhbiBHbGF1
Yml0ego+PiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6Cj4+ID4KPj4gPiBI
aSBPbGl2ZXIhCj4+ID4KPj4gPiBPbiBXZWQsIDIwMjMtMDktMTMgYXQgMTI6MTQgKzAyMDAsIE9s
aXZlciBTdGVmZmVuIHdyb3RlOgo+PiA+ID4gT24gV2VkLCBTZXAgMTMsIDIwMjMgYXQgNjoxMOKA
r0FNIFBlZHJvIE1pZ3VlbCBKdXN0byA8cG1zanRAdGV4YWlyLm5ldD4gd3JvdGU6Cj4+ID4gPiA+
Cj4+ID4gPiA+Cj4+ID4gPiA+IEkgY2FuIGNvbmZpcm0gdGhhdCwgdGFraW5nIFsxXVsyXSBhbmQg
bWFraW5nIFszXSBvbiB0b3Agb2YgaXQsIG15IE1vbnR2YWxlLWJhc2VkIHJ4MjY2MCBtYWNoaW5l
IHN0aWxsIGJvb3RzIGZpbmUuCj4+ID4gPgo+PiA+ID4gV29uZGVyZnVsISBUaGFua3MgZm9yIHRl
c3RpbmchCj4+ID4KPj4gPiBBcmUgeW91IGdvaW5nIHRvIHN1Ym1pdCBhIHBhdGNoIHRvIGZpeCB0
aGUgaXNzdWUgd2l0aCB0aGUgbmV3IGluZm9ybWF0aW9uPwo+PiA+Cj4+ID4gV291bGQgYmUgZ3Jl
YXQgaWYgdGhlIGJ1ZyBjb3VsZCBiZSBmaXhlZCBiZWZvcmUgdGhlIDIuMTIgcmVsZWFzZS4KPj4g
Pgo+Pgo+PiBZZXMsIHRoaXMgbmVlZHMgdG8gYmUgZml4ZWQuIFRoZSBFRkkgR1VJRCB0eXBlIHNo
b3VsZCBub3QgaGF2ZSB0aGUKPj4gcGFja2VkIGF0dHJpYnV0ZSBpbiB0aGUgZ2VuZXJhbCBjYXNl
LCBvbmx5IGluIHBsYWNlcyB3aGVyZSBpdCBjb3VsZAo+PiByZWFsbHkgYXBwZWFyIG1pc2FsaWdu
ZWQgKGUuZy4sIGluIGRldmljZSBwYXRoIG5vZGVzKSwgYWx0aG91Z2ggSQo+PiBzdXNwZWN0IHRo
YXQgYWRkaW5nIHRoZSBwYWNrZWQgYXR0cmlidXRlIHRvIHRoZSBvdXRlciBzdHJ1Y3Qgd291bGQg
YmUKPj4gc3VmZmljaWVudCB0aGVyZSAoZ2l2ZW4gdGhhdCB0aGUgZ3VpZCBzdHJ1Y3QgaGFzIG5v
IGludGVybmFsIHBhZGRpbmcKPj4gc28gdGhlIGF0dHJpYnV0ZSBvbmx5IGFmZmVjdHMgaXRzIG1p
bmltdW0gYWxpZ25tZW50KQo+Pgo+PiBFLmcsCj4+Cj4+IHN0cnVjdCBncnViX2VmaV92ZW5kb3Jf
ZGV2aWNlX3BhdGgKPj4gewo+PiAgIGdydWJfZWZpX2RldmljZV9wYXRoX3QgaGVhZGVyOwo+PiAg
IGdydWJfZ3VpZF90IHZlbmRvcl9ndWlkOwo+PiAgIGdydWJfZWZpX3VpbnQ4X3QgdmVuZG9yX2Rl
ZmluZWRfZGF0YVswXTsKPj4gfSBHUlVCX1BBQ0tFRDsKPgo+IFRyaWVkIHRoaXMuIENvbXBpbGVy
IGRvZXNuJ3QgYWxsb3cgaXQKClRyaWVkIHdoYXQgZXhhY3RseT8gVGhpcyBpcyBqdXN0IGNvcHkv
cGFzdGUgZnJvbSB0aGUgZXhpc3RpbmcgdHJlZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
