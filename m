Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8067BC27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 17:15:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIAWN-000060-Rf; Fri, 14 Jun 2024 13:15:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIAWM-00005j-2Y
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:15:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIAWK-0003XR-Db
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:15:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37602 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188507AbkFNRPV (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 19:15:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 19:15:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] loader/efi/fdt: Add fdtdump command to access device
 tree
Message-ID: <20240614171520.ffi5o73nb66v5s4d@tomti.i.net-space.pl>
References: <20240612111229.737034-1-tobias.heider@canonical.com>
 <20240614160323.uy6wpkesyoz5z6xf@tomti.i.net-space.pl>
 <vnue6r4qzzg6wx42e4yqrwfgr3e7pmgtr2hlnatbplmc7ex4er@ssnjgk3hewrj>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <vnue6r4qzzg6wx42e4yqrwfgr3e7pmgtr2hlnatbplmc7ex4er@ssnjgk3hewrj>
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

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDY6MjY6MDBQTSArMDIwMCwgVG9iaWFzIEhlaWRlciB3
cm90ZToKPiBPbiBGcmksIEp1biAxNCwgMjAyNCBhdCAwNjowMzoyM1BNICswMjAwLCBEYW5pZWwg
S2lwZXIgd3JvdGU6Cj4gPiBPbiBXZWQsIEp1biAxMiwgMjAyNCBhdCAwMToxMjoyOFBNICswMjAw
LCBUb2JpYXMgSGVpZGVyIHdyb3RlOgo+ID4gPiBUaGUgZmR0ZHVtcCBjb21tYW5kIGFsbG93cyBk
dW1waW5nIGFyYml0cmFyeSBkZXZpY2UgdHJlZSBwcm9wZXJ0aWVzCj4gPiA+IGFuZCBzYXZpbmcg
dGhlbSB0byBhIHZhcmlhYmxlIHNpbWlsYXIgdG8gdGhlIHNtYmlvcyBjb21tYW5kLgo+ID4gPgo+
ID4gPiBUaGlzIGlzIHVzZWZ1bCBpbiBzY3JpcHRzIHdoZXJlIGZ1cnRoZXIgYWN0aW9ucyBzdWNo
IGFzIHNlbGVjdGluZyBhCj4gPiA+IGtlcm5lbCBvciBsb2FkaW5nIGFub3RoZXIgZGV2aWNlIHRy
ZWUgZGVwZW5kIG9uIHRoZSBjb21wYXRpYmxlIG9yCj4gPiA+IG1vZGVsIHZhbHVlcyBvZiB0aGUg
ZGV2aWNlIHRyZWUgcHJvdmlkZWQgYnkgdGhlIGZpcm13YXJlLgo+ID4gPgo+ID4gPiBGb3Igbm93
IG9ubHkgdGhlIHJvb3QgbGV2ZWwgcHJvcGVydGllcyBvZiB0aGUgZHRiIGFyZSBleHBvc2VkLgo+
ID4gPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBUb2JpYXMgSGVpZGVyIDx0b2JpYXMuaGVpZGVyQGNh
bm9uaWNhbC5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMg
fCA1MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQo+ID4gPiAgMSBmaWxl
IGNoYW5nZWQsIDUwIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+ID4KPiA+ID4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvZmR0LmMKPiA+ID4gaW5kZXggNDM5OTY0YjljLi44ZmEwYjNiMDkgMTAwNjQ0Cj4gPiA+IC0t
LSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jCj4gPiA+ICsrKyBiL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2ZkdC5jCj4gPiA+IEBAIC0xLDYgKzEsNyBAQAo+ID4gPiAgLyoKPiA+ID4gICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCj4gPiA+ICAgKiAgQ29weXJpZ2h0IChD
KSAyMDEzLTIwMTUgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+ID4gPiArICogIENv
cHlyaWdodCAoQykgMjAyNCAgICAgICBDYW5vbmljYWwsIEx0ZC4KPiA+ID4gICAqCj4gPiA+ICAg
KiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3Ig
bW9kaWZ5Cj4gPiA+ICAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKPiA+ID4gQEAgLTE4LDE1ICsxOSwxOCBAQAo+
ID4gPgo+ID4gPiAgI2luY2x1ZGUgPGdydWIvZmR0Lmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi9t
bS5oPgo+ID4gPiArI2luY2x1ZGUgPGdydWIvZW52Lmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi9l
cnIuaD4KPiA+ID4gICNpbmNsdWRlIDxncnViL2RsLmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi9j
b21tYW5kLmg+Cj4gPiA+ICsjaW5jbHVkZSA8Z3J1Yi9leHRjbWQuaD4KPiA+ID4gICNpbmNsdWRl
IDxncnViL2ZpbGUuaD4KPiA+ID4gICNpbmNsdWRlIDxncnViL2VmaS9lZmkuaD4KPiA+ID4gICNp
bmNsdWRlIDxncnViL2VmaS9mZHRsb2FkLmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi9lZmkvbWVt
b3J5Lmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi9jcHUvZWZpL21lbW9yeS5oPgo+ID4gPgo+ID4g
PiArc3RhdGljIHZvaWQgKmZ3X2ZkdDsKPiA+ID4gIHN0YXRpYyB2b2lkICpsb2FkZWRfZmR0Owo+
ID4gPiAgc3RhdGljIHZvaWQgKmZkdDsKPiA+ID4KPiA+ID4gQEAgLTM2LDYgKzQwLDEzIEBAIHN0
YXRpYyB2b2lkICpmZHQ7Cj4gPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVv
ZiAoRkRUX0FERFJfQ0VMTFNfU1RSSU5HKSArIFwKPiA+ID4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgc2l6ZW9mIChGRFRfU0laRV9DRUxMU19TVFJJTkcpKQo+ID4gPgo+ID4gPiArc3Rh
dGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19vcHRpb24gb3B0aW9uc19mZHRkdW1wW10gPSB7Cj4g
PiA+ICsgIHsicHJvcCIsCSdwJywgMCwgTl8oIkdldCBwcm9wZXJ0eS4iKSwgTl8oInByb3AiKSwg
QVJHX1RZUEVfU1RSSU5HfSwKPiA+ID4gKyAgeyJzZXQiLCAgICAgICAnXDAnLCAwLCBOXygiU3Rv
cmUgdGhlIHZhbHVlIGluIHRoZSBnaXZlbiB2YXJpYWJsZSBuYW1lLiIpLAo+ID4gPiArICAgICAg
ICAgICAgICAgICAgICAgICAgIE5fKCJ2YXJpYWJsZSIpLCBBUkdfVFlQRV9TVFJJTkd9LAo+ID4g
PiArICB7MCwgMCwgMCwgMCwgMCwgMH0KPiA+ID4gK307Cj4gPiA+ICsKPiA+ID4gIHZvaWQgKgo+
ID4gPiAgZ3J1Yl9mZHRfbG9hZCAoZ3J1Yl9zaXplX3QgYWRkaXRpb25hbF9zaXplKQo+ID4gPiAg
ewo+ID4gPiBAQCAtNTEsNyArNjIsNyBAQCBncnViX2ZkdF9sb2FkIChncnViX3NpemVfdCBhZGRp
dGlvbmFsX3NpemUpCj4gPiA+ICAgIGlmIChsb2FkZWRfZmR0KQo+ID4gPiAgICAgIHJhd19mZHQg
PSBsb2FkZWRfZmR0Owo+ID4gPiAgICBlbHNlCj4gPiA+IC0gICAgcmF3X2ZkdCA9IGdydWJfZWZp
X2dldF9maXJtd2FyZV9mZHQoKTsKPiA+ID4gKyAgICByYXdfZmR0ID0gZndfZmR0Owo+ID4KPiA+
IFRoaXMgY2hhbmdlIHNlZW1zIHN1c3BpY2lvdXMgZm9yIG1lLiBDb3VsZCB5b3UgZXhwbGFpbiB3
aHkgaXQgaXMgbmVlZGVkPwo+Cj4gU2luY2UgSSBhZGRlZCBncnViX2VmaV9nZXRfZmlybXdhcmVf
ZmR0KCkgdG8gbW9kdWxlIGluaXQgZnVuY3Rpb24gYW5kIHRoZQo+IGRldmljZSB0cmVlIHBhc3Nl
ZCBieSB0aGUgZmlybXdhcmUgaXMgYSBmYWlybHkgc3RhdGljIHByb3BlcnR5IGl0IG1hZGUKPiBz
ZW5zZSB0byBtZSB0byB1c2UgdGhlIGFkZHJlc3Mgd2UgaGF2ZSBpbnN0ZWFkIG9mIHJlcmVhZGlu
ZyBpdCBpbiBncnViX2ZkdF9sb2FkKCkuCj4KPiBJZiB5b3UgYXJlIG1vcmUgY29tZm9ydGFibGUg
aWYgSSBkb24ndCB0b3VjaCB0aGF0IGNvZGUgcGF0aCBJIGNhbiBkcm9wIHRoYXQKPiBjaGFuZ2Ug
YW5kIHNpbXBseSByZWFkIGl0IHR3aWNlLgoKSSBhbSBPSyB3aXRoIHRoaXMgZ3J1Yl9lZmlfZ2V0
X2Zpcm13YXJlX2ZkdCgpIHNodWZmbGluZyBidXQgaXQgaGFzIHRvIGJlCmV4cGxhaW5lZCBpbiB0
aGUgY29tbWl0IG1lc3NhZ2UuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
