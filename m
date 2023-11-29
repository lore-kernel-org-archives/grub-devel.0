Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CFF1AC07E97
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 19:16:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8Q2N-0002p5-KO; Wed, 29 Nov 2023 14:15:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8Q2G-0002lI-OV
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:15:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8Q26-0004ar-1O
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:15:48 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46298 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209499AbjK2TPc (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 Nov 2023 20:15:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Nov 2023 20:15:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Subject: Re: [PATCH V2] ieee1275/ofdisk: vscsi lun handling on lun len
Message-ID: <20231129191529.tomo3qz2gtvboser@tomti.i.net-space.pl>
References: <20231127123740.109635-3-mchauras@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231127123740.109635-3-mchauras@linux.ibm.com>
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

T24gTW9uLCBOb3YgMjcsIDIwMjMgYXQgMDY6MDc6NDJQTSArMDUzMCwgTXVrZXNoIEt1bWFyIENo
YXVyYXNpeWEgd3JvdGU6Cj4gVGhlIGluZm9ybWF0aW9uIGFib3V0ICJ2c2NzaS1yZXBvcnQtbHVu
cyIgZGF0YSBpcyBhIGxpc3Qgb2YgZGlzayBkZXRhaWxzCj4gd2l0aCBwYWlycyBvZiBtZW1vcnkg
YWRkcmVzc2VzIGFuZCBsZW5ndGhzLgoKTm90IGxlbmd0aHMgYnV0IGNvdW50cyBvZiBlbnRyaWVz
LgoKPiAgICAgICAgICAgICAgICAgICA4IGJ5dGVzICAgICA4IGJ5dGVzCj4gbHVuLWFkZHIgIC0t
LT4gICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgICAgIDggYnl0ZXMKPiAgICAg
ICAgIF4gICAgICAgIHwgIGJ1Zi1hZGRyIHwgIGJ1Zi1sZW4gfCAtLS0tLS0tLT4gLS0tLS0tLS0t
LS0tLQo+ICAgICAgICAgfCAgICAgICAgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tICAgICAgICAg
ICB8ICAgbHVuICAgICB8Cj4gICAgICAgICB8ICAgICAgICB8ICBidWYtYWRkciB8ICBidWYtbGVu
IHwgLS0tLXwgICAgIC0tLS0tLS0tLS0tLS0KPiAgICAgICJsZW4iICAgICAgIC0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLSAgICAgfCAgICAgfCAgLi4uICAgICAgfAo+ICAgICAgICAgfCAgICAgICAg
fCAgICAuLi4gICAgICAgICAgICAgICB8ICAgICB8ICAgICAtLS0tLS0tLS0tLS0tCj4gICAgICAg
ICB8ICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwgICAgIHwgICBsdW4gICAg
IHwKPiAgICAgICAgIHwgICAgICAgIHwgIGJ1Zi1hZGRyIHwgIGJ1Zi1sZW4gfCAgICAgfCAgICAg
LS0tLS0tLS0tLS0tLQo+ICAgICAgICAgViAgICAgICAgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
ICAgICB8Cj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwt
LS0+IC0tLS0tLS0tLS0tLS0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgfCAgIGx1biAgICAgfAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAtLS0tLS0tLS0tLS0tCj4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIC4uLiAgICAgIHwKPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLS0tLS0tLS0t
LS0tLQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB8ICAgbHVuICAgICB8Cj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KPiBUaGUgd2F5IHRoZSBleHByZXNzaW9uICIoYXJn
cy50YWJsZSArIDQgKyA4ICogaSkiIGlzIHVzZWQgaXMgaW5jb3JyZWN0IGFuZAoKSSB3b3VsZCBk
cm9wIHF1b3RhdGlvbiBtYXJrcyBmcm9tIGhlcmUuCgo+IGNhbiBiZSBjb25mdXNpbmcuIFRoZSBs
aXN0IG9mIExVTnMgZG9lc24ndCBlbmQgd2l0aCBOVUxMLCBpbmRpY2F0ZWQgYnkKPiAid2hpbGUg
KCpwdHIpIi4gVXN1YWxseSwgdGhpcyBsb29wIGRvZXNuJ3QgcHJvY2VzcyBhbnkgTFVOcyBiZWNh
dXNlIGl0IGVuZHMKPiBiZWZvcmUgY2hlY2tpbmcgYW55IGFzIGZpcnN0IHJlcG9ydGVkIExVTiBp
cyBsaWtlbHkgdG8gYmUgIjAiLiBUaGUgbGlzdCBvZgoKLi4uIGRpdHRvLi4uCgo+IExVTnMgZW5k
cyBiYXNlZCBvbiBpdHMgbGVuZ3RoLCBub3QgYnkgYSBOVUxMIHZhbHVlLgo+Cj4gU2lnbmVkLW9m
Zi1ieTogTXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgPG1jaGF1cmFzQGxpbnV4LmlibS5jb20+Cj4g
LS0tCj4gIGdydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIHwgMTEgKysrKysrKystLS0K
PiAgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPgo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyBiL2dydWItY29yZS9k
aXNrL2llZWUxMjc1L29mZGlzay5jCj4gaW5kZXggYzZjYmEwYzhhLi45Y2Q4ODk4ZjEgMTAwNjQ0
Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKPiArKysgYi9ncnViLWNv
cmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+IEBAIC0yMjIsOCArMjIyLDEyIEBAIGRldl9pdGVy
YXRlIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyAqYWxpYXMpCj4gIAlncnVi
X2llZWUxMjc1X2NlbGxfdCB0YWJsZTsKPiAgICAgICAgfQo+ICAgICAgICBhcmdzOwo+ICsgICAg
ICBzdHJ1Y3QgbHVuX2J1ZiB7Cj4gKwlncnViX3VpbnQ2NF90ICpidWZfYWRkcjsKClRoaXMgd2ls
bCBub3Qgd29yayBvbiAzMi1iaXQgYXJjaGl0ZWN0dXJlcy4KCj4gKwlncnViX3VpbnQ2NF90IGJ1
Zl9sZW47CgpBZ2FpbiwgdGhpcyBpcyBub3QgbGVuZ3RoLiBJdCBpcyBudW1iZXIgb2YgZW50cmll
cy4KCj4gKyAgICAgIH0gKnRibDsKCldoeSBkbyB5b3UgZGVmaW5lIHRoaXMgc3RydWN0IGhlcmU/
IERvIG5vdCB5b3UgaGF2ZSBpdHMgcHJvcGVyCmRlZmluaXRpb24gaW4gY3VycmVudGx5IGV4aXN0
aW5nIGNvZGU/IEV2ZW4gaWYgbm90IEkgd291bGQgZGVmaW5lIGl0CnByb3Blcmx5IG91dHNpZGUg
b2YgdGhpcyBmdW5jdGlvbiBiZWNhdXNlIHNvbWVib2R5IG1heSBuZWVkIGl0IGxhdGVyLgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
