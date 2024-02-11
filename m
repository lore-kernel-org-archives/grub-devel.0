Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A872CC4829A
	for <grub-devel@archiver.kernel.org>; Sun, 11 Feb 2024 15:36:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rZBry-0006RC-HE; Sun, 11 Feb 2024 10:35:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1rZBrv-0006Qm-Rm
 for grub-devel@gnu.org; Sun, 11 Feb 2024 10:35:47 -0500
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1rZBrh-0007yp-1g
 for grub-devel@gnu.org; Sun, 11 Feb 2024 10:35:47 -0500
Received: from feynman.vault24.org (unknown [76.20.183.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id 23F38607B
 for <grub-devel@gnu.org>; Sun, 11 Feb 2024 10:35:31 -0500 (EST)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id 3F5E5302DCA6; Sun, 11 Feb 2024 10:35:30 -0500 (EST)
From: Jon DeVree <nuxi@vault24.org>
To: grub-devel@gnu.org
Cc: Jon DeVree <nuxi@vault24.org>
Subject: [PATCH] fs/xfs: Handle non-continuous data blocks in directory extents
Date: Sun, 11 Feb 2024 10:34:58 -0500
Message-ID: <20240211153457.31786-2-nuxi@vault24.org>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

VGhlIGRpcmVjdG9yeSBleHRlbnQgbGlzdCBkb2VzIG5vdCBoYXZlIHRvIGJlIGEgY29udGludW91
cyBsaXN0IG9mIGRhdGEKYmxvY2tzLiBXaGVuIEdSVUIgdHJpZXMgdG8gcmVhZCBhIG5vbi1leGlz
dGFudCBtZW1iZXIgb2YgdGhlIGxpc3QsCmdydWJfeGZzX3JlYWRfZmlsZSgpIHdpbGwgcmV0dXJu
IGEgYmxvY2sgb2YgemVybydlZCBtZW1vcnkuIENoZWNraW5nIGZvcgphIHplcm8nZWQgbWFnaWMg
bnVtYmVyIGlzIHN1ZmZpY2llbnQgdG8gc2tpcCB0aGlzIG5vbi1leGlzdGFudCBkYXRhCmJsb2Nr
LgoKUHJpb3IgdG8gY29tbWl0IDA3MzE4ZWU3ZSB0aGlzIHdhcyBoYW5kbGVkIGFzIGEgc3VidGxl
IHNpZGUgZWZmZWN0IG9mCnJlYWRpbmcgdGhlIChub24tZXhpc3RhbnQpIHRhaWwgZGF0YSBzdHJ1
Y3R1cmUuIFNpbmNlIHRoZSBibG9jayB3YXMKemVybydlZCB0aGUgY29tcHV0YXRpb24gb2YgdGhl
IG51bWJlciBvZiBkaXJlY3RvcnkgZW50cmllcyBpbiB0aGUgYmxvY2sKd291bGQgcmV0dXJuIDAg
YXMgd2VsbC4KCkZpeGVzOiAwNzMxOGVlN2UgKGZzL3hmczogRml4IFhGUyBkaXJlY3RvcnkgZXh0
ZW50IHBhcnNpbmcpCkZpeGVzOiBodHRwczovL2J1Z3ppbGxhLnJlZGhhdC5jb20vc2hvd19idWcu
Y2dpP2lkPTIyNTQzNzAKU2lnbmVkLW9mZi1ieTogSm9uIERlVnJlZSA8bnV4aUB2YXVsdDI0Lm9y
Zz4KLS0tCiBncnViLWNvcmUvZnMveGZzLmMgfCAxMCArKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMTAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94ZnMuYyBiL2dy
dWItY29yZS9mcy94ZnMuYwppbmRleCBiYzIyMjRkYmIuLmE2Y2NlOWNmZSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2ZzL3hmcy5jCisrKyBiL2dydWItY29yZS9mcy94ZnMuYwpAQCAtOTAyLDYgKzkw
Miw3IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAogCQkJ
CQlncnViX3hmc19maXJzdF9kZShkaXItPmRhdGEsIGRpcmJsb2NrKTsKIAkgICAgaW50IGVudHJp
ZXMgPSAtMTsKIAkgICAgY2hhciAqZW5kID0gZGlyYmxvY2sgKyBkaXJibGtfc2l6ZTsKKwkgICAg
Z3J1Yl91aW50MzJfdCBtYWdpYzsKIAogCSAgICBudW1yZWFkID0gZ3J1Yl94ZnNfcmVhZF9maWxl
IChkaXIsIDAsIDAsCiAJCQkJCSAgYmxrIDw8IGRpcmJsa19sb2cyLApAQCAtOTEyLDYgKzkxMywx
NSBAQCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkgICAg
ICAgIHJldHVybiAwOwogCSAgICAgIH0KIAorCSAgICAvKgorCSAgICAgKiBJZiB0aGlzIGRhdGEg
YmxvY2sgaXNuJ3QgYWN0dWFsbHkgcGFydCBvZiB0aGUgZXh0ZW50IGxpc3QgdGhlbgorCSAgICAg
KiBncnViX3hmc19yZWFkX2ZpbGUoKSByZXR1cm5zIGEgYmxvY2sgb2YgemVyb3MuIFNvIGlmIHRo
ZSBtYWdpYyBudW1iZXIKKwkgICAgICogZmllbGQgaXMgYWxsIHplcm9zIHRoZW4gdGhpcyBibG9j
ayBzaG91bGQgYmUgc2tpcHBlZC4KKwkgICAgICovCisJICAgIG1hZ2ljID0gKihncnViX3VpbnQz
Ml90ICopZGlyYmxvY2s7CisJICAgIGlmICghbWFnaWMpCisJICAgICAgY29udGludWU7CisKIAkg
ICAgLyoKIAkgICAgICogTGVhZiBhbmQgdGFpbCBpbmZvcm1hdGlvbiBhcmUgb25seSBpbiB0aGUg
ZGF0YSBibG9jayBpZiB0aGUgbnVtYmVyCiAJICAgICAqIG9mIGV4dGVudHMgaXMgMS4KLS0gCjIu
NDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
