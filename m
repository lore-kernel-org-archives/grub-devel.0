Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27449C7115A
	for <grub-devel@archiver.kernel.org>; Thu, 19 Jun 2025 12:58:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uSEpJ-0006B2-K0; Thu, 19 Jun 2025 08:57:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uSAjJ-00011U-27
 for grub-devel@gnu.org; Thu, 19 Jun 2025 04:34:41 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uSAjH-0008V1-8U
 for grub-devel@gnu.org; Thu, 19 Jun 2025 04:34:40 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HfVOKhJA2iPqP3rp0VaAWRr4DLoJ+rEvmUdVAo6XJqI=; b=MYZnmYtN36iA1CDZJH8JFj67Wo
 5S93VfhdH9Y5W8ASD1xHOr1jZNRr5nImNecQV7OI//680i8b6D9fBqm6H+6M2uIrStNU0ttMl/JKm
 EBYYBFugM4NTwdbDk8NZHEe4kW5GrrkVBBln/XaWMWhgNQXc3VVYyGG8gW36GZpv54jw=;
Received: by exim4;
	Thu, 19 Jun 2025 10:34:37 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HfVOKhJA2iPqP3rp0VaAWRr4DLoJ+rEvmUdVAo6XJqI=; b=MYZnmYtN36iA1CDZJH8JFj67Wo
 5S93VfhdH9Y5W8ASD1xHOr1jZNRr5nImNecQV7OI//680i8b6D9fBqm6H+6M2uIrStNU0ttMl/JKm
 EBYYBFugM4NTwdbDk8NZHEe4kW5GrrkVBBln/XaWMWhgNQXc3VVYyGG8gW36GZpv54jw=;
Received: by exim4;
	Thu, 19 Jun 2025 10:34:32 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 4/5] loader/efi/chainloader: Use shim loader image handle
 where available
Date: Thu, 19 Jun 2025 09:34:02 +0100
Message-Id: <20250619083403.457284-4-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250619083403.457284-1-km@mkukri.xyz>
References: <20250619083403.457284-1-km@mkukri.xyz>
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FROM_SUSPICIOUS_NTLD=0.498,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 19 Jun 2025 08:57:07 -0400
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

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKTm90IHJldXNpbmcg
dGhlc2UgaGFuZGxlcyB3aWxsIHJlc3VsdCBpbiBpbWFnZSBtZWFzdXJlbWVudHMgc2hvd2luZyB1
cAp0d2ljZSBpbiB0aGUgZXZlbnQgbG9nLgoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0
ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9h
ZGVyLmMgfCAyMSArKysrKysrKysrKysrLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNl
cnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2NoYWlubG9hZGVyLmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCmlu
ZGV4IDExYjY0YWMxYi4uZTc3YmQ4NjNjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9jaGFpbmxvYWRlci5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMK
QEAgLTMzLDYgKzMzLDcgQEAKICNpbmNsdWRlIDxncnViL2VmaS9lZmkuaD4KICNpbmNsdWRlIDxn
cnViL2VmaS9kaXNrLmg+CiAjaW5jbHVkZSA8Z3J1Yi9lZmkvbWVtb3J5Lmg+CisjaW5jbHVkZSA8
Z3J1Yi9lZmkvc2IuaD4KICNpbmNsdWRlIDxncnViL2NvbW1hbmQuaD4KICNpbmNsdWRlIDxncnVi
L2kxOG4uaD4KICNpbmNsdWRlIDxncnViL25ldC5oPgpAQCAtMzM3LDE2ICszMzgsMjAgQEAgZ3J1
Yl9jbWRfY2hhaW5sb2FkZXIgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51
c2VkKSksCiAgICAgfQogI2VuZGlmCiAKLSAgc3RhdHVzID0gZ3J1Yl9lZmlfbG9hZF9pbWFnZSAo
MCwgZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlLCBmaWxlX3BhdGgsCi0JCQkJYm9vdF9pbWFnZSwgc2l6
ZSwgJmltYWdlX2hhbmRsZSk7Ci0gIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VTUykKKyAg
aW1hZ2VfaGFuZGxlID0gZ3J1Yl9lZmlfZ2V0X2xhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlICgp
OworICBpZiAoaW1hZ2VfaGFuZGxlID09IE5VTEwpCiAgICAgewotICAgICAgaWYgKHN0YXR1cyA9
PSBHUlVCX0VGSV9PVVRfT0ZfUkVTT1VSQ0VTKQotCWdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9P
Rl9NRU1PUlksICJvdXQgb2YgcmVzb3VyY2VzIik7Ci0gICAgICBlbHNlCi0JZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UiKTsKKyAgICAgIHN0YXR1cyA9IGdy
dWJfZWZpX2xvYWRfaW1hZ2UgKDAsIGdydWJfZWZpX2ltYWdlX2hhbmRsZSwgZmlsZV9wYXRoLAor
CQkJCWJvb3RfaW1hZ2UsIHNpemUsICZpbWFnZV9oYW5kbGUpOworICAgICAgaWYgKHN0YXR1cyAh
PSBHUlVCX0VGSV9TVUNDRVNTKQorCXsKKwkgIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfT1VUX09G
X1JFU09VUkNFUykKKwkgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91
dCBvZiByZXNvdXJjZXMiKTsKKwkgIGVsc2UKKwkgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X09TLCAiY2Fubm90IGxvYWQgaW1hZ2UiKTsKIAotICAgICAgZ290byBmYWlsOworCSAgZ290byBm
YWlsOworCX0KICAgICB9CiAKICAgLyogTG9hZEltYWdlIGRvZXMgbm90IHNldCBhIGRldmljZSBo
YW5kbGVyIHdoZW4gdGhlIGltYWdlIGlzCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
