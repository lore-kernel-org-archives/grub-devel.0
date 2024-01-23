Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D114EC47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 18:02:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSL6J-0000SU-B5; Tue, 23 Jan 2024 13:02:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSL6E-0000SE-IU
 for grub-devel@gnu.org; Tue, 23 Jan 2024 13:02:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSL6B-0002Q2-Vh
 for grub-devel@gnu.org; Tue, 23 Jan 2024 13:02:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212126AbkAWSCH (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Jan 2024 19:02:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Jan 2024 19:02:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com
Subject: Re: [PATCH V2] ieee1275/ofdisk: vscsi lun handling on lun len
Message-ID: <20240123180203.6v3t67acnop5bo5i@tomti.i.net-space.pl>
References: <20231127123740.109635-3-mchauras@linux.ibm.com>
 <20231129191529.tomo3qz2gtvboser@tomti.i.net-space.pl>
 <698e73b3-e792-4e4d-86f7-e038a094df46@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <698e73b3-e792-4e4d-86f7-e038a094df46@linux.ibm.com>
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

T24gV2VkLCBKYW4gMTcsIDIwMjQgYXQgMTI6Mzk6MDZQTSArMDUzMCwgTXVrZXNoIEt1bWFyIENo
YXVyYXNpeWEgd3JvdGU6Cj4gT24gMTEvMzAvMjMgMDA6NDUsIERhbmllbCBLaXBlciB3cm90ZToK
PiA+IE9uIE1vbiwgTm92IDI3LCAyMDIzIGF0IDA2OjA3OjQyUE0gKzA1MzAsIE11a2VzaCBLdW1h
ciBDaGF1cmFzaXlhIHdyb3RlOgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBNdWtlc2ggS3VtYXIgQ2hh
dXJhc2l5YSA8bWNoYXVyYXNAbGludXguaWJtLmNvbT4KPiA+ID4gLS0tCj4gPiA+ICAgZ3J1Yi1j
b3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgfCAxMSArKysrKysrKy0tLQo+ID4gPiAgIDEgZmls
ZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gPiA+Cj4gPiA+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyBiL2dydWItY29yZS9k
aXNrL2llZWUxMjc1L29mZGlzay5jCj4gPiA+IGluZGV4IGM2Y2JhMGM4YS4uOWNkODg5OGYxIDEw
MDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+ID4gPiAr
KysgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+ID4gPiBAQCAtMjIyLDggKzIy
MiwxMiBAQCBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMg
KmFsaWFzKQo+ID4gPiAgIAlncnViX2llZWUxMjc1X2NlbGxfdCB0YWJsZTsKPiA+ID4gICAgICAg
ICB9Cj4gPiA+ICAgICAgICAgYXJnczsKPiA+ID4gKyAgICAgIHN0cnVjdCBsdW5fYnVmIHsKPiA+
ID4gKwlncnViX3VpbnQ2NF90ICpidWZfYWRkcjsKPiA+IFRoaXMgd2lsbCBub3Qgd29yayBvbiAz
Mi1iaXQgYXJjaGl0ZWN0dXJlcy4KPgo+IFVtbS4uLgo+Cj4gwqB3ZWxsIGkgY2hlY2tlZCB0aGlz
IGFuZCB0aGUgZGVmaW5pdGlvbiBmb3IgMzJiaXQgYW5kIDY0Yml0IGFyZSBzYW1lLiBTbyB0aGUK
CkkgYW0gbm90IGVudGlyZWx5IHN1cmUgd2hhdCB5b3UgbWVhbiBieSAidGhlIHNhbWUiIGhlcmUu
Cgo+IHN0cnVjdHVyZSBwYXJ0IHNob3VsZCBiZSBmaW5lLgo+Cj4gKyBwdHIgPShncnViX3VpbnQ2
NF90KikoZ3J1Yl9hZGRyX3QpIHRibFtpXS5idWZfYWRkcjsKPiBhbmQgdGhpcyBzaG91bGQgaGFu
ZGxlIHRoZSAzMmJpdCBhcmNoIGluIHRlcm1zIG9mIGFkZHJlc3MuCj4gZm9yIHJlc3QgaSdsbCBz
ZW5kIG91dCBhIG5ldyB2ZXJzaW9uIG9mIHBhdGNoCgpUaGUgcHJvYmxlbSBpcyB3aXRoIHRoZSAq
YnVmX2FkZHIgcG9pbnRlci4gSXRzIHNpemUgb24gMzItYml0IHBsYXRmb3JtCmlzIDMyLWJpdC4g
U28sIG9uIDMyLWJpdCBwbGF0Zm9ybSB5b3Ugd2lsbCBoYXZlIHN0cnVjdCB3aXRoIDMyLWJpdCBt
ZW1iZXIgYW5kCjY0LWJpdCBtZW1iZXIgZm9sbG93aW5nIGl0LiBUaGlzIGlzIG5vdCB3aGF0IHlv
dSBleHBlY3QuIFRoZSBidWZfYWRkci9idWZfc2l6ZQp0YWJsZSBoYXMgZWFjaCBlbnRyeSB3aXRo
IHR3byA2NC1iaXQgbWVtYmVycy4gQW0gSSBtaXNzaW5nIHNvbWV0aGluZz8KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
