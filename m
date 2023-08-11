Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D260EB64DD
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 08:28:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUNUe-0000LN-QJ; Fri, 11 Aug 2023 04:27:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qUNUc-0000L1-31
 for grub-devel@gnu.org; Fri, 11 Aug 2023 04:27:34 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qUNUZ-00077e-RB
 for grub-devel@gnu.org; Fri, 11 Aug 2023 04:27:33 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qUNUE-001XNH-Bj; Fri, 11 Aug 2023 10:27:10 +0200
Received: from ip5b40320d.dynamic.kabel-deutschland.de ([91.64.50.13]
 helo=[192.168.178.58]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qUNUE-002AeE-5V; Fri, 11 Aug 2023 10:27:10 +0200
Message-ID: <30bffa07ee72f2d054c4d951131d2405f7dd246a.camel@physik.fu-berlin.de>
Subject: Re: GRUB unexpected trap in Itanium
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Pedro Miguel Justo <pmsjt@texair.net>, The development of GNU GRUB
 <grub-devel@gnu.org>
Cc: debian-ia64 <debian-ia64@lists.debian.org>, Frank Scheiner
 <frank.scheiner@web.de>, Oliver Steffen <osteffen@redhat.com>
Date: Fri, 11 Aug 2023 10:27:09 +0200
In-Reply-To: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
References: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.64.50.13
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

SGVsbG8gUGVkcm8hCgpPbiBGcmksIDIwMjMtMDgtMTEgYXQgMDA6MTEgKzAwMDAsIFBlZHJvIE1p
Z3VlbCBKdXN0byB3cm90ZToKPiBJdCBzZWVtcyBhcyBhIHJlY2VudCBjaGFuZ2UgaGFzIGNhdXNl
ZCBhIHJlZ3Jlc3Npb24gb24gSXRhbml1bSAoaWE2NCksIHJlbmRlcmluZyB0aGUgcGxhdGZvcm0g
dW5ib290YWJsZS4gR1JVQiB3aWxsIGNyYXNoIHZlcnkgZWFybHkgd2l0aDoKPiAKPiAKPiBgYGAK
PiBXZWxjb21lIHRvIEdSVUIhCj4gCj4gNyAwIDB4MDAwMDZCIDB4MDAwMDAwMDAwMDAwMDAxRSB1
bmV4cGVjdGVkIHRyYXAKPiA3IDAgMHgwMDAwNjYgMHgwMDAwMDAwMDAwMDAwMDFFIHRyYXAgdGFr
ZW4sIG51bWJlciBpbiBleHQgUEUKPiA3IDAgMHgwMDAwM0MgMHgwMDAwMDAwMDAwMDA1QTAwIHRy
YXAgdGFrZW4sIG9mZnNldCBpbiBleHQgUEUKPiBgYGAKPiAKPiBJIGhhdmUgYmlzZWN0ZWQgdGhl
IGlzc3VlIGFuZCBpdCByZXN1bHRlZCBpbnRvIHRoZSBmb2xsb3dpbmcgY2hhbmdlOgo+IAo+IGBg
YAo+IDA2ZWRkNDBkYjc2YmI3ODQ1N2FjMjYxNTZlZDVmN2I2MjM4MWJiZTggaXMgdGhlIGZpcnN0
IGJhZCBjb21taXQKPiBjb21taXQgMDZlZGQ0MGRiNzZiYjc4NDU3YWMyNjE1NmVkNWY3YjYyMzgx
YmJlOAo+IEF1dGhvcjogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Cj4gRGF0
ZTogICBGcmkgTWF5IDI2IDEzOjM1OjQzIDIwMjMgKzAyMDAKPiAKPiAgICAgZ3VpZDogVW5pZnkg
R1VJRCB0eXBlcwo+ICAgICAKPiAgICAgVGhlcmUgYXJlIDMgaW1wbGVtZW50YXRpb25zIG9mIGEg
R1VJRCBpbiBHUlVCLiBSZXBsYWNlIHRoZW0gd2l0aAo+ICAgICBhIGNvbW1vbiBvbmUsIHBsYWNl
ZCBpbiB0eXBlcy5oLgo+ICAgICAKPiAgICAgSXQgdXNlcyB0aGUgInBhY2tlZCIgZmxhdm9yIG9m
IHRoZSBHVUlEIHN0cnVjdHMsIHRoZSBhbGlnbm1lbnQgYXR0cmlidXRlCj4gICAgIGlzIGRyb3Bw
ZWQsIHNpbmNlIGl0IGlzIG5vdCByZXF1aXJlZC4KPiAgICAgCj4gICAgIFNpZ25lZC1vZmYtYnk6
IE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgo+ICAgICBSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiBgYGAKClRoYW5rcyBmb3Ig
YmlzZWN0aW5nIHRoaXMuIFBsZWFzZSBhbHdheXMgbWFrZSBzdXJlIHRvIENDIHRoZSBvcmlnaW5h
bCBhdXRob3Igb2YKdGhlIHBhdGNoIHNvIGhlIGJlY29tZXMgYXdhcmUgb2YgdGhlIGJyZWFrYWdl
IHRoYXQgd2FzIGludHJvZHVjZWQgYnkgaGlzIHBhdGNoLgoKQWRyaWFuCgotLSAKIC4nJ2AuICBK
b2huIFBhdWwgQWRyaWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFuIERldmVsb3BlcgpgLiBgJyAg
IFBoeXNpY2lzdAogIGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAwMDA2IDc0
MjYgM0IzNyBGNUI1IEY5MTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
