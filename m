Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5E06CDB482
	for <grub-devel@archiver.kernel.org>; Thu, 19 Oct 2023 13:24:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qtT0M-0000c9-BX; Thu, 19 Oct 2023 09:24:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qtSzt-0008Bz-Py
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:23:35 -0400
Received: from 48.io ([37.205.10.103] helo=pruto.48.io)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qtSzq-0005LP-GM
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:23:32 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by pruto.48.io (Postfix) with ESMTPSA id 52C711A75D4;
 Thu, 19 Oct 2023 15:23:20 +0200 (CEST)
DMARC-Filter: OpenDMARC Filter v1.3.2 pruto.48.io 52C711A75D4
Authentication-Results: pruto.48.io;
 dmarc=none (p=none dis=none) header.from=48.io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=48.io; s=default;
 t=1697721800; bh=9iMIz7ngdw6Mfh0jAGpDSfZjo479vz72RWcgbWeO2bc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aRRu8NJgFjcnoxQ4xwgBxdK5/X+nggjK8spMUr1OP3fhIyqo2kwMbLN/iEMU6g3JG
 qDaQcx2KwQgFj16XZmaH6ZEw9kMer/2YQtPqN34wbdzvp7FgYRJow/OeS0SzKUImPW
 vIlVg9hnj2QuEeH95gOEwKAPEGDVkhIp/WYloCLA=
From: Richard Marko <srk@48.io>
To: grub-devel@gnu.org
Cc: Richard Marko <srk@48.io>
Subject: [PATCH v2 2/2] configure.ac: Make the DJVU_FONT_SOURCE configurable
 as --with-dejavufont=FILE
Date: Thu, 19 Oct 2023 15:22:52 +0200
Message-ID: <20231019132252.680191-2-srk@48.io>
In-Reply-To: <20231019132252.680191-1-srk@48.io>
References: <20231017155558.2453752-1-srk@48.io>
 <20231019132252.680191-1-srk@48.io>
MIME-Version: 1.0
Received-SPF: none client-ip=37.205.10.103; envelope-from=srk@48.io;
 helo=pruto.48.io
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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

Rm9udHMgbWlnaHQgYmUgbG9jYXRlZCBpbiBkaWZmZXJlbnQgbG9jYXRpb25zLAp0aGUgZGVmYXVs
dCBmb250cyAoVW5pZm9udCBhbmQgRGVqYVZ1IFNhbnMpIGFyZSBub3QgYXZhaWxhYmxlCm9uIGFs
bCBzeXN0ZW1zIG9yIG90aGVyIGZvbnRzIG1pZ2h0IGJlIHByZWZlcnJlZAoKU2lnbmVkLW9mZi1i
eTogUmljaGFyZCBNYXJrbyA8c3JrQDQ4LmlvPgotLS0KIGNvbmZpZ3VyZS5hYyB8IDMzICsrKysr
KysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlv
bnMoKyksIDEzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZp
Z3VyZS5hYwppbmRleCA3YjhjMzY5OGMuLmMxOTc3OWMxNCAxMDA2NDQKLS0tIGEvY29uZmlndXJl
LmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTc5Niw4ICsxNzk2LDYgQEAgQ1BQRkxBR1M9IiRT
QVZFRF9DUFBGTEFHUyIKIExERkxBR1M9IiRTQVZFRF9MREZMQUdTIgogCiAKLURKVlVfRk9OVF9T
T1VSQ0U9Ci0KIHN0YXJmaWVsZF9leGN1c2U9CiAKIEFDX0FSR19FTkFCTEUoW2dydWItdGhlbWVz
XSwKQEAgLTE4MTEsMTkgKzE4MDksMjggQEAgaWYgdGVzdCB4IiRzdGFyZmllbGRfZXhjdXNlIiA9
IHggJiYgdGVzdCB4IiRlbmFibGVfYnVpbGRfZ3J1Yl9ta2ZvbnQiID0geG5vIDsgdGgKICAgc3Rh
cmZpZWxkX2V4Y3VzZT0iTm8gYnVpbGQtdGltZSBncnViLW1rZm9udCIKIGZpCiAKLWlmIHRlc3Qg
eCIkc3RhcmZpZWxkX2V4Y3VzZSIgPSB4OyB0aGVuCi0gICBmb3IgZXh0IGluIHBjZiBwY2YuZ3og
YmRmIGJkZi5neiB0dGYgdHRmLmd6OyBkbwotICAgICBmb3IgZGlyIGluIC4gL3Vzci9zcmMgL3Vz
ci9zaGFyZS9mb250cy9YMTEvbWlzYyAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlL3R0Zi1kZWph
dnUgL3Vzci9zaGFyZS9mb250cy9kZWphdnUgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZTsgZG8K
LSAgICAgICAgaWYgdGVzdCAtZiAiJGRpci9EZWphVnVTYW5zLiRleHQiOyB0aGVuCi0gICAgICAg
ICAgREpWVV9GT05UX1NPVVJDRT0iJGRpci9EZWphVnVTYW5zLiRleHQiCi0gICAgICAgICAgYnJl
YWsgMgotICAgICAgICBmaQorQUNfQVJHX1dJVEgoW2RlamF2dWZvbnRdLAorICAgICAgICAgICAg
QVNfSEVMUF9TVFJJTkcoWy0td2l0aC1kZWphdnVmb250PUZJTEVdLAorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgW3NldCB0aGUgRGVqZVZ1IHNvdXJjZSBbW2d1ZXNzZWRdXV0pKQorCitpZiB0
ZXN0ICJ4JHdpdGhfZGVqYXZ1Zm9udCIgPSB4OyB0aGVuCisgICMgc2VhcmNoIGluIHdlbGwta25v
d24gZGlyZWN0b3JpZXMKKyAgaWYgdGVzdCB4IiRzdGFyZmllbGRfZXhjdXNlIiA9IHg7IHRoZW4K
KyAgICAgZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5nejsgZG8KKyAg
ICAgICBmb3IgZGlyIGluIC4gL3Vzci9zcmMgL3Vzci9zaGFyZS9mb250cy9YMTEvbWlzYyAvdXNy
L3NoYXJlL2ZvbnRzL3RydWV0eXBlL3R0Zi1kZWphdnUgL3Vzci9zaGFyZS9mb250cy9kZWphdnUg
L3Vzci9zaGFyZS9mb250cy90cnVldHlwZTsgZG8KKyAgICAgICAgICBpZiB0ZXN0IC1mICIkZGly
L0RlamFWdVNhbnMuJGV4dCI7IHRoZW4KKyAgICAgICAgICAgIERKVlVfRk9OVF9TT1VSQ0U9IiRk
aXIvRGVqYVZ1U2Fucy4kZXh0IgorICAgICAgICAgICAgYnJlYWsgMgorICAgICAgICAgIGZpCisg
ICAgICAgZG9uZQogICAgICBkb25lCi0gICBkb25lCiAKLSAgIGlmIHRlc3QgIngkREpWVV9GT05U
X1NPVVJDRSIgPSB4OyB0aGVuCi0gICAgIHN0YXJmaWVsZF9leGN1c2U9Ik5vIERlamFWdSBmb3Vu
ZCIKLSAgIGZpCisgICAgIGlmIHRlc3QgIngkREpWVV9GT05UX1NPVVJDRSIgPSB4OyB0aGVuCisg
ICAgICAgc3RhcmZpZWxkX2V4Y3VzZT0iTm8gRGVqYVZ1IGZvdW5kIgorICAgICBmaQorICBmaQor
ZWxzZQorICBESlZVX0ZPTlRfU09VUkNFPSIkd2l0aF9kZWphdnVmb250IgogZmkKIAogaWYgdGVz
dCB4IiRlbmFibGVfZ3J1Yl90aGVtZXMiID0geHllcyAmJiAgdGVzdCB4IiRzdGFyZmllbGRfZXhj
dXNlIiAhPSB4OyB0aGVuCi0tIAoyLjQyLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
