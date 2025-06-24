Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21EF9C77B7F
	for <grub-devel@archiver.kernel.org>; Tue, 24 Jun 2025 15:48:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uU5sn-0001gw-AL; Tue, 24 Jun 2025 11:48:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uU5sl-0001gj-4R
 for grub-devel@gnu.org; Tue, 24 Jun 2025 11:48:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uU5si-0000wd-JG
 for grub-devel@gnu.org; Tue, 24 Jun 2025 11:48:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40290 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1100502AblFXPsQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 24 Jun 2025 17:48:16 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 24 Jun 2025 17:48:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] loader/efi/linux: Correctly terminate LoadOptions field
Message-ID: <20250624154815.ct5yrcfm74c6more@tomti.i.net-space.pl>
References: <20250624080116.192089-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250624080116.192089-1-frediano.ziglio@cloud.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gVHVlLCBKdW4gMjQsIDIwMjUgYXQgMDk6MDE6MTRBTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IElmIGEgc2ltcGxlIHN0cmluZyBmb3IgYXJndW1lbnRz
IGFyZSBwYXNzZWQgaXQgc2hvdWxkIGJlIE5VTAo+IHRlcm1pbmF0ZWQuIFRoaXMgaXMgdHJ1ZSBm
b3Igb3RoZXIgY29kZSBidXQgbm90IGZvciAibGludXgiCj4gY29tbWFuZC4KPiBTaWduZWQtb2Zm
LWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Cj4gLS0tCj4g
Q2hhbmdlcyBzaW5jZSB2MQo+IC0gcmVtb3ZlIHVzZWxlc3MgYXNzaWdubWVudC4KPiAtLS0KPiAg
Z3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDEzICsrKysrKystLS0tLS0KPiAgMSBmaWxl
IGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGlu
dXguYwo+IGluZGV4IDc4ZWEwN2NhOC4uMGMxNGY2ZDhmIDEwMDY0NAo+IC0tLSBhL2dydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5j
Cj4gQEAgLTE5MCw3ICsxOTAsNyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdy
dWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCj4gICAgZ3J1Yl9l
ZmlfYm9vdF9zZXJ2aWNlc190ICpiOwo+ICAgIGdydWJfZWZpX3N0YXR1c190IHN0YXR1czsKPiAg
ICBncnViX2VmaV9sb2FkZWRfaW1hZ2VfdCAqbG9hZGVkX2ltYWdlOwo+IC0gIGludCBsZW47Cj4g
KyAgZ3J1Yl9zaXplX3QgbGVuOwoKSXMgaXQgcmVhbGx5IG5lZWQ/IElmIHllcyB0aGlzIGNoYW5n
ZSBzaG91bGQgYmUgZXhwbGFpbmVkIGluCnRoZSBjb21taXQgbWVzc2FnZS4KCj4gICAgbWVtcGF0
aCA9IGdydWJfbWFsbG9jICgyICogc2l6ZW9mIChncnViX2VmaV9tZW1vcnlfbWFwcGVkX2Rldmlj
ZV9wYXRoX3QpKTsKPiAgICBpZiAoIW1lbXBhdGgpCj4gQEAgLTIyMywxNiArMjIzLDE3IEBAIGdy
dWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXpl
X3Qgc2l6ZSwgY2hhciAqYXJncykKPiAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZJ
Uk1XQVJFLCAibWlzc2luZyBsb2FkZWRfaW1hZ2UgcHJvdG8iKTsKPiAgICAgICAgZ290byB1bmxv
YWQ7Cj4gICAgICB9Cj4gLSAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IGxlbiA9
Cj4gLSAgICAoZ3J1Yl9zdHJsZW4gKGFyZ3MpICsgMSkgKiBzaXplb2YgKGdydWJfZWZpX2NoYXIx
Nl90KTsKPiArICBsZW4gPSAoZ3J1Yl9zdHJsZW4gKGFyZ3MpICsgMSkgKiBzaXplb2YgKGdydWJf
ZWZpX2NoYXIxNl90KTsKPiAgICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucyA9Cj4gICAgICBn
cnViX2VmaV9hbGxvY2F0ZV9hbnlfcGFnZXMgKEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4p
KTsKPiAgICBpZiAoIWxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zKQo+ICAgICAgcmV0dXJuIGdy
dWJfZXJybm87Cj4KPiAtICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplID0KPiAtICAg
IDIgKiBncnViX3V0ZjhfdG9fdXRmMTYgKGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zLCBsZW4s
Cj4gLQkJCSAgICAoZ3J1Yl91aW50OF90ICopIGFyZ3MsIGxlbiwgTlVMTCk7Cj4gKyAgbGVuID0g
Z3J1Yl91dGY4X3RvX3V0ZjE2IChsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucywgbGVuLAo+ICsJ
CQkgICAgKGdydWJfdWludDhfdCAqKSBhcmdzLCAoZ3J1Yl9zaXplX3QpIC0xLCBOVUxMKTsKPiAr
ICAvKiBOVUwgdGVybWluYXRlICovCj4gKyAgKChncnViX2VmaV9jaGFyMTZfdCopbG9hZGVkX2lt
YWdlLT5sb2FkX29wdGlvbnMpW2xlbisrXSA9IDA7CgpJbmNvcnJlY3RseSBmb3JtYXR0ZWQgY2Fz
dC4uLgoKKChncnViX2VmaV9jaGFyMTZfdCAqKSBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucylb
bGVuKytdID0gMDsKCj4gKyAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IGxlbiAq
IHNpemVvZiAoZ3J1Yl9lZmlfY2hhcjE2X3QpOwoKSW4gZ2VuZXJhbCBJIGFtIG5vdCBoYXBweSB3
aXRoIHRoZSBjb2RlIHNodWZmbGluZyB3aGljaCB5b3UgYXJlIGRvaW5nIGluCnRoaXMgcGF0Y2gu
IFlvdSBoYXZlIHR3byBvcHRpb25zIGhlcmU6IHlvdSBzaG91bGQgZXhwbGFpbiBpbiB0aGUgY29t
bWl0Cm1lc3NhZ2Ugd2h5IHRoZSBzaHVmZmxpbmcgaXMgbmVlZGVkIG9yIHNwbGl0IHBhdGNoIGlu
dG8gdHdvIGFuZCBkbwpyZXF1aXJlZCBzaHVmZmxpbmcsIHdpdGggcHJvcGVyIGNvbW1pdCBtZXNz
YWdlLCBpbiB0aGUgZmlyc3Qgb25lIGFuZCBhZGQKTlVMIHRlcm1pbmF0b3IgaW4gdGhlIHNlY29u
ZC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
