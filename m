Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CA41C48BD7
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 14:15:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3GfX-0000LT-6P; Wed, 15 Nov 2023 09:15:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r3GfU-0000Kf-No
 for grub-devel@gnu.org; Wed, 15 Nov 2023 09:15:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r3GfT-0003MZ-2x
 for grub-devel@gnu.org; Wed, 15 Nov 2023 09:15:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206912AbjKOOOw (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Nov 2023 15:14:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Nov 2023 15:14:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Subject: Re: [PATCH 0/2] Bli: fix hidden module dependency
Message-ID: <20231115141450.bjp7zafjkn67ajxw@tomti.i.net-space.pl>
References: <20231114164453.374438-1-osteffen@redhat.com>
 <CAEaD8JPEj5PU3_vN9N5hZ2R7Ra39pCPevXCXx+YNE6pKaCAQXQ@mail.gmail.com>
 <CA+bRGFpyyMUkdyi4hCSmsV4qvoTMaNsrbZV72875iOLuR6PzGQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+bRGFpyyMUkdyi4hCSmsV4qvoTMaNsrbZV72875iOLuR6PzGQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBOb3YgMTUsIDIwMjMgYXQgMDM6MTI6NDRBTSAtMDgwMCwgT2xpdmVyIFN0ZWZmZW4g
d3JvdGU6Cj4gUXVvdGluZyBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0xMS0x
NCAxOToyMTo0OSkKPiA+IEluIGdlbmVyYWwgc2VyaWVzIGxvb2tzIGdvb2QuIEZldyBjb21tZW50
czoKPiA+ICogSSdtIHVuc3VyZSBhYm91dCB0aGUgbmFtZS4gSXQgc2VlbXMgdG8gc3VnZ2VzdCB0
aGF0IHBlb3BsZSBwdXQgdGhlCj4gPiBkZXBlbmRlbmNpZXMgdGhlcmUgYnkgZGVmYXVsdCB3aGls
ZSBpbiBmYWN0IGl0J3MgdGhlIGxhc3QgcGxhY2UgZm9yIGl0LiBNYXliZQo+ID4gZXh0cmFfZGVw
cy5sc3Q/Cj4gPgo+IFNvdW5kcyBnb29kIHRvIG1lLgo+Cj4gQXJlIHdlIG9rIHdpdGggdGhlICcu
bHN0JyBleHRlbnNpb24/IEZpbGVzIG9mIHRoaXMgdHlwZSBhcmUgbGlzdGVkIGluCj4gLmdpdGln
bm9yZSBhbmQgdGhpcyB3b3VsZCBiZSBhbiBleGNlcHRpb24uCgpJIHRoaW5rIHdlIGNhbiBsaXZl
IHdpdGggbHN0IGV4dGVuc2lvbiBpZiB3ZSBkbyBub3QgY29tZSB1cCB3aXRoCnNvbWV0aGluZyBi
ZXR0ZXIuCgo+ID4gKiBFRkkgc3VwcG9ydHMgYm90aCBHUFQgYW5kIG1zZG9zLiBHUFQgaXMgYSBt
b3JlIGNvbW1vbiBjaG9pY2UgYnV0IEkgc3RpbGwKPiA+IHRoaW5rIHRoYXQgYSBkZXBlbmRlbmN5
IG9uIHBhcnRfbXNkb3MgaXMgd2FycmFudGVkCj4KPiBibGkgZG9lcyBub3QgbWFrZSB1c2Ugb2Yg
bXNkb3MgcGFydGl0aW9ucy4gSXQgaWdub3JlcyB0aGVtLgo+Cj4gYmxpIGltcGxlbWVudHMgYSBz
bWFsbCBwYXJ0IG9mIHRoZSBCb290IExvYWRlciBJbnRlcmZhY2Ugc3BlYyBbMV0sIGJ5Cj4gc2V0
dGluZyBzb21lIEVGSSB2YXJpYWJsZXMgdGhhdCBhcmUgbGF0ZXIgY29uc3VtZWQgYnkgc3lzdGVt
ZC4gT25lIG9mCj4gdGhlbSBjb250YWlucyB0aGUgR1BUIFVVSUQgb2YgdGhlIEVTUC90aGUgcGFy
dGl0aW9uIHVzZWQgZHVyaW5nIGJvb3QuCj4gVGhpcyBpcyBuZWVkZWQgdG8gbWFrZSBzeXN0ZW1k
J3MgcGFydGl0aW9uIGF1dG9kZXRlY3Rpb24gd29yayBbMiwzXS4gQWxsCj4gb2YgdGhpcyBpcyBi
dWlsZCBhcm91bmQgR1BUIGFuZCB1c2VzIHRoZSBVVUlEcyBvZiBHUFRtIGFuZCBkb2VzIG5vdCB3
b3JrCj4gd2l0aCBtc2RvcyBmb3JtYXR0ZWQgZGlza3MuCj4KPiBbMV0gaHR0cHM6Ly9zeXN0ZW1k
LmlvL0JPT1RfTE9BREVSX0lOVEVSRkFDRS8KPiBbMl0gaHR0cHM6Ly93d3cuZnJlZWRlc2t0b3Au
b3JnL3NvZnR3YXJlL3N5c3RlbWQvbWFuL3N5c3RlbWQtZ3B0LWF1dG8tZ2VuZXJhdG9yLmh0bWwK
PiBbM10gaHR0cHM6Ly91YXBpLWdyb3VwLm9yZy9zcGVjaWZpY2F0aW9ucy9zcGVjcy9kaXNjb3Zl
cmFibGVfcGFydGl0aW9uc19zcGVjaWZpY2F0aW9uCgpJIGV4cGVjdGVkIHRoYXQgQm9vdCBMb2Fk
ZXIgSW50ZXJmYWNlIGRvZXMgbm90IHVzZSBNQlIgYXQgYWxsIGFuZCByZWx5CmVudGlyZWx5IG9u
IEdQVC4gSG93ZXZlciwgSSB0aGluayB3ZSBzaG91bGQgbWFrZSBpdCBjbGVhciBpbiB0aGUgR1JV
Qgpkb2N1bWVudGF0aW9uIHRvIGF2b2lkIGNvbXBsYWludHMvY29uZnVzaW9uLy4uLiBpbiB0aGUg
ZnV0dXJlLiBPbGl2ZXIsCmNvdWxkIHlvdSBhZGQgcmVsZXZhbnQgYmx1cmIgdG8gZG9jcz8KCj4g
PiAqIFBsZWFzZSBlbGFib3JhdGUgY29tbWl0IG1lc3NhZ2UgYXMgdG8gd2h5IGJsaSBuZWVkcyB0
aG9zZSBtb2RzIHJhdGhlciB0aGFuCj4gPiAibm90IGZ1bmN0aW9ucyBwcm9wZXJseSIuIERldGFp
bCB0aGF0IGl0IG5lZWRzIHRvIGlkZW50aWZ5IHBhcnRpdGlvbnMuCj4KPiBJIGNhbiBkbyB0aGF0
Lgo+IGJsaSB0cmllcyB0byByZWFkIHRoZSBVVUlEIG9mIHRoZSBFU1AvdGhlIHBhcnRpdGlvbiBH
cnViIHdhcyBsb2FkZWQKPiBmcm9tLiBJZiB0aGF0IGlzIG5vdCBHUFQgb3Igb3RoZXJ3aXNlIG5v
dCByZWFjaGFibGUsIHRoZW4gaXQgZG9lcyBub3QKPiBzZXQgdGhlIGNvcnJlc3BvbmRpbmcgRUZJ
IHZhcmlhYmxlLCBidXQgYwoKWWVhaCwgbW9yZSBvciBsZXNzIGxpa2UgdGhhdCBtYWtlcyBzZW5z
ZSBmb3IgbWUuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
