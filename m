Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3CCFEC282CD
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 22:09:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toV0Y-00064U-I3; Sat, 01 Mar 2025 17:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1toV0W-00063v-6X
 for grub-devel@gnu.org; Sat, 01 Mar 2025 17:08:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1toV0U-00036u-H5
 for grub-devel@gnu.org; Sat, 01 Mar 2025 17:08:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53318 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2194953AblCAWIV (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 1 Mar 2025 23:08:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 1 Mar 2025 23:08:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v4 5/6] commands/ls: Print full paths for file args
Message-ID: <20250301220819.atp3c4ycklukrhmv@tomti.i.net-space.pl>
References: <cover.1736132547.git.development@efficientek.com>
 <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
 <20250224171459.qublm3dahydsdehp@tomti.i.net-space.pl>
 <20250227002832.6855626e@crass-HP-ZBook-15-G2>
 <20250227162729.npxhlilwvxidko3z@tomti.i.net-space.pl>
 <20250301155425.0d5c8ce0@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250301155425.0d5c8ce0@crass-HP-ZBook-15-G2>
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

T24gU2F0LCBNYXIgMDEsIDIwMjUgYXQgMDM6NTQ6MjVQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gVGh1LCAyNyBGZWIgMjAyNSAxNzoyNzoyOSArMDEwMCA+IERhbmllbCBLaXBl
ciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPiBPbiBUaHUsIEZlYiAyNywgMjAyNSBh
dCAxMjoyODozMUFNIC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+ID4gT24gTW9uLCAy
NCBGZWIgMjAyNSAxODoxNDo1OSArMDEwMCBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2Uu
cGw+IHdyb3RlOgo+ID4gPiA+IE9uIE1vbiwgSmFuIDA2LCAyMDI1IGF0IDAxOjAyOjQzQU0gLTA2
MDAsIEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gPiA+ID4gRm9yIGFyZ3VtZW50cyB0aGF0IGFy
ZSBwYXRocyB0byBmaWxlcywgcHJpbnQgdGhlIGZ1bGwgcGF0aCBvZiB0aGUgZmlsZS4KPiA+ID4g
PiA+Cj4gPiA+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRA
ZWZmaWNpZW50ZWsuY29tPgo+ID4gPiA+ID4gLS0tCj4gPiA+ID4gPiAgZ3J1Yi1jb3JlL2NvbW1h
bmRzL2xzLmMgfCA4ICsrKysrLS0tCj4gPiA+ID4gPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0
aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiA+ID4gPiA+Cj4gPiA+ID4gPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwo+ID4gPiA+
ID4gaW5kZXggZTMzYzE2MTU4ZDYzLi4zODRkM2UzY2VkZTggMTAwNjQ0Cj4gPiA+ID4gPiAtLS0g
YS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwo+ID4gPiA+ID4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2xzLmMKPiA+ID4gPiA+IEBAIC05OCw2ICs5OCw3IEBAIHN0YXRpYyBpbnQKPiA+ID4gPiA+
ICBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGly
aG9va19pbmZvICppbmZvLAo+ID4gPiA+ID4gIAkJICB2b2lkICpkYXRhKQo+ID4gPiA+ID4gIHsK
PiA+ID4gPiA+ICsgIGNoYXIgKnBhdGhuYW1lID0gTlVMTDsKPiA+ID4gPiA+ICAgIHN0cnVjdCBn
cnViX2xzX2xpc3RfZmlsZXNfY3R4ICpjdHggPSBkYXRhOwo+ID4gPiA+ID4KPiA+ID4gPiA+ICAg
IGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09ICcuJykpCj4gPiA+ID4gPiBAQCAt
MTE3LDcgKzExOCw2IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBz
dHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCj4gPiA+ID4gPiAgICBpZiAoISBpbmZvLT5k
aXIpCj4gPiA+ID4gPiAgICAgIHsKPiA+ID4gPiA+ICAgICAgICBncnViX2ZpbGVfdCBmaWxlOwo+
ID4gPiA+ID4gLSAgICAgIGNoYXIgKnBhdGhuYW1lOwo+ID4gPiA+ID4KPiA+ID4gPiA+ICAgICAg
ICBpZiAoY3R4LT5kaXJuYW1lW2dydWJfc3RybGVuIChjdHgtPmRpcm5hbWUpIC0gMV0gPT0gJy8n
KQo+ID4gPiA+ID4gIAlwYXRobmFtZSA9IGdydWJfeGFzcHJpbnRmICgiJXMlcyIsIGN0eC0+ZGly
bmFtZSwgZmlsZW5hbWUpOwo+ID4gPiA+ID4gQEAgLTE0Myw3ICsxNDMsNiBAQCBwcmludF9maWxl
IChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICpp
bmZvLAo+ID4gPiA+ID4gICAgICAgIGVsc2UKPiA+ID4gPiA+ICAJZ3J1Yl94cHV0cyAoIj8/Pz8/
Pz8/Pz8/PyIpOwo+ID4gPiA+ID4KPiA+ID4gPiA+IC0gICAgICBncnViX2ZyZWUgKHBhdGhuYW1l
KTsKPiA+ID4gPiA+ICAgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiA+ID4gPiA+
ICAgICAgfQo+ID4gPiA+ID4gICAgZWxzZQo+ID4gPiA+ID4gQEAgLTE2NSw3ICsxNjQsMTAgQEAg
cHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhv
b2tfaW5mbyAqaW5mbywKPiA+ID4gPiA+ICAJCSAgICAgZGF0ZXRpbWUuZGF5LCBkYXRldGltZS5o
b3VyLAo+ID4gPiA+ID4gIAkJICAgICBkYXRldGltZS5taW51dGUsIGRhdGV0aW1lLnNlY29uZCk7
Cj4gPiA+ID4gPiAgICAgIH0KPiA+ID4gPiA+IC0gIGdydWJfcHJpbnRmICgiJXMlc1xuIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKPiA+ID4gPiA+ICsgIGdydWJfcHJpbnRmICgi
JXMlc1xuIiwgKGN0eC0+ZmlsZW5hbWUpID8gcGF0aG5hbWUgOiBmaWxlbmFtZSwKPiA+ID4gPgo+
ID4gPiA+ICIocGF0aG5hbWUgIT0gTlVMTCkgPyBwYXRobmFtZSA6IGZpbGVuYW1lIiB3b3VsZCBu
b3QgYmUgbW9yZSBuYXR1cmFsL2NvcnJlY3Q/Cj4gPiA+Cj4gPiA+IEkgdGhpbmsgdGhpcyBpcyBl
cXVpdmFsZW50LiBZZXMsIHRoaXMgZG9lcyBzZWVtIG1vcmUgaW50dWl0aXZlLiBEbyB5b3UKPiA+
ID4gd2FudCBtZSB0byB1cGRhdGUgYW5kIHNlbmQgYSB2NT8KPgo+IEFjdHVhbGx5LCBJJ20gd3Jv
bmcgaGVyZS4gSSBzaG91bGQndmUgcnVuIHRoZSBmaWxlc3lzdGVtIHRlc3RzIGluc3RlYWQKPiBv
ZiBqdXN0IHRyeWluZyB0byByZWFzb24gdGhyb3VnaCB0aGUgY29kZS4gVGhpcyBpcyBub3QgZXF1
aXZhbGVudCBhbmQKPiB0aGUgd2F5IEkgaGFkIGl0IG9yaWdpbmFsbHkgd2FzIGNvcnJlY3QuIFRo
ZSByZWFzb24gaXMgdGhhdCB3ZSBkbyBub3QKPiB3YW50IHRvIHByaW50IGEgZnVsbCBwYXRoIGZv
ciBmaWxlcyB0aGF0IGFyZSBsaXN0ZWQgZnJvbSBkaXJlY3RvcnkKPiByZWN1cnNpb24uIChwYXRo
bmFtZSAhPSBOVUxMKSBpcyB0cnVlIHdoZW4gd2UgYXJlIHByaW50aW5nIGEgbGlzdGluZyBvZgo+
IGEgZmlsZSwgYnV0IHRoYXQgbGlzdGluZyBjb3VsZCBiZSBiZWNhdXNlIGEgZnVsbCBwYXRoIHRv
IHRoZSBmaWxlIHdhcwo+IGdpdmVuIGFzIGFuIGFyZ3VtZW50IHRvIGxzIG9yIGJlY2F1c2UgbHMg
d2FzIGxpc3RpbmcgdGhlIGNvbnRlbnRzIG9mCj4gdGhlIGZpbGVzIHBhcmVudCBkaXJlY3Rvcnku
IEluIHRoZSBmb3JtZXIsIGN0eC0+ZmlsZW5hbWUgaXMgc2V0IGFuZCB3ZQo+IHdhbnQgdG8gcHJp
bnQgdGhlIGZ1bGwgcGF0aC4gSW4gdGhlIGxhdHRlciwgY3R4LT5maWxlbmFtZSBpcyBub3Qgc2V0
Cj4gYW5kIHdlIGRvIG5vdCB3YW50IHRvIHByaW50IHRoZSBmdWxsIHBhdGggYmVjYXVzZSB0aGUg
ZnVsbCBwYXRoIHRvIHRoZQo+IHBhcmVudCBkaXJlY3Rvcnkgd2lsbCBoYXZlIGJlZW4gcHJpbnRl
ZCBlYXJsaWVyLgoKU28sIEkgdGhpbmsgdGhpcyBncnViX3ByaW50ZigpIGNhbGwgYmVncyBmb3Ig
YSBmZXcgbGluZXMgb2YgY29tbWVudCB0aGVuLgpPdGhlcndpc2UgaXQgaXMgY29uZnVzaW5nLi4u
Cgo+IFNvIGlnbm9yZSB0aGUgdjUsIEknbGwgc2VuZCBhIHY2IHJldmVydGluZyB0aGlzIGNoYW5n
ZS4KCk9LLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
