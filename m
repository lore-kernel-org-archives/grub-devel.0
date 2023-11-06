Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 39362C4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 18:24:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r04Gu-0001hw-QA; Mon, 06 Nov 2023 13:24:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r04Gt-0001hi-Ga
 for grub-devel@gnu.org; Mon, 06 Nov 2023 13:24:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r04Gq-0004wG-Az
 for grub-devel@gnu.org; Mon, 06 Nov 2023 13:24:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60708 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203138AbjKFSYR (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Nov 2023 19:24:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Nov 2023 19:24:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] gzio: Avoid spurious failures
Message-ID: <20231106182416.qjkfxyiuoew7y7wo@tomti.i.net-space.pl>
References: <20231031182752.83117-1-jandryuk@gmail.com>
 <CAEaD8JMyK2pREqto2G_kuQsWLjMryW+sqh5nvDiT+x+TQ5Zc9g@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMyK2pREqto2G_kuQsWLjMryW+sqh5nvDiT+x+TQ5Zc9g@mail.gmail.com>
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDg6NTM6NDFQTSArMDEwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gT24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgNzoyOOKAr1BN
IEphc29uIEFuZHJ5dWsgPGphbmRyeXVrQGdtYWlsLmNvbT4gd3JvdGU6Cj4gPgo+ID4gZ3J1Yl9n
emlvX3JlYWRfcmVhbCgpIHVzZXMgZ3J1Yl9lcnJubyB0byBpZGVudGlmeSBkZWNvbXByZXNzaW9u
IGZhaWx1cmVzCj4gPiB3aGVuIHRoZSBmdW5jdGlvbiBjb21wbGV0ZXMuICBJdHMgY2FsbGVlcyBp
biBnemlvLmMgYXJlIHZvaWQtcmV0dXJuaW5nCj4gPiBmdW5jdGlvbnMgdGhhdCBzZXQgZ3J1Yl9l
cnJubyBvbiB0aGVpciBleGl0IHBhdGhzLgo+ID4KPiA+IEEgRmVkb3JhIDM4IG1hY2hpbmUgd2Fz
IG9ic2VydmVkIHRvIGZhaWwgYG11bHRpYm9vdDIgL3hlbi5nemAgd2l0aAo+ID4gInByZW1hdHVy
ZSBlbmQgb2YgZmlsZSIuICB4ZW4uZ3ogd2FzIHdlbGwgZm9ybWVkIGFuZCBjb3VsZCBiZQo+ID4g
c3VjY2Vzc2Z1bGx5IGd1bnppcC1lZCBpbiBMaW51eC4KPiA+Cj4gPiBUaGUgVFBNIGlzIGZsYWt5
IGFuZCBwcm9kdWNlcyBlcnJvcnMgd2hlbiB0aGUgdmVyaWZpZXIgdHJpZXMgdG8gZXh0ZW5kCj4g
PiBQQ1JzIHdpdGggbWVhc3VyZW1lbnRzLiAgTG9ncyBzaG93ICJVbmtvd24gVFBNIGVycm9yIiBh
bmQgZ3J1Yl9lcnJubyBpcwo+ID4gc2V0IHRvIEdSVUJfRVJSX1VOS05PV05fREVWSUNFLiAgVGhp
cyBwcmUtZXhpc3RpbmcgZ3J1Yl9lcnJubyBjYXVzZXMgYW4KPiA+IG90aGVyd2lzZSBzdWNjZXNz
ZnVsIGdydWJfZ3ppb19yZWFkX3JlYWwoKSBjYWxsIHRvIHJldHVybiBlcnJvci4KPiBUaGlzIGJ1
cyBpcyBsaWtlbHkgdG8gY3JlYXRlIG90aGVyIHByb2JsZW1zIGFzIHdlbGwuIFdoeSBub3QgZml4
IGl0Pwo+IElmIHRoaXMgZXJyb3IgaXMgbWVhbnQgdG8gYmUgaWdub3JlZCByYXRoZXIgdGhhbiBz
dG9wIGxvYWRpbmcsIHRoZW4gaXQKPiBzaG91bGQgYmUgZGlzY2FyZGVkIGVhcmx5LCBwb3NzaWJs
eSBwcmludGVkLiBJZiBpdCBzaG91bGQgc3RvcCBsb2FkaW5nCj4gdGhlbiB0aGlzIHNob3VsZCBy
ZWFsbHkgc3RvcCBhbmQgbm90IGV2ZW4gZ2V0IGhlcmUKCkphc29uLCB0aGlzIG1ha2VzIG1lIHdv
bmRlciB3aGF0IEdSVUIgdmVyc2lvbiB5b3UgdXNlLiBEbyB5b3UgaGF2ZSB0aGlzCmNvbW1pdCBh
ZmRlZjRhNTYgKHRwbTogRW5hYmxlIGJvb3QgZGVzcGl0ZSB1bmtub3duIGZpcm13YXJlIGZhaWx1
cmUpPwpJIGFtIG5vdCBzdXJlIEkgZGlkIG5vdCBhc2sgeW91IGFib3V0IHRoaXMgZWFybGllci4u
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
