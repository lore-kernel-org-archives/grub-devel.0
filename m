Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA589CCD1A5
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:43:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNrr-0000yS-IE; Tue, 21 Oct 2025 21:42:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rodolfosilva2@tutanota.com>)
 id 1vBKvV-0001fn-Js
 for grub-devel@gnu.org; Tue, 21 Oct 2025 18:33:57 -0400
Received: from mail.w13.tutanota.de ([185.205.69.213])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rodolfosilva2@tutanota.com>)
 id 1vBKvS-00050M-Qy
 for grub-devel@gnu.org; Tue, 21 Oct 2025 18:33:57 -0400
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
 by mail.w13.tutanota.de (Postfix) with ESMTP id 9DC68D35DE03
 for <grub-devel@gnu.org>; Wed, 22 Oct 2025 00:33:49 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1761086029; 
 s=s1; d=tutanota.com;
 h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender;
 bh=9vnrA1DPEfvHqdJAwNqrmpokucHhyVIT3+9zweiXsLw=;
 b=rCyhB5OfDIrLRimpHW8VSE5aYSSYIG7hNigJKtjcKsU9Q/6R1cJQLcOq8ef9wpPk
 QfRIfRat8XEP8TwM+pW4m/9qfohoomy85mR27dXntJU3I3pjN80pHNvfZreSXtNv091
 8KlTLLNIYZswlt74bNJ1NOFiUByTrv2rDPVOB4g0JGigzFyRrlg/kJS84TxEWLqoOaY
 6Xvh2IoYh14oqlfVDF5NnMEVQWpjKnnOr8G1g3JlGIYpdARDzevQQvkk0mceIZ6EDm6
 pSxl07OR8KYLSP/8NlhIDbo3mHTxNNk9Tzp3AbLaeXsNeBB1dXXHgunardueDNfhXf0
 oYjAuOsdLg==
Date: Wed, 22 Oct 2025 00:33:49 +0200 (CEST)
To: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Message-ID: <Oc7u2gK--F-9@tutanota.com>
In-Reply-To: <aO/Q499R6Ata5/j+@tomti.i.net-space.pl>
References: <aKh8nBqM6go+xNKo@tomti.i.net-space.pl>
 <aN6xVc+IKdPkUEPf@tomti.i.net-space.pl>
 <aO/Q499R6Ata5/j+@tomti.i.net-space.pl>
Subject: Re: GRUB 2.14 release
MIME-Version: 1.0
Received-SPF: pass client-ip=185.205.69.213;
 envelope-from=rodolfosilva2@tutanota.com; helo=mail.w13.tutanota.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 21 Oct 2025 21:42:18 -0400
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
From: Rodolfo Silva via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: rodolfosilva2@tutanota.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW55IHVwZGF0ZSBvbiByZWxlYXNlIGRhdGXCoCA/CgotLSAKIFNlY3VyZWQgd2l0aCBUdXRhIE1h
aWw6IAogaHR0cHM6Ly90dXRhLmNvbS9mcmVlLWVtYWlsCgoKT2N0IDE1LCAyMDI1LCAxNjo1MiBi
eSBncnViLWRldmVsQGdudS5vcmc6Cgo+IE9uIFRodSwgT2N0IDAyLCAyMDI1IGF0IDA3OjA3OjMz
UE0gKzAyMDAsIERhbmllbCBLaXBlciB3cm90ZToKPgo+PiBPbiBGcmksIEF1ZyAyMiwgMjAyNSBh
dCAwNDoyMDoxMlBNICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4+ID4gSGksCj4+ID4KPj4g
PiBJdCBpcyB0aW1lIHRvIHN0YXJ0IHBsYW5uaW5nIDIuMTQgcmVsZWFzZS4gU2FkbHkgb25jZSBh
Z2FpbiB3ZSBhcmUgYmVoaW5kIHRoZQo+PiA+IHNjaGVkdWxlIG1vc3RseSBkdWUgdG8gbGFjayBv
ZiByZXNvdXJjZXMuIEkgZG8gbm90IGxpa2UgaXQgYnV0IGl0IGlzIHdoYXQgaXQKPj4gPiBpcy4g
SSBhbSB3b3JraW5nIG9uIGltcHJvdmluZyBzaXR1YXRpb24gYnV0IGl0IGdvZXMgc2xvdy4gVGhv
dWdoIHRoZXJlIGlzCj4+ID4gYSBjaGFuY2UgZm9yIHNvbWUgaW1wcm92ZW1lbnRzIGFmdGVyIDIu
MTQgcmVsZWFzZS4uLgo+PiA+Cj4+ID4gQW55d2F5LCBhdCB0aGlzIHBvaW50IEkgd2FudCB0byBz
dG9wIGdldHRpbmcgbWFqb3IgZmVhdHVyZXMgZXhjZXB0IG9uZXMgd2hpY2gKPj4gPiBhcmUgY3Vy
cmVudGx5IHVuZGVyIHJldmlldywgZS5nLiBBcHBlbmRlZCBTaWduYXR1cmUgU2VjdXJlIEJvb3Qg
U3VwcG9ydCBmb3IKPj4gPiBQb3dlclBDLiBUaG91Z2ggSSBhbSBzdGlsbCBoYXBweSB0byBnZXQg
bWlub3IgZml4ZXMgYW5kIGNsZWFudXBzLgo+PiA+Cj4+ID4gQXQgdGhpcyBwb2ludCBJIGFtIGFp
bWluZyBhdCBmb2xsb3dpbmcgZGF0ZXM6Cj4+ID4gICAtIGNvZGUgZnJlZXplIGFuZCByYzEgY3V0
OiAzcmQgb2YgT2N0b2JlciAyMDI1LAo+PiA+ICAgLSBHUlVCIDIuMTQgcmVsZWFzZTogN3RoIG9m
IE5vdmVtYmVyIDIwMjUuCj4+Cj4+IER1ZSB0byBtaXNzaW5nIHNvbWUgaW1wb3J0YW50IHBhdGNo
ZXMgZGVsYXlpbmcgYWxsIHRoaW5ncyBhdCBsZWFzdCBhIHdlZWsuLi4KPj4KPgo+IFlvdSBjYW4g
ZXhwZWN0IHJjMSBjdXQgbmV4dCB3ZWVrLi4uCj4KPiBEYW5pZWwKPgo+IF9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCj4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
