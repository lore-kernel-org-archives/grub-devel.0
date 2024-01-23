Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3FACAC47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 20:48:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSNgi-0007tk-AW; Tue, 23 Jan 2024 15:48:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=CVyA=JB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rSNgf-0007tE-M2; Tue, 23 Jan 2024 15:48:01 -0500
Received: from domu-toccata.ens-lyon.fr ([140.77.166.138]
 helo=sonata.ens-lyon.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=CVyA=JB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rSNge-00015G-8N; Tue, 23 Jan 2024 15:48:01 -0500
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 4538EA0335;
 Tue, 23 Jan 2024 21:47:58 +0100 (CET)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id ENcHG4xFWlcv; Tue, 23 Jan 2024 21:47:58 +0100 (CET)
Received: from begin (aamiens-653-1-111-57.w83-192.abo.wanadoo.fr
 [83.192.234.57])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 26E9EA0105;
 Tue, 23 Jan 2024 21:47:58 +0100 (CET)
Received: from samy by begin with local (Exim 4.97)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1rSNgb-000000033we-3W45; Tue, 23 Jan 2024 21:47:57 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Cc: bug-hurd@gnu.org,
	Samuel Thibault <samuel.thibault@ens-lyon.org>
Subject: [PATCHv2] hurd: Find proper ld.so on 64-bit systems
Date: Tue, 23 Jan 2024 21:47:56 +0100
Message-ID: <20240123204756.730141-1-samuel.thibault@ens-lyon.org>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=CVyA=JB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIDY0Yml0IEFCSSBkZWZpbmVzIGxkLnNvIHRvIGJlIC9saWIvbGQteDg2LTY0LnNvLjEKClNp
Z25lZC1vZmYtYnk6IFNhbXVlbCBUaGliYXVsdCA8c2FtdWVsLnRoaWJhdWx0QGVucy1seW9uLm9y
Zz4KLS0tCiB1dGlsL2dydWIuZC8xMF9odXJkLmluIHwgMTEgKysrKysrKysrLS0KIDEgZmlsZSBj
aGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLmQvMTBfaHVyZC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2h1cmQuaW4KaW5kZXggN2QxZTQ2
MzkxLi5mOWMzOTRlY2IgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzEwX2h1cmQuaW4KKysrIGIv
dXRpbC9ncnViLmQvMTBfaHVyZC5pbgpAQCAtOTEsNyArOTEsMTQgQEAgaWYgJHthdF9sZWFzdF9v
bmV9IDsgdGhlbiA6IDsgZWxzZQogICBleGl0IDAKIGZpCiAKLWlmICR7YWxsX29mX3RoZW19ICYm
IHRlc3QgLWUgL2xpYi9sZC5zby4xIDsgdGhlbiA6IDsgZWxzZQoraWYgdGVzdCAtZSAnL2xpYi9s
ZC5zby4xJyA7IHRoZW4KKyAgTERfU089L2xpYi9sZC5zby4xCitmaQoraWYgdGVzdCAtZSAnL2xp
Yi9sZC14ODYtNjQuc28uMScgOyB0aGVuCisgIExEX1NPPS9saWIvbGQteDg2LTY0LnNvLjEKK2Zp
CisKK2lmICR7YWxsX29mX3RoZW19ICYmIHRlc3QgLW4gIiRMRF9TTyIgOyB0aGVuIDogOyBlbHNl
CiAgIGdldHRleHQgIlNvbWUgSHVyZCBzdHVmZiBmb3VuZCwgYnV0IG5vdCBlbm91Z2ggdG8gYm9v
dC4iID4mMgogICBlY2hvID4mMgogICBleGl0IDEKQEAgLTIxMCw3ICsyMTcsNyBAQCBFT0YKIAkJ
CSRob3N0X3BvcnRzIFxcCiAJCQktLWV4ZWMtc2VydmVyLXRhc2s9J1wke2V4ZWMtdGFza30nIC1U
IHR5cGVkICdcJHtyb290fScgXFwKIAkJCSdcJChmcy10YXNrPXRhc2stY3JlYXRlKScgJHJlc3Vt
ZV90YXNrCi0JbW9kdWxlCQkvbGliL2xkLnNvLjEgZXhlYyAvaHVyZC9leGVjICdcJChleGVjLXRh
c2s9dGFzay1jcmVhdGUpJworCW1vZHVsZQkJJExEX1NPIGV4ZWMgL2h1cmQvZXhlYyAnXCQoZXhl
Yy10YXNrPXRhc2stY3JlYXRlKScKIH0KIEVPRgogCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
