Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 100DBC021BB
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 16:28:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmbJw-0005pZ-5F; Mon, 24 Feb 2025 11:28:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbJu-0005p5-B9
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:28:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbJr-0006WW-FT
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:28:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57976 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2239933AblBXQ2b (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 17:28:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 17:28:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: "Darrick J. Wong" <djwong@kernel.org>
Cc: grub-devel@gnu.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] fs/xfs: add new superblock features added in Linux
 6.12/6.13
Message-ID: <20250224162830.x6bbko7ce6cfdocn@tomti.i.net-space.pl>
References: <20250203234122.GH134507@frogsfrogsfrogs>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250203234122.GH134507@frogsfrogsfrogs>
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

T24gTW9uLCBGZWIgMDMsIDIwMjUgYXQgMDM6NDE6MjJQTSAtMDgwMCwgRGFycmljayBKLiBXb25n
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEZyb206IERhcnJpY2sgSi4gV29uZyA8ZGp3b25nQGtl
cm5lbC5vcmc+Cj4KPiBUaGUgTGludXggcG9ydCBvZiBYRlMgYWRkZWQgYSBmZXcgbmV3IGZlYXR1
cmVzIGluIDIwMjQuICBUaGUgZXhpc3RpbmcKPiBncnViIGRyaXZlciBkb2Vzbid0IGF0dGVtcHQg
dG8gcmVhZCBvciB3cml0ZSBhbnkgb2YgdGhlIG5ldyBtZXRhZGF0YSwgc28KPiBhbGwgdGhyZWUg
Y2FuIGJlIGFkZGVkIHRvIHRoZSBpbmNvbXBhdCBhbGxvd2xpc3QuCj4KPiBTaWduZWQtb2ZmLWJ5
OiAiRGFycmljayBKLiBXb25nIiA8ZGp3b25nQGtlcm5lbC5vcmc+CgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCi4uLiBidXQgb25lIG5pdCBiZWxv
dy4uLgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL2ZzL3hmcy5jIHwgICAxNyArKysrKysrKysrKysrKysr
LQo+ICAxIGZpbGUgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94ZnMuYyBiL2dydWItY29yZS9mcy94ZnMuYwo+IGlu
ZGV4IDhlMDJhYjRhMzAxNDI0Li41ZDgwOWE3NzBhMTU3NiAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvZnMveGZzLmMKPiArKysgYi9ncnViLWNvcmUvZnMveGZzLmMKPiBAQCAtODksNiArODksOSBA
QCBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4gICNkZWZpbmUgWEZTX1NCX0ZFQVRfSU5D
T01QQVRfQklHVElNRSAgICAoMSA8PCAzKSAgICAgICAgLyogbGFyZ2UgdGltZXN0YW1wcyAqLwo+
ICAjZGVmaW5lIFhGU19TQl9GRUFUX0lOQ09NUEFUX05FRURTUkVQQUlSICgxIDw8IDQpICAgICAg
IC8qIG5lZWRzIHhmc19yZXBhaXIgKi8KPiAgI2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9O
UkVYVDY0ICgxIDw8IDUpICAgICAgICAgICAvKiBsYXJnZSBleHRlbnQgY291bnRlcnMgKi8KPiAr
I2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9FWENIUkFOR0UgICgxIDw8IDYpICAgICAgICAv
KiBleGNoYW5nZXJhbmdlIHN1cHBvcnRlZCAqLwo+ICsjZGVmaW5lIFhGU19TQl9GRUFUX0lOQ09N
UEFUX1BBUkVOVCAgICAgKDEgPDwgNykgICAgICAgIC8qIHBhcmVudCBwb2ludGVycyAqLwo+ICsj
ZGVmaW5lIFhGU19TQl9GRUFUX0lOQ09NUEFUX01FVEFESVIgICAgKDEgPDwgOCkgICAgICAgIC8q
IG1ldGFkYXRhIGRpciB0cmVlICovCj4KPiAgLyoKPiAgICogRGlyZWN0b3J5IGVudHJpZXMgd2l0
aCBmdHlwZSBhcmUgZXhwbGljaXRseSBoYW5kbGVkIGJ5IEdSVUIgY29kZS4KPiBAQCAtOTgsNiAr
MTAxLDE1IEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKPiAgICoKPiAgICogV2UgZG8g
bm90IGN1cnJlbnRseSB2ZXJpZnkgbWV0YWRhdGEgVVVJRCwgc28gaXQgaXMgc2FmZSB0byByZWFk
IGZpbGVzeXN0ZW1zCj4gICAqIHdpdGggdGhlIFhGU19TQl9GRUFUX0lOQ09NUEFUX01FVEFfVVVJ
RCBmZWF0dXJlLgo+ICsgKgo+ICsgKiBXZSBkbyBub3QgY3VycmVudGx5IHJlcGxheSB0aGUgbG9n
LCBzbyBpdCBpcyBzYWZlIHRvIHJlYWQgZmlsZXN5c3RlbXMKPiArICogd2l0aCB0aGUgWEZTX1NC
X0ZFQVRfSU5DT01QQVRfRVhDSFJBTkdFIGZlYXR1cmUuCj4gKyAqCj4gKyAqIFdlIGRvIG5vdCBj
dXJyZW50bHkgcmVhZCBkaXJlY3RvcnkgcGFyZW50IHBvaW50ZXJzLCBzbyBpdCBpcyBzYWZlIHRv
IHJlYWQKPiArICogZmlsZXN5c3RlbXMgd2l0aCB0aGUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfRVhD
SFJBTkdFIGZlYXR1cmUuCgpzL1hGU19TQl9GRUFUX0lOQ09NUEFUX0VYQ0hSQU5HRS9YRlNfU0Jf
RkVBVF9JTkNPTVBBVF9QQVJFTlQvPwoKSSBjYW4gZml4IGl0IGZvciB5b3UgYmVmb3JlIHB1c2gu
Li4KCj4gKyAqCj4gKyAqIFdlIGRvIG5vdCBjdXJyZW50bHkgbG9vayBhdCByZWFsdGltZSBvciBx
dW90YSBtZXRhZGF0YSwgc28gaXQgaXMgc2FmZSB0bwo+ICsgKiByZWFkIGZpbGVzeXN0ZW1zIHdp
dGggdGhlIFhGU19TQl9GRUFUX0lOQ09NUEFUX01FVEFESVIgZmVhdHVyZS4KPiAgICovCj4gICNk
ZWZpbmUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfU1VQUE9SVEVEIFwKPiAgCShYRlNfU0JfRkVBVF9J
TkNPTVBBVF9GVFlQRSB8IFwKPiBAQCAtMTA1LDcgKzExNywxMCBAQCBHUlVCX01PRF9MSUNFTlNF
ICgiR1BMdjMrIik7Cj4gIAkgWEZTX1NCX0ZFQVRfSU5DT01QQVRfTUVUQV9VVUlEIHwgXAo+ICAJ
IFhGU19TQl9GRUFUX0lOQ09NUEFUX0JJR1RJTUUgfCBcCj4gIAkgWEZTX1NCX0ZFQVRfSU5DT01Q
QVRfTkVFRFNSRVBBSVIgfCBcCj4gLQkgWEZTX1NCX0ZFQVRfSU5DT01QQVRfTlJFWFQ2NCkKPiAr
CSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9OUkVYVDY0IHwgXAo+ICsJIFhGU19TQl9GRUFUX0lOQ09N
UEFUX0VYQ0hSQU5HRSB8IFwKPiArCSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9QQVJFTlQgfCBcCj4g
KwkgWEZTX1NCX0ZFQVRfSU5DT01QQVRfTUVUQURJUikKCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
