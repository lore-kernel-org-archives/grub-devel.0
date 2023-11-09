Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 918DEC4332F
	for <grub-devel@archiver.kernel.org>; Thu,  9 Nov 2023 17:54:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r19Ec-0000bJ-CF; Thu, 09 Nov 2023 12:54:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r19Ea-0000b9-Uw
 for grub-devel@gnu.org; Thu, 09 Nov 2023 12:54:29 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r19EZ-0007l7-4c
 for grub-devel@gnu.org; Thu, 09 Nov 2023 12:54:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58934 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205237AbjKIRyY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Nov 2023 18:54:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Nov 2023 18:54:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com,
 avnish@linux.vnet.ibm.com, brking@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com
Subject: Re: [PATCH] ieee1275/ofdisk: vscsi lun handling on lun len
Message-ID: <20231109175422.iztpcwjj6atjmnha@tomti.i.net-space.pl>
References: <20231108144034.372110-2-mchauras@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231108144034.372110-2-mchauras@linux.ibm.com>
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

T24gV2VkLCBOb3YgMDgsIDIwMjMgYXQgMDg6MTA6MzVQTSArMDUzMCwgTXVrZXNoIEt1bWFyIENo
YXVyYXNpeWEgd3JvdGU6Cj4gVGhlIHJldHVybmVkIGRhdGEgZm9yICJ2c2NzaS1yZXBvcnQtbHVu
cyIgaXMgYWN0dWFsbHkgYW4gYXJyYXkgb2ZkaXNrCj4gYnVmZmVyLWFkZHIgYW5kIGJ1ZmZlci1s
ZW4gcGFpcnMuIFRoZSBleHByZXNzaW9uICIoYXJncy50YWJsZSArIDQgKyA4ICogaSkiCj4gaXMg
aW5jb3JyZWN0LCBpbiBhZGRpdGlvbiB0byBiZWluZyBjb25mdXNpbmcuIEluIGFkZGl0aW9uLCB0
aGUgbGlzdCBvZgoKVGhlc2Ugc2VudGVuY2VzIGRvIG5vdCBwYXJzZSB3ZWxsIGR1ZSB0byBhdCBs
ZWFzdCAiYWRkaXRpb24iIHJlcGV0aXRpb24uClBsZWFzZSBmaXggdGhpcy4KCj4gbHVucyBpcyBu
b3QgTlVMTC10ZXJtaW5hdGVkLCBhcyBpbXBsZW1lbnRlZCBieSB0aGUgIndoaWxlICgqcHRyKSI6
Cj4gc2luY2UgdGhlIGZpcnN0IHJlcG9ydGVkIExVTiBpcyBsaWtlbHkgdG8gYmUgIjAiIHRoaXMg
bG9vcCBlbmRzIHVwCj4gcHJvY2Vzc2luZyBubyBMVU5zIGF0IGFsbCBpbiBtb3N0IGNhc2VzLiBU
aGUgbGlzdCBvZiBMVU5zIGlzIHRlcm1pbmF0ZWQKPiBhY2NvcmRpbmcgdG8gbGVuZ3RoLCBub3Qg
YnkgYSB2YWx1ZS4KCkluIGdlbmVyYWwgdGhpcyBjb21taXQgbWVzc2FnZSBkb2VzIG5vdCBwYXJz
ZSB3ZWxsIG1vc3RseSBkdWUgdG8gbGlzdGluZwptaXN0YWtlcyBpbiByb3cgZm9sbG93ZWQgYnkg
ZXhwbGFuYXRpb24gaG93IChhbGwgb2YpIHRoZW0gYXJlIGZpeGVkLgpQbGVhc2UgdGhpbmsgaG93
IHRvIGltcHJvdmUgdGhhdC4KCkFkZGl0aW9uYWxseSwgY3VycmVudCBjb21taXQgbWVzc2FnZSBz
dWdnZXN0IChhIGJpdCkgdGhhdCB0aGlzIHBhdGNoCnNob3VsZCBiZSBzcGxpdCBpbnRvIHR3by4g
VGhpcyBkb2VzIG5vdCBzZWVtIHRydWUgYnV0IGl0IGlzIGRpc3R1cmJpbmcuCkFnYWluLCBpdCBo
YXMgdG8gYmUgZml4ZWQuCgo+IFNpZ25lZC1vZmYtYnk6IE11a2VzaCBLdW1hciBDaGF1cmFzaXlh
IDxtY2hhdXJhc0BsaW51eC5pYm0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUvZGlzay9pZWVlMTI3
NS9vZmRpc2suYyB8IDExICsrKysrKysrLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlv
bnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svaWVl
ZTEyNzUvb2ZkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+IGluZGV4
IGM1OGExZmNlOC4uZWNhNDQ3ZGMwIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9kaXNrL2llZWUx
Mjc1L29mZGlzay5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKPiBA
QCAtMjI1LDggKzIyNSwxMiBAQCBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0IGdydWJfaWVlZTEy
NzVfZGV2YWxpYXMgKmFsaWFzKQo+ICAJZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgdGFibGU7Cj4gICAg
ICAgIH0KPiAgICAgICAgYXJnczsKPiArICAgICAgc3RydWN0IGx1bl9sZW4gewoKcy9sdW5fbGVu
L2x1bl9idWYvPwoKPiArCWdydWJfdWludDY0X3QgKmJ1Zl9hZHI7CgpzL2J1Zl9hZHIvYnVmX2Fk
ZHIvCgo+ICsJZ3J1Yl91aW50NjRfdCBidWZfbGVuOwo+ICsgICAgICB9ICp0Ymw7Cj4gICAgICAg
IGNoYXIgKmJ1ZiwgKmJ1ZnB0cjsKPiAtICAgICAgdW5zaWduZWQgaTsKPiArICAgICAgdW5zaWdu
ZWQgaSwgajsKCnMvdW5zaWduZWQvdW5zaWduZWQgaW50LwoKPiAgICAgICAgaWYgKGdydWJfaWVl
ZTEyNzVfb3BlbiAoYWxpYXMtPnBhdGgsICZpaGFuZGxlKSkKPiAgCXJldHVybjsKPiBAQCAtMjUx
LDEyICsyNTUsMTMgQEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUxMjc1X2Rl
dmFsaWFzICphbGlhcykKPiAgCXJldHVybjsKPiAgICAgICAgYnVmcHRyID0gZ3J1Yl9zdHBjcHkg
KGJ1ZiwgYWxpYXMtPnBhdGgpOwo+Cj4gKyAgICAgIHRibCA9IChzdHJ1Y3QgbHVuX2xlbiAqKWFy
Z3MudGFibGU7CgpQbGVhc2UgYWRkIHNwYWNlIGJlZm9yZSBhcmdzLnRhYmxlLgoKPiAgICAgICAg
Zm9yIChpID0gMDsgaSA8IGFyZ3MubmVudHJpZXM7IGkrKykKPiAgCXsKPiAgCSAgZ3J1Yl91aW50
NjRfdCAqcHRyOwo+Cj4gLQkgIHB0ciA9ICooZ3J1Yl91aW50NjRfdCAqKikgKGFyZ3MudGFibGUg
KyA0ICsgOCAqIGkpOwo+IC0JICB3aGlsZSAoKnB0cikKPiArCSAgcHRyID0gKGdydWJfdWludDY0
X3QgKikoZ3J1Yl9hZGRyX3QpdGJsW2ldLmJ1Zl9hZHI7CgpQbGVhc2UgYWRkIHNwYWNlIGJlZm9y
ZSB0YmxbaV0uYnVmX2Fkci4KCj4gKwkgIGZvciAoaiA9IDA7IGogPCB0YmxbaV0uYnVmX2xlbjsg
aisrKQo+ICAJICAgIHsKPiAgCSAgICAgIGdydWJfc25wcmludGYgKGJ1ZnB0ciwgMzIsICIvZGlz
a0AlIiBQUkl4R1JVQl9VSU5UNjRfVCwgKnB0cisrKTsKPiAgCSAgICAgIGRldl9pdGVyYXRlX3Jl
YWwgKGJ1ZiwgYnVmKTsKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
