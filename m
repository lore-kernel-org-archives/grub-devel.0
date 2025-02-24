Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3737CC021BB
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 16:50:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmbeS-0003EJ-RY; Mon, 24 Feb 2025 11:49:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <djwong@kernel.org>) id 1tmbeI-0003DG-E4
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:49:44 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <djwong@kernel.org>) id 1tmbeG-0001d9-Gq
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:49:42 -0500
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by tor.source.kernel.org (Postfix) with ESMTP id 15DA6611BE;
 Mon, 24 Feb 2025 16:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A199AC4CED6;
 Mon, 24 Feb 2025 16:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1740415771;
 bh=ZIlA/HZwYIoMTmPyIwbHheOOfJTdvBU/xbQl/OwaaQ4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=D7j7wDQvGwtfzJLIaFXntNidMRfApfUv1nsS/4WH4qrr/UGATOceNZlkv9OOE68xe
 qr2HHZ6jgAul5QCdK0v5ZiLU1PZys5jizVKDQ9Agy0WNphSwBgh6Vn8e6pmV8cn3vB
 v9SpVsoYs9UMtIaSFnnXt/iOriziNdWEXUtHoJEzxt8yeK9hf4q7Q0ziePyWVpBHAK
 +fhoSUuDve4El6N/I7rDX7EV3I3t7pM36I0Dw6C6ljr1w6wLx9PrOM3fq7GN0941x3
 BsRQGQuOjGpSc/fcFaOhCkc66uqueDkNGvL6FgYd0haQ9oVRrvoz+8CfpQ7C4C/7Hn
 p/crmpDPkLtmg==
Date: Mon, 24 Feb 2025 08:49:31 -0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] fs/xfs: add new superblock features added in Linux
 6.12/6.13
Message-ID: <20250224164931.GD3028674@frogsfrogsfrogs>
References: <20250203234122.GH134507@frogsfrogsfrogs>
 <20250224162830.x6bbko7ce6cfdocn@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250224162830.x6bbko7ce6cfdocn@tomti.i.net-space.pl>
Received-SPF: pass client-ip=172.105.4.254; envelope-from=djwong@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.442,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: "Darrick J. Wong via Grub-devel" <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, grub-devel@gnu.org,
 linux-xfs@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBGZWIgMjQsIDIwMjUgYXQgMDU6Mjg6MzBQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgRmViIDAzLCAyMDI1IGF0IDAzOjQxOjIyUE0gLTA4MDAsIERhcnJpY2sg
Si4gV29uZyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+IEZyb206IERhcnJpY2sgSi4gV29uZyA8
ZGp3b25nQGtlcm5lbC5vcmc+Cj4gPgo+ID4gVGhlIExpbnV4IHBvcnQgb2YgWEZTIGFkZGVkIGEg
ZmV3IG5ldyBmZWF0dXJlcyBpbiAyMDI0LiAgVGhlIGV4aXN0aW5nCj4gPiBncnViIGRyaXZlciBk
b2Vzbid0IGF0dGVtcHQgdG8gcmVhZCBvciB3cml0ZSBhbnkgb2YgdGhlIG5ldyBtZXRhZGF0YSwg
c28KPiA+IGFsbCB0aHJlZSBjYW4gYmUgYWRkZWQgdG8gdGhlIGluY29tcGF0IGFsbG93bGlzdC4K
PiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiAiRGFycmljayBKLiBXb25nIiA8ZGp3b25nQGtlcm5lbC5v
cmc+Cj4gCj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+Cj4gCj4gLi4uIGJ1dCBvbmUgbml0IGJlbG93Li4uCj4gCj4gPiAtLS0KPiA+ICBncnViLWNv
cmUvZnMveGZzLmMgfCAgIDE3ICsrKysrKysrKysrKysrKystCj4gPiAgMSBmaWxlIGNoYW5nZWQs
IDE2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gPiBpbmRleCA4ZTAyYWI0YTMw
MTQyNC4uNWQ4MDlhNzcwYTE1NzYgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvZnMveGZzLmMK
PiA+ICsrKyBiL2dydWItY29yZS9mcy94ZnMuYwo+ID4gQEAgLTg5LDYgKzg5LDkgQEAgR1JVQl9N
T0RfTElDRU5TRSAoIkdQTHYzKyIpOwo+ID4gICNkZWZpbmUgWEZTX1NCX0ZFQVRfSU5DT01QQVRf
QklHVElNRSAgICAoMSA8PCAzKSAgICAgICAgLyogbGFyZ2UgdGltZXN0YW1wcyAqLwo+ID4gICNk
ZWZpbmUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfTkVFRFNSRVBBSVIgKDEgPDwgNCkgICAgICAgLyog
bmVlZHMgeGZzX3JlcGFpciAqLwo+ID4gICNkZWZpbmUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfTlJF
WFQ2NCAoMSA8PCA1KSAgICAgICAgICAgLyogbGFyZ2UgZXh0ZW50IGNvdW50ZXJzICovCj4gPiAr
I2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9FWENIUkFOR0UgICgxIDw8IDYpICAgICAgICAv
KiBleGNoYW5nZXJhbmdlIHN1cHBvcnRlZCAqLwo+ID4gKyNkZWZpbmUgWEZTX1NCX0ZFQVRfSU5D
T01QQVRfUEFSRU5UICAgICAoMSA8PCA3KSAgICAgICAgLyogcGFyZW50IHBvaW50ZXJzICovCj4g
PiArI2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9NRVRBRElSICAgICgxIDw8IDgpICAgICAg
ICAvKiBtZXRhZGF0YSBkaXIgdHJlZSAqLwo+ID4KPiA+ICAvKgo+ID4gICAqIERpcmVjdG9yeSBl
bnRyaWVzIHdpdGggZnR5cGUgYXJlIGV4cGxpY2l0bHkgaGFuZGxlZCBieSBHUlVCIGNvZGUuCj4g
PiBAQCAtOTgsNiArMTAxLDE1IEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKPiA+ICAg
Kgo+ID4gICAqIFdlIGRvIG5vdCBjdXJyZW50bHkgdmVyaWZ5IG1ldGFkYXRhIFVVSUQsIHNvIGl0
IGlzIHNhZmUgdG8gcmVhZCBmaWxlc3lzdGVtcwo+ID4gICAqIHdpdGggdGhlIFhGU19TQl9GRUFU
X0lOQ09NUEFUX01FVEFfVVVJRCBmZWF0dXJlLgo+ID4gKyAqCj4gPiArICogV2UgZG8gbm90IGN1
cnJlbnRseSByZXBsYXkgdGhlIGxvZywgc28gaXQgaXMgc2FmZSB0byByZWFkIGZpbGVzeXN0ZW1z
Cj4gPiArICogd2l0aCB0aGUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfRVhDSFJBTkdFIGZlYXR1cmUu
Cj4gPiArICoKPiA+ICsgKiBXZSBkbyBub3QgY3VycmVudGx5IHJlYWQgZGlyZWN0b3J5IHBhcmVu
dCBwb2ludGVycywgc28gaXQgaXMgc2FmZSB0byByZWFkCj4gPiArICogZmlsZXN5c3RlbXMgd2l0
aCB0aGUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfRVhDSFJBTkdFIGZlYXR1cmUuCj4gCj4gcy9YRlNf
U0JfRkVBVF9JTkNPTVBBVF9FWENIUkFOR0UvWEZTX1NCX0ZFQVRfSU5DT01QQVRfUEFSRU5ULz8K
PiAKPiBJIGNhbiBmaXggaXQgZm9yIHlvdSBiZWZvcmUgcHVzaC4uLgoKT29wcywgeWVzLCB0aGF0
J3MgY29ycmVjdC4gIEFwb2xvZ2llcyBmb3IgdGhlIGNvcHlwYXN0YS4gOi8KClRoYW5rcyBmb3Ig
cmV2aWV3aW5nIQoKLS1ECgo+ID4gKyAqCj4gPiArICogV2UgZG8gbm90IGN1cnJlbnRseSBsb29r
IGF0IHJlYWx0aW1lIG9yIHF1b3RhIG1ldGFkYXRhLCBzbyBpdCBpcyBzYWZlIHRvCj4gPiArICog
cmVhZCBmaWxlc3lzdGVtcyB3aXRoIHRoZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9NRVRBRElSIGZl
YXR1cmUuCj4gPiAgICovCj4gPiAgI2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9TVVBQT1JU
RUQgXAo+ID4gIAkoWEZTX1NCX0ZFQVRfSU5DT01QQVRfRlRZUEUgfCBcCj4gPiBAQCAtMTA1LDcg
KzExNywxMCBAQCBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4gPiAgCSBYRlNfU0JfRkVB
VF9JTkNPTVBBVF9NRVRBX1VVSUQgfCBcCj4gPiAgCSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9CSUdU
SU1FIHwgXAo+ID4gIAkgWEZTX1NCX0ZFQVRfSU5DT01QQVRfTkVFRFNSRVBBSVIgfCBcCj4gPiAt
CSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9OUkVYVDY0KQo+ID4gKwkgWEZTX1NCX0ZFQVRfSU5DT01Q
QVRfTlJFWFQ2NCB8IFwKPiA+ICsJIFhGU19TQl9GRUFUX0lOQ09NUEFUX0VYQ0hSQU5HRSB8IFwK
PiA+ICsJIFhGU19TQl9GRUFUX0lOQ09NUEFUX1BBUkVOVCB8IFwKPiA+ICsJIFhGU19TQl9GRUFU
X0lOQ09NUEFUX01FVEFESVIpCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
