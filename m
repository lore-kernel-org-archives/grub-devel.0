Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2FC0CE810B9
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 10:08:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlRTF-0005Kz-Q1; Wed, 27 Sep 2023 06:08:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlRTB-0005KY-44
 for grub-devel@gnu.org; Wed, 27 Sep 2023 06:08:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlRT8-0005AB-PV
 for grub-devel@gnu.org; Wed, 27 Sep 2023 06:08:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36430 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203575AbjI0KI1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 27 Sep 2023 12:08:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Sep 2023 12:08:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Wu, Fei" <fei2.wu@intel.com>
Cc: grub-devel@gnu.org, agraf@suse.de,
 Alistair Francis <alistair.francis@wdc.com>, atishp@rivosinc.com
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
Message-ID: <20230927100826.jeq7cpynjene35zp@tomti.i.net-space.pl>
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
 <97936b34-d2cc-dd3d-c8ee-e40a996c1cb8@intel.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <97936b34-d2cc-dd3d-c8ee-e40a996c1cb8@intel.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

QWRkaW5nIEF0aXNoLi4uCgpPbiBXZWQsIFNlcCAyNywgMjAyMyBhdCAwMjoxNjo0MFBNICswODAw
LCBXdSwgRmVpIHdyb3RlOgo+IE9uIDkvMjUvMjAyMyA0OjUxIFBNLCBXdSwgRmVpIHdyb3RlOgo+
ID4gSGkgQWxsLAo+ID4KPiA+IEknbSBlbmFibGluZyBQQ0llIHBhc3N0aHJvdWdoIG9uIHFlbXUg
cmlzY3YsIHRoZSBwaHlzaWNhbCBtZW1vcnkKPiA+IHJhbmdlIGJldHdlZW4gM0dCIGFuZCA0R0Ig
aXMgcmVzZXJ2ZWQuIFRoZXJlZm9yZSBpZiBndWVzdCBoYXMgNEdCIHJhbSwKPiA+IHR3byByYW5n
ZXMgYXJlIGNyZWF0ZWQgYXMgWzJHLCAzRykgYW5kIFs0RywgN0cpLiBNb3JlIGRldGFpbHMgY2Fu
IGJlCj4gPiBmb3VuZCBoZXJlOgo+ID4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsL0NBS21x
eUtNdEF6dDVzYUNVTWQ0dlhZZmdBUWlicHpRSkFodFRTdVNiK3llS2hjWXBmd0BtYWlsLmdtYWls
LmNvbS9ULwo+ID4KPiA+IFdoZW4gcnVuIGdydWIuZWZpIGZyb20gdWVmaSBzaGVsbCwgYSByZWxv
Y2F0aW9uIHByb2JsZW0gaGFwcGVuZWQgaW4KPiA+IGdydWJfYXJjaF9kbF9yZWxvY2F0ZV9zeW1i
b2xzKCkgb2YgZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvZGwuYzoKPiA+Cj4gPiAgICAgICAgIGNhc2Ug
Ul9SSVNDVl9DQUxMOgo+ID4gICAgICAgICBjYXNlIFJfUklTQ1ZfQ0FMTF9QTFQ6Cj4gPiAgICAg
ICAgICAgewo+ID4gICAgICAgICAgICAgZ3J1Yl91aW50MzJfdCAqYWJzX3BsYWNlID0gcGxhY2U7
Cj4gPiAgICAgICAgICAgICBncnViX3NzaXplX3Qgb2ZmID0gc3ltX2FkZHIgLSAoZ3J1Yl9hZGRy
X3QpIHBsYWNlOwo+ID4gICAgICAgICAgICAgZ3J1Yl91aW50MzJfdCBoaTIwLCBsbzEyOwo+ID4K
PiA+ICAgICAgICAgICAgIGlmIChvZmYgIT0gKGdydWJfaW50MzJfdCkgb2ZmKQo+ID4gICAgICAg
ICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX01PRFVMRSwgInJlbG9jYXRp
b24KPiA+IG92ZXJmbG93Iik7Cj4gPgo+ID4gSXQgcmVxdWlyZXMgYG9mZicgaW4gdGhlIHJhbmdl
IG9mIGludDMyLCBidXQgaXQncyBub3QgZW5mb3JjZWQgc2luY2UgdGhlCj4gPj4gNEdCIG1lbW9y
eSBjYW4gYmUgdXNlZC4gSSdtIG5vdCBmYW1pbGlhciB3aXRoIGdydWIsIGJ1dCB0aGlzIHBhdGNo
IGRvZXMKPiA+IHdvcmsgZm9yIG1lOgo+ID4KPiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9yaXNjdjY0
L2VmaS9tZW1vcnkuaAo+ID4gKysrIGIvaW5jbHVkZS9ncnViL3Jpc2N2NjQvZWZpL21lbW9yeS5o
Cj4gPiBAQCAtMSw2ICsxLDYgQEAKPiA+ICAjaWZuZGVmIEdSVUJfTUVNT1JZX0NQVV9IRUFERVIK
PiA+ICAjaW5jbHVkZSA8Z3J1Yi9lZmkvbWVtb3J5Lmg+Cj4gPgo+ID4gLSNkZWZpbmUgR1JVQl9F
RklfTUFYX1VTQUJMRV9BRERSRVNTIDB4ZmZmZmZmZmZmZmZmVUxMCj4gPiArI2RlZmluZSBHUlVC
X0VGSV9NQVhfVVNBQkxFX0FERFJFU1MgMHhmZmZmZmZmZlVMTAo+ID4KPiBBbnlvbmUgY2FuIGhl
bHAgdGFrZSBhIGxvb2s/IEkgd2lsbCBzZW5kIGl0IG91dCBmb3IgcmV2aWV3IGlmIHRoaXMgaXMK
PiB0aGUgcmlnaHQgZml4Lgo+Cj4gVGhlIHRlc3QgSSBoYXZlIGRvbmUgYWdhaW5zdCBjb21taXQg
ZGIxZmFlZGNjOgo+Cj4gcWVtdS1zeXN0ZW0tcmlzY3Y2NCAtbm9ncmFwaGljIFwKPiAgLU0gdmly
dCxwZmxhc2gwPXBmbGFzaDAscGZsYXNoMT1wZmxhc2gxLGFjcGk9b2ZmIFwKPiAgLW0gM0cgLXNt
cCAyIFwKPiAgLWJsb2NrZGV2Cj4gbm9kZS1uYW1lPXBmbGFzaDAsZHJpdmVyPWZpbGUscmVhZC1v
bmx5PW9uLGZpbGVuYW1lPVJJU0NWX1ZJUlRfQ09ERS5mZCBcCj4gIC1ibG9ja2RldiBub2RlLW5h
bWU9cGZsYXNoMSxkcml2ZXI9ZmlsZSxmaWxlbmFtZT1SSVNDVl9WSVJUX1ZBUlMuZmQgXAo+ICAt
ZGV2aWNlIHZmaW8tcGNpLGhvc3Q9MDE6MDAuMCAtZGV2aWNlIHZmaW8tcGNpLGhvc3Q9MDE6MDAu
MSBcCj4gIC1kZXZpY2UgdmlydGlvLWJsay1kZXZpY2UsZHJpdmU9aGQwIFwKPiAgLWRyaXZlIGZp
bGU9ZmF0OnJ3Oi9ob21lL3d1ZmVpL3NyYy9mYXQsaWQ9aGQwCj4KPiB0aGVuIHJ1biBncnVicmlz
Y3Y2NC5lZmkgb24gdWVmaSBzaGVsbDoKPgo+IEZTMDpcPiBncnVicmlzY3Y2NC5lZmkKPiAuLi4K
PiBQcm90ZWN0VWVmaUltYWdlQ29tbW9uIC0gMHhCRUQ5RTU0MAo+ICAgLSAweDAwMDAwMDAwQkRD
Q0IwMDAgLSAweDAwMDAwMDAwMDA0REYwMDAKPiBTZXRVZWZpSW1hZ2VNZW1vcnlBdHRyaWJ1dGVz
IC0gMHgwMDAwMDAwMEJEQ0NCMDAwIC0gMHgwMDAwMDAwMDAwMDAxMDAwCj4gKDB4MDAwMDAwMDAw
MDAwNDAwMCkKPiBDcHVTZXRNZW1vcnlBdHRyaWJ1dGVzOiBTZXQgbWVtb3J5IGF0dHJpYnV0ZXMg
bm90IHN1cHBvcnRlZCB5ZXQKPiBTZXRVZWZpSW1hZ2VNZW1vcnlBdHRyaWJ1dGVzIC0gMHgwMDAw
MDAwMEJEQ0NDMDAwIC0gMHgwMDAwMDAwMDAwMDBDMDAwCj4gKDB4MDAwMDAwMDAwMDAyMDAwMCkK
PiBDcHVTZXRNZW1vcnlBdHRyaWJ1dGVzOiBTZXQgbWVtb3J5IGF0dHJpYnV0ZXMgbm90IHN1cHBv
cnRlZCB5ZXQKPiBTZXRVZWZpSW1hZ2VNZW1vcnlBdHRyaWJ1dGVzIC0gMHgwMDAwMDAwMEJEQ0Q4
MDAwIC0gMHgwMDAwMDAwMDAwNEQyMDAwCj4gKDB4MDAwMDAwMDAwMDAwNDAwMCkKPiBDcHVTZXRN
ZW1vcnlBdHRyaWJ1dGVzOiBTZXQgbWVtb3J5IGF0dHJpYnV0ZXMgbm90IHN1cHBvcnRlZCB5ZXQK
PiBJbnN0YWxsUHJvdG9jb2xJbnRlcmZhY2U6IDc1MkYzMTM2LTRFMTYtNEZEQy1BMjJBLUU1RjQ2
ODEyRjRDQSA4M0ZGRjcyMAo+IENwdVNldE1lbW9yeUF0dHJpYnV0ZXM6IFNldCBtZW1vcnkgYXR0
cmlidXRlcyBub3Qgc3VwcG9ydGVkIHlldAo+IHJlbG9jYXRpb24gb3ZlcmZsb3cKPiBBYm9ydGVk
LiBQcmVzcyBhbnkga2V5IHRvIGV4aXQKPgo+IFRoYW5rcywKPiBGZWkuCj4gPiBBbnkgY29tbWVu
dHM/Cj4gPgo+ID4gVGhhbmtzLAo+ID4gRmVpLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
