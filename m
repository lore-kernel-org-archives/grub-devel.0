Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 890D5C02194
	for <grub-devel@archiver.kernel.org>; Tue,  4 Feb 2025 01:47:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tf825-0000fA-5x; Mon, 03 Feb 2025 20:47:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <djwong@kernel.org>) id 1tf64K-0002nW-88
 for grub-devel@gnu.org; Mon, 03 Feb 2025 18:41:33 -0500
Received: from nyc.source.kernel.org ([147.75.193.91])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <djwong@kernel.org>) id 1tf64H-0007hl-VI
 for grub-devel@gnu.org; Mon, 03 Feb 2025 18:41:31 -0500
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by nyc.source.kernel.org (Postfix) with ESMTP id 7AFECA41CEC
 for <grub-devel@gnu.org>; Mon,  3 Feb 2025 23:39:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602A9C4CEE0;
 Mon,  3 Feb 2025 23:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1738626083;
 bh=B15fdMiJFovihKCIsXgqLuKOXES1AY/U0rjBAsXSEHc=;
 h=Date:From:To:Subject:From;
 b=dDBoujMO9LizJrP6TA5r/EUZv7MXIUpgWPFzYRrP7QGrHxicGPC7CaRu9PcEoStrh
 Ei3N/ijtCHZDMozYIJ6Y8R5XGjgW4os3mJIWVo62iTkhddwfaWZgNwEWvEuuT+Db0/
 CYNvzcEN1vn8yJuOuBTvNaHr4FIfw71/1ma9jPnYXoTamzrpGsd2OFFvViM5HCqn3s
 9McahzNJjdz5fveKYYgP9CQJdDEoUl6WH0c16AggrEJHH7x/VgPkvDKhfNM+SRGk5S
 mOD5MVAH+oQ13/81HgjfvWksWnSLtln3vdqS9nCyXPtPtEdTGa2b1rMUkEFSkHduV8
 Vzlx0Bz2ZkmiA==
Date: Mon, 3 Feb 2025 15:41:22 -0800
To: xfs <linux-xfs@vger.kernel.org>, grub-devel@gnu.org
Subject: [PATCH] fs/xfs: add new superblock features added in Linux 6.12/6.13
Message-ID: <20250203234122.GH134507@frogsfrogsfrogs>
MIME-Version: 1.0
Content-Disposition: inline
Received-SPF: pass client-ip=147.75.193.91; envelope-from=djwong@kernel.org;
 helo=nyc.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 03 Feb 2025 20:47:19 -0500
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
Cc: "Darrick J. Wong" <djwong@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFycmljayBKLiBXb25nIDxkandvbmdAa2VybmVsLm9yZz4KClRoZSBMaW51eCBwb3J0
IG9mIFhGUyBhZGRlZCBhIGZldyBuZXcgZmVhdHVyZXMgaW4gMjAyNC4gIFRoZSBleGlzdGluZwpn
cnViIGRyaXZlciBkb2Vzbid0IGF0dGVtcHQgdG8gcmVhZCBvciB3cml0ZSBhbnkgb2YgdGhlIG5l
dyBtZXRhZGF0YSwgc28KYWxsIHRocmVlIGNhbiBiZSBhZGRlZCB0byB0aGUgaW5jb21wYXQgYWxs
b3dsaXN0LgoKU2lnbmVkLW9mZi1ieTogIkRhcnJpY2sgSi4gV29uZyIgPGRqd29uZ0BrZXJuZWwu
b3JnPgotLS0KIGdydWItY29yZS9mcy94ZnMuYyB8ICAgMTcgKysrKysrKysrKysrKysrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCmluZGV4IDhlMDJhYjRh
MzAxNDI0Li41ZDgwOWE3NzBhMTU3NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jCisr
KyBiL2dydWItY29yZS9mcy94ZnMuYwpAQCAtODksNiArODksOSBAQCBHUlVCX01PRF9MSUNFTlNF
ICgiR1BMdjMrIik7CiAjZGVmaW5lIFhGU19TQl9GRUFUX0lOQ09NUEFUX0JJR1RJTUUgICAgKDEg
PDwgMykgICAgICAgIC8qIGxhcmdlIHRpbWVzdGFtcHMgKi8KICNkZWZpbmUgWEZTX1NCX0ZFQVRf
SU5DT01QQVRfTkVFRFNSRVBBSVIgKDEgPDwgNCkgICAgICAgLyogbmVlZHMgeGZzX3JlcGFpciAq
LwogI2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9OUkVYVDY0ICgxIDw8IDUpICAgICAgICAg
ICAvKiBsYXJnZSBleHRlbnQgY291bnRlcnMgKi8KKyNkZWZpbmUgWEZTX1NCX0ZFQVRfSU5DT01Q
QVRfRVhDSFJBTkdFICAoMSA8PCA2KSAgICAgICAgLyogZXhjaGFuZ2VyYW5nZSBzdXBwb3J0ZWQg
Ki8KKyNkZWZpbmUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfUEFSRU5UICAgICAoMSA8PCA3KSAgICAg
ICAgLyogcGFyZW50IHBvaW50ZXJzICovCisjZGVmaW5lIFhGU19TQl9GRUFUX0lOQ09NUEFUX01F
VEFESVIgICAgKDEgPDwgOCkgICAgICAgIC8qIG1ldGFkYXRhIGRpciB0cmVlICovCiAKIC8qCiAg
KiBEaXJlY3RvcnkgZW50cmllcyB3aXRoIGZ0eXBlIGFyZSBleHBsaWNpdGx5IGhhbmRsZWQgYnkg
R1JVQiBjb2RlLgpAQCAtOTgsNiArMTAxLDE1IEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2Mysi
KTsKICAqCiAgKiBXZSBkbyBub3QgY3VycmVudGx5IHZlcmlmeSBtZXRhZGF0YSBVVUlELCBzbyBp
dCBpcyBzYWZlIHRvIHJlYWQgZmlsZXN5c3RlbXMKICAqIHdpdGggdGhlIFhGU19TQl9GRUFUX0lO
Q09NUEFUX01FVEFfVVVJRCBmZWF0dXJlLgorICoKKyAqIFdlIGRvIG5vdCBjdXJyZW50bHkgcmVw
bGF5IHRoZSBsb2csIHNvIGl0IGlzIHNhZmUgdG8gcmVhZCBmaWxlc3lzdGVtcworICogd2l0aCB0
aGUgWEZTX1NCX0ZFQVRfSU5DT01QQVRfRVhDSFJBTkdFIGZlYXR1cmUuCisgKgorICogV2UgZG8g
bm90IGN1cnJlbnRseSByZWFkIGRpcmVjdG9yeSBwYXJlbnQgcG9pbnRlcnMsIHNvIGl0IGlzIHNh
ZmUgdG8gcmVhZAorICogZmlsZXN5c3RlbXMgd2l0aCB0aGUgWEZTX1NCX0ZFQVRfSU5DT01QQVRf
RVhDSFJBTkdFIGZlYXR1cmUuCisgKgorICogV2UgZG8gbm90IGN1cnJlbnRseSBsb29rIGF0IHJl
YWx0aW1lIG9yIHF1b3RhIG1ldGFkYXRhLCBzbyBpdCBpcyBzYWZlIHRvCisgKiByZWFkIGZpbGVz
eXN0ZW1zIHdpdGggdGhlIFhGU19TQl9GRUFUX0lOQ09NUEFUX01FVEFESVIgZmVhdHVyZS4KICAq
LwogI2RlZmluZSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9TVVBQT1JURUQgXAogCShYRlNfU0JfRkVB
VF9JTkNPTVBBVF9GVFlQRSB8IFwKQEAgLTEwNSw3ICsxMTcsMTAgQEAgR1JVQl9NT0RfTElDRU5T
RSAoIkdQTHYzKyIpOwogCSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9NRVRBX1VVSUQgfCBcCiAJIFhG
U19TQl9GRUFUX0lOQ09NUEFUX0JJR1RJTUUgfCBcCiAJIFhGU19TQl9GRUFUX0lOQ09NUEFUX05F
RURTUkVQQUlSIHwgXAotCSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9OUkVYVDY0KQorCSBYRlNfU0Jf
RkVBVF9JTkNPTVBBVF9OUkVYVDY0IHwgXAorCSBYRlNfU0JfRkVBVF9JTkNPTVBBVF9FWENIUkFO
R0UgfCBcCisJIFhGU19TQl9GRUFUX0lOQ09NUEFUX1BBUkVOVCB8IFwKKwkgWEZTX1NCX0ZFQVRf
SU5DT01QQVRfTUVUQURJUikKIAogc3RydWN0IGdydWJfeGZzX3NibG9jawogewoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
