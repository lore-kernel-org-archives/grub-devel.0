Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E2B8CA0EEB
	for <grub-devel@archiver.kernel.org>; Tue, 19 Aug 2025 13:13:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoM9i-0005DU-R2; Tue, 19 Aug 2025 09:13:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uoM9g-0005D0-SH
 for grub-devel@gnu.org; Tue, 19 Aug 2025 09:13:36 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uoM9e-0007S7-1O
 for grub-devel@gnu.org; Tue, 19 Aug 2025 09:13:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U58Nbam76J9zITrJYR7KcLCR9vZnpD8Yb9sB6ldyg+c=; b=BR04zXP5joS4a6G3GJMjtUyk0y
 khF9vS8h63WZGJOGCvuAEEhfEQlbtkEk3/n7A0jTCUoLXk7yK0rzOJPnsyzD5TOwR/+OE6Rl39Yyu
 nw2MmZG7ctMm4mhywQYYKEwaD6etYJlZw9EynvOqGkeDEIYBQ3okzgs6SaEF18jPvCr8=;
Received: by exim4;
	Tue, 19 Aug 2025 15:13:26 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U58Nbam76J9zITrJYR7KcLCR9vZnpD8Yb9sB6ldyg+c=; b=BR04zXP5joS4a6G3GJMjtUyk0y
 khF9vS8h63WZGJOGCvuAEEhfEQlbtkEk3/n7A0jTCUoLXk7yK0rzOJPnsyzD5TOwR/+OE6Rl39Yyu
 nw2MmZG7ctMm4mhywQYYKEwaD6etYJlZw9EynvOqGkeDEIYBQ3okzgs6SaEF18jPvCr8=;
Received: by exim4;
	Tue, 19 Aug 2025 15:13:22 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] util/bash-completion.d/Makefile.am: s/mkrescure/mkrescue/g
Date: Tue, 19 Aug 2025 14:13:10 +0100
Message-Id: <20250819131310.1256994-1-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FROM_SUSPICIOUS_NTLD=0.499, FROM_SUSPICIOUS_NTLD_FP=1.999,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKVGhpcyBpcyBhIHR5
cG8gdGhhdCB3YXMgc3RvcHBpbmcgdGhpcyBiYXNoLWNvbXBsZXRpb24gZnJvbSBiZWluZwppbnN0
YWxsZWQuCgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5j
b20+Ci0tLQogdXRpbC9iYXNoLWNvbXBsZXRpb24uZC9NYWtlZmlsZS5hbSB8IDQgKystLQogMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS91dGlsL2Jhc2gtY29tcGxldGlvbi5kL01ha2VmaWxlLmFtIGIvdXRpbC9iYXNoLWNvbXBsZXRp
b24uZC9NYWtlZmlsZS5hbQppbmRleCAzM2ZmZjk1NDYuLmVkZTE0YWZjZiAxMDA2NDQKLS0tIGEv
dXRpbC9iYXNoLWNvbXBsZXRpb24uZC9NYWtlZmlsZS5hbQorKysgYi91dGlsL2Jhc2gtY29tcGxl
dGlvbi5kL01ha2VmaWxlLmFtCkBAIC01MCw3ICs1MCw3IEBAIENMRUFORklMRVMgPSAkKGJhc2hf
Y29tcGxldGlvbl9zY3JpcHQpIFwKIAkkKGdydWJfbWtmb250X3NjcmlwdCkgXAogCSQoZ3J1Yl9t
a2ltYWdlX3NjcmlwdCkgXAogCSQoZ3J1Yl9ta3Bhc3N3ZF9wYmtkZjJfc2NyaXB0KSBcCi0JJChn
cnViX21rcmVzY3VyZV9zY3JpcHQpIFwKKwkkKGdydWJfbWtyZXNjdWVfc2NyaXB0KSBcCiAJJChn
cnViX3Byb2JlX3NjcmlwdCkgXAogCSQoZ3J1Yl9yZWJvb3Rfc2NyaXB0KSBcCiAJJChncnViX3Nj
cmlwdF9jaGVja19zY3JpcHQpIFwKQEAgLTY3LDcgKzY3LDcgQEAgYmFzaGNvbXBsZXRpb25fREFU
QSA9ICQoYmFzaF9jb21wbGV0aW9uX3NjcmlwdCkgXAogCSQoZ3J1Yl9ta2ZvbnRfc2NyaXB0KSBc
CiAJJChncnViX21raW1hZ2Vfc2NyaXB0KSBcCiAJJChncnViX21rcGFzc3dkX3Bia2RmMl9zY3Jp
cHQpIFwKLQkkKGdydWJfbWtyZXNjdXJlX3NjcmlwdCkgXAorCSQoZ3J1Yl9ta3Jlc2N1ZV9zY3Jp
cHQpIFwKIAkkKGdydWJfcHJvYmVfc2NyaXB0KSBcCiAJJChncnViX3JlYm9vdF9zY3JpcHQpIFwK
IAkkKGdydWJfc2NyaXB0X2NoZWNrX3NjcmlwdCkgXAotLSAKMi4zOS41CgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
