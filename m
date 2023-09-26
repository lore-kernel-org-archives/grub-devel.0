Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F7CBE7E649
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 15:57:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlAR1-0006zL-Ll; Tue, 26 Sep 2023 11:57:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlAQz-0006xh-IJ
 for grub-devel@gnu.org; Tue, 26 Sep 2023 11:57:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlAQx-0007Oq-SC
 for grub-devel@gnu.org; Tue, 26 Sep 2023 11:57:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34936 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2197403AbjIZP5G (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Sep 2023 17:57:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Sep 2023 17:57:05 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: Oliver Steffen <osteffen@redhat.com>, grub-devel@gnu.org
Subject: Re: bli module inclusion gives me just black screen on real hardware
Message-ID: <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
 <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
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

T24gU2F0LCBBdWcgMTIsIDIwMjMgYXQgMDM6MDE6MTlQTSArMDIwMCwgVG9iaWFzIFBvd2Fsb3dz
a2kgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQW0gMTIuMDguMjMgdW0gMTQ6NTIgc2NocmllYiBP
bGl2ZXIgU3RlZmZlbjoKPiA+IFF1b3RpbmcgRGFuaWVsIEtpcGVyICgyMDIzLTA4LTExIDE4OjEz
OjU3KQo+ID4gPiBIaSwKPiA+ID4KPiA+ID4gU29ycnkgZm9yIGxhdGUgcmVwbHkgYnV0IEkgd2Fz
IG9uIHZhY2F0aW9uLi4uCj4gPiA+Cj4gPiA+IE9uIFR1ZSwgSnVsIDE4LCAyMDIzIGF0IDAyOjM0
OjA4UE0gKzAyMDAsIFRvYmlhcyBQb3dhbG93c2tpIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4g
PiA+IEhpLAo+ID4gPiA+Cj4gPiA+ID4gSSB0cmllZCB0byBhZGQgdGhlIGJsaSBtb2R1bGUgdG8g
bXkgc3RhbmRhbG9uZSBncnViIGZvciBteSBwcm9qZWN0LiBJbiBxZW11Cj4gPiA+ID4gdGVzdGlu
ZyBhbGwgaXMgZmluZSwgaWYgdHJ5aW5nIHRvIGJvb3QgaXQgb24gcmVhbCBoYXJkd2FyZSBnaXZl
cyBtZSBqdXN0IGEKPiA+ID4gPiBibGFuayBzY3JlZW4gYW5kIGdhbWUgb3Zlci4KPiA+IFNvcnJ5
IHRvIGhlYXIgdGhhdC4KPiA+IEkganVzdCB0cmllZCBpdCBhZ2FpbiBvbiBhIExlbm92byBUMTRz
ICh4ODZfNjQpIGFuZCBJIGNhbiByZWFjaCB0aGUgbWVudQo+ID4gYW5kIHRoZSBncnViIHNoZWxs
IHdpdGhvdXQgcHJvYmxlbXMuICBXaGF0IGhhcmR3YXJlIGFyZSB5b3UgdXNpbmc/Cj4gPgo+ID4g
PiA+IFVzZWQgZ3J1YiB2ZXJzaW9uIGlzIDIuMTJyYzEuCj4gPiA+ID4KPiA+ID4gPiBBbnkgaWRl
YXM/Cj4gPiBZb3UgY291bGQgYXBwbHkgZm9sbG93aW5nIHBhdGNoLiAgSXQgYWRkcyBkZWJ1ZyBw
cmludHMgdG8gdGhlIGJsaSBtb2R1ZS4KPiA+IFRoZW4gZW5hYmxlIGRlYnVnIG91dHB1dCBpbiB5
b3VyIGdydWIuY2ZnIGJ5IHNldHRpbmcKPiA+Cj4gPiAgICAgc2V0IGRlYnVnPWJsaQo+ID4gICAg
IHNldCBwYWdlcj0xCj4gPgo+ID4gSSByZWNvbW1lbmQgYWRkaW5nCj4gPgo+ID4gICAgc2xlZXAg
MTAgLS12ZXJib3NlIC0taW50ZXJydXB0aWJsZQo+ID4KPiA+IGp1c3QgYWZ0ZXIgdGhlIGxpbmUg
bG9hZGluZyB0aGUgYmxpIG1vZHVsZS4gIFRoaXMgaXMgdG8ga2VlcCB0aGUKPiA+IG1lc3NhZ2Vz
IHZpc2libGUgZm9yIGEgbW9tZW50IGJlZm9yZSB0aGUgbWVudSBjbGVhcnMgdGhlIHNjcmVlbiAo
c2hvdWxkCj4gPiBpdCBnZXQgdG8gdGhlcmUpLgo+ID4gVGhpcyBtaWdodCBnaXZlIHVzIGEgaGlu
dCB3aGVyZSBpdCBnb2VzIHdyb25nLgo+ID4KPiA+Cj4gPiAgRnJvbSBjZGE5NWJhYWYwYTNjMGYy
NzdhNWUzN2FmZjM5OTU3NDYyN2IyMjYzIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+ID4gRnJv
bTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Cj4gPiBEYXRlOiBTYXQsIDEy
IEF1ZyAyMDIzIDE0OjIzOjMxICswMjAwCj4gPiBTdWJqZWN0OiBbUEFUQ0hdIGJsaSBkcHJpbnQK
PiA+Cj4gPiAtLS0KPiA+ICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jIHwgMTUgKysrKysrKysr
KysrLS0tCj4gPiAgIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9u
cygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMgYi9ncnVi
LWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+IGluZGV4IGUwZDhhNTRmNy4uOTVjYWE0ZmViIDEwMDY0
NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4gPiArKysgYi9ncnViLWNvcmUv
Y29tbWFuZHMvYmxpLmMKPiA+IEBAIC04OSwyMyArODksMzAgQEAgc2V0X2xvYWRlcl9kZXZpY2Vf
cGFydF91dWlkICh2b2lkKQo+ID4gICAgIGdydWJfZXJyX3Qgc3RhdHVzID0gR1JVQl9FUlJfTk9O
RTsKPiA+ICAgICBjaGFyICpwYXJ0X3V1aWQgPSBOVUxMOwo+ID4KPiA+ICsgIGdydWJfZHByaW50
ZiAoImJsaSIsICJnZXR0aW5nIGxvYWRlZCBpbWFnZVxuIik7Cj4gPiAgICAgaW1hZ2UgPSBncnVi
X2VmaV9nZXRfbG9hZGVkX2ltYWdlIChncnViX2VmaV9pbWFnZV9oYW5kbGUpOwo+ID4gICAgIGlm
IChpbWFnZSA9PSBOVUxMKQo+ID4gICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9ERVZJQ0UsIE5fKCJ1bmFibGUgdG8gZmluZCBib290IGRldmljZSIpKTsKPiA+Cj4gPiArICBn
cnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyBib290IGRpc2tcbiIpOwo+ID4gICAgIGRldmlj
ZV9uYW1lID0gZ3J1Yl9lZmlkaXNrX2dldF9kZXZpY2VfbmFtZSAoaW1hZ2UtPmRldmljZV9oYW5k
bGUpOwo+ID4gICAgIGlmIChkZXZpY2VfbmFtZSA9PSBOVUxMKQo+ID4gICAgICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsIE5fKCJ1bmFibGUgdG8gZmluZCBib290IGRl
dmljZSIpKTsKPiA+Cj4gPiArICBncnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyB1dWlkXG4i
KTsKPiA+ICAgICBzdGF0dXMgPSBnZXRfcGFydF91dWlkIChkZXZpY2VfbmFtZSwgJnBhcnRfdXVp
ZCk7Cj4gPgo+ID4gICAgIGlmIChzdGF0dXMgPT0gR1JVQl9FUlJfTk9ORSkKPiA+IC0gICAgc3Rh
dHVzID0gZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckRldmljZVBhcnRV
VUlEIiwKPiA+ICZibGlfdmVuZG9yX2d1aWQsIHBhcnRfdXVpZCwKPiA+IC0JCQkJCSAgICAgIEdS
VUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8Cj4gPiAtCQkJCQkgICAgICBHUlVC
X0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gPiArICAgIHsKPiA+ICsgICAgICBncnVi
X2RwcmludGYgKCJibGkiLCAic2V0dGluZyB2YXJcbiIpOwo+ID4gKyAgICAgIHN0YXR1cyA9IGdy
dWJfZWZpX3NldF92YXJpYWJsZV90b19zdHJpbmcKPiA+ICgiTG9hZGVyRGV2aWNlUGFydFVVSUQi
LCAmYmxpX3ZlbmRvcl9ndWlkLCBwYXJ0X3V1aWQsCj4gPiArCQkJCQkJR1JVQl9FRklfVkFSSUFC
TEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKPiA+ICsJCQkJCQlHUlVCX0VGSV9WQVJJQUJMRV9SVU5U
SU1FX0FDQ0VTUyk7Cj4gPiArICAgIH0KPiA+ICAgICBlbHNlCj4gPiAgICAgICBncnViX2Vycm9y
IChzdGF0dXMsIE5fKCJ1bmFibGUgdG8gZGV0ZXJtaW5lIHBhcnRpdGlvbiBVVUlEIG9mCj4gPiBi
b290IGRldmljZSIpKTsKPiA+Cj4gPiArICBncnViX2RwcmludGYgKCJibGkiLCAiY2xlYW51cFxu
Iik7Cj4gPiAgICAgZ3J1Yl9mcmVlIChwYXJ0X3V1aWQpOwo+ID4gICAgIGdydWJfZnJlZSAoZGV2
aWNlX25hbWUpOwo+ID4gICAgIHJldHVybiBzdGF0dXM7Cj4gPiBAQCAtMTEzLDggKzEyMCwxMCBA
QCBzZXRfbG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCj4gPgo+ID4gICBHUlVCX01PRF9J
TklUIChibGkpCj4gPiAgIHsKPiA+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJpbml0IHN0YXJ0
XG4iKTsKPiA+ICAgICBncnViX2VmaV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nICgiTG9hZGVySW5m
byIsICZibGlfdmVuZG9yX2d1aWQsCj4gPiBQQUNLQUdFX1NUUklORywKPiA+ICAgCQkJCSAgIEdS
VUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8Cj4gPiAgIAkJCQkgICBHUlVCX0VG
SV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gPiAgICAgc2V0X2xvYWRlcl9kZXZpY2VfcGFy
dF91dWlkICgpOwo+ID4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImluaXQgZW5kXG4iKTsKPiA+
ICAgfQo+Cj4gSGkgSSdsbCB0cnkgYWZ0ZXIgbXkgdmFjY2F0aW9uLCBnaXZlIG1lIDIgd2Vla3Mg
YW5kIEkgcmVwb3J0IGJhY2suCgpBcmUgeW91IGJhY2s/IENvdWxkIHlvdSBjaGVjayB0aGUgcGF0
Y2ggZnJvbSBPbGl2ZXI/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
