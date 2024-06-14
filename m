Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA92BC27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 16:27:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI9mM-0005WG-Va; Fri, 14 Jun 2024 12:27:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sI9mL-0005Vv-Tv
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:27:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sI9mK-0002ya-Db
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:27:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37542 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2172245AbkFNQ1t (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 18:27:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 18:27:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com,
 avnish@linux.vnet.ibm.com, brking@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com
Subject: Re: [RESEND V2] ieee1275/ofdisk: vscsi lun handling on lun len
Message-ID: <20240614162748.bx2poi5agjodeqal@tomti.i.net-space.pl>
References: <20240610055956.242278-1-mchauras@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240610055956.242278-1-mchauras@linux.ibm.com>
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

T24gTW9uLCBKdW4gMTAsIDIwMjQgYXQgMTE6Mjk6NTZBTSArMDUzMCwgTXVrZXNoIEt1bWFyIENo
YXVyYXNpeWEgd3JvdGU6Cj4gVGhlIGluZm9ybWF0aW9uIGFib3V0ICJ2c2NzaS1yZXBvcnQtbHVu
cyIgZGF0YSBpcyBhIGxpc3Qgb2YgZGlzayBkZXRhaWxzCj4gd2l0aCBwYWlycyBvZiBtZW1vcnkg
YWRkcmVzc2VzIGFuZCBsZW5ndGhzLgo+Cj4gICAgICAgICAgICAgICAgICAgOCBieXRlcyAgICAg
OCBieXRlcwo+IGx1bi1hZGRyICAtLS0+ICAgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tICAgICAg
ICAgICAgICA4IGJ5dGVzCj4gICAgICAgICBeICAgICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3Vu
dHwgLS0tLS0tLS0+IC0tLS0tLS0tLS0tLS0KPiAgICAgICAgIHwgICAgICAgIC0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLSAgICAgICAgICAgfCAgIGx1biAgICAgfAo+ICAgICAgICAgfCAgICAgICAg
fCAgYnVmLWFkZHIgfCBsdW4tY291bnR8IC0tLS18ICAgICAtLS0tLS0tLS0tLS0tCj4gICAgICAi
bGVuIiAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwgICAgIHwgIC4uLiAgICAg
IHwKPiAgICAgICAgIHwgICAgICAgIHwgICAgLi4uICAgICAgICAgICAgICAgfCAgICAgfCAgICAg
LS0tLS0tLS0tLS0tLQo+ICAgICAgICAgfCAgICAgICAgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
ICAgICB8ICAgICB8ICAgbHVuICAgICB8Cj4gICAgICAgICB8ICAgICAgICB8ICBidWYtYWRkciB8
IGx1bi1jb3VudHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KPiAgICAgICAgIFYgICAgICAgIC0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLSAgICAgfAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICB8LS0tPiAtLS0tLS0tLS0tLS0tCj4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4gICAgIHwKPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLS0tLS0tLS0t
LS0tLQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB8ICAuLi4gICAgICB8Cj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgIGx1biAgICAgfAo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtLS0tLS0tLS0tLS0tCj4gVGhlIHdh
eSB0aGUgZXhwcmVzc2lvbiAoYXJncy50YWJsZSArIDQgKyA4ICogaSkgaXMgdXNlZCBpcyBpbmNv
cnJlY3QgYW5kCj4gY2FuIGJlIGNvbmZ1c2luZy4gVGhlIGxpc3Qgb2YgTFVOcyBkb2Vzbid0IGVu
ZCB3aXRoIE5VTEwsIGluZGljYXRlZCBieQo+IHdoaWxlICgqcHRyKS4gVXN1YWxseSwgdGhpcyBs
b29wIGRvZXNuJ3QgcHJvY2VzcyBhbnkgTFVOcyBiZWNhdXNlIGl0IGVuZHMKPiBiZWZvcmUgY2hl
Y2tpbmcgYW55IGFzIGZpcnN0IHJlcG9ydGVkIExVTiBpcyBsaWtlbHkgdG8gYmUgMC4gVGhlIGxp
c3Qgb2YKPiBMVU5zIGVuZHMgYmFzZWQgb24gaXRzIGxlbmd0aCwgbm90IGJ5IGEgTlVMTCB2YWx1
ZS4KPgo+IFNpZ25lZC1vZmYtYnk6IE11a2VzaCBLdW1hciBDaGF1cmFzaXlhIDxtY2hhdXJhc0Bs
aW51eC5pYm0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8
IDI3ICsrKysrKysrKysrKysrKystLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMTYgaW5z
ZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rp
c2svaWVlZTEyNzUvb2ZkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+
IGluZGV4IGM2Y2JhMGM4YS4uMTYxODU0NGE4IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9kaXNr
L2llZWUxMjc1L29mZGlzay5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNr
LmMKPiBAQCAtMjIyLDggKzIyMiwxMiBAQCBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0IGdydWJf
aWVlZTEyNzVfZGV2YWxpYXMgKmFsaWFzKQo+ICAJZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgdGFibGU7
Cj4gICAgICAgIH0KPiAgICAgICAgYXJnczsKPiArICAgICAgc3RydWN0IGx1bl9idWYgewo+ICsg
ICAgICAgIGdydWJfdWludDY0X3QgKmJ1Zl9hZGRyOwoKQWdhaW4sIHRoaXMgaXMgd3JvbmcgdGFr
aW5nIGludG8gYWNjb3VudCBkaWFncmFtIGFib3ZlLiBJIHRoaW5rIGl0CnNob3VsZCBiZSAiZ3J1
Yl91aW50NjRfdCBidWZfYWRkciIuIFRoZW4geW91IHNob3VsZCBjb252ZXJ0IGl0IHRvIHRoZQpw
b2ludGVyLiBUaG91Z2ggcGxlYXNlIGJlIGNhdXRpb3VzIG9uIHRoZSAzMi1iaXQgcGxhdGZvcm1z
Li4uCgo+ICsgICAgICAgIGdydWJfdWludDY0X3QgbHVuX2NvdW50Owo+ICsgICAgICB9ICp0Ymw7
Cj4gICAgICAgIGNoYXIgKmJ1ZiwgKmJ1ZnB0cjsKPiAtICAgICAgdW5zaWduZWQgaTsKPiArICAg
ICAgdW5zaWduZWQgaW50IGksIGo7Cj4KPiAgICAgICAgaWYgKGdydWJfaWVlZTEyNzVfb3BlbiAo
YWxpYXMtPnBhdGgsICZpaGFuZGxlKSkKPiAgCXJldHVybjsKPiBAQCAtMjQ4LDE3ICsyNTIsMTgg
QEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICphbGlh
cykKPiAgCXJldHVybjsKPiAgICAgICAgYnVmcHRyID0gZ3J1Yl9zdHBjcHkgKGJ1ZiwgYWxpYXMt
PnBhdGgpOwo+Cj4gKyAgICAgIHRibCA9IChzdHJ1Y3QgbHVuX2xlbiAqKSBhcmdzLnRhYmxlOwo+
ICAgICAgICBmb3IgKGkgPSAwOyBpIDwgYXJncy5uZW50cmllczsgaSsrKQo+IC0Jewo+IC0JICBn
cnViX3VpbnQ2NF90ICpwdHI7Cj4gLQo+IC0JICBwdHIgPSAqKGdydWJfdWludDY0X3QgKiopIChh
cmdzLnRhYmxlICsgNCArIDggKiBpKTsKPiAtCSAgd2hpbGUgKCpwdHIpCj4gLQkgICAgewo+IC0J
ICAgICAgZ3J1Yl9zbnByaW50ZiAoYnVmcHRyLCAzMiwgIi9kaXNrQCUiIFBSSXhHUlVCX1VJTlQ2
NF9ULCAqcHRyKyspOwo+IC0JICAgICAgZGV2X2l0ZXJhdGVfcmVhbCAoYnVmLCBidWYpOwo+IC0J
ICAgIH0KPiAtCX0KPiArICAgICAgICB7Cj4gKyAgICAgICAgICBncnViX3VpbnQ2NF90ICpwdHI7
Cj4gKwo+ICsgICAgICAgICAgcHRyID0gKGdydWJfdWludDY0X3QgKikoZ3J1Yl9hZGRyX3QpIHRi
bFtpXS5idWZfYWRkcjsKPiArICAgICAgICAgIGZvciAoaiA9IDA7IGogPCB0YmxbaV0ubHVuX2Nv
dW50OyBqKyspCj4gKyAgICAgICAgICAgewo+ICsgICAgICAgICAgICAgZ3J1Yl9zbnByaW50ZiAo
YnVmcHRyLCAzMiwgIi9kaXNrQCUiIFBSSXhHUlVCX1VJTlQ2NF9ULCAqcHRyKyspOwo+ICsgICAg
ICAgICAgICAgZGV2X2l0ZXJhdGVfcmVhbCAoYnVmLCBidWYpOwo+ICsgICAgICAgICAgIH0KPiAr
ICAgICAgICB9Cj4gICAgICAgIGdydWJfaWVlZTEyNzVfY2xvc2UgKGloYW5kbGUpOwo+ICAgICAg
ICBncnViX2ZyZWUgKGJ1Zik7Cj4gICAgICAgIHJldHVybjsKCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
