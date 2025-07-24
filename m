Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D718C83F1A
	for <grub-devel@archiver.kernel.org>; Thu, 24 Jul 2025 13:04:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uevbd-0002Sh-13; Thu, 24 Jul 2025 09:03:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uevba-0002QM-Na
 for grub-devel@gnu.org; Thu, 24 Jul 2025 09:03:26 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uevbU-000242-64
 for grub-devel@gnu.org; Thu, 24 Jul 2025 09:03:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pimC/1ELfluw+AzVINtJkJObXt3G8ITfpo8HnT8PF1E=; b=pKL+LDV5hwrnKrx3H4VD7vUNCv
 XFPHbmgCj4FGGM8TgYtjZZO7V/Mt0POj8KfQKpxw4mW9WYxckfFOTDvs2f7NvmLuPbcDlCX/fPHPo
 ISOqTPEQBbfQw18Lht/9EJeoFjQbYHsbGJKZSkeK/wvqiknbyMjPg+hHwjv57B2CLrVs=;
Received: by exim4;
	Thu, 24 Jul 2025 15:03:18 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pimC/1ELfluw+AzVINtJkJObXt3G8ITfpo8HnT8PF1E=; b=pKL+LDV5hwrnKrx3H4VD7vUNCv
 XFPHbmgCj4FGGM8TgYtjZZO7V/Mt0POj8KfQKpxw4mW9WYxckfFOTDvs2f7NvmLuPbcDlCX/fPHPo
 ISOqTPEQBbfQw18Lht/9EJeoFjQbYHsbGJKZSkeK/wvqiknbyMjPg+hHwjv57B2CLrVs=;
Received: by exim4;
	Thu, 24 Jul 2025 15:03:17 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 2/2] configure.ac: Generate tar-ustar tarball instead of
 tar-v7
Date: Thu, 24 Jul 2025 14:03:05 +0100
Message-Id: <20250724130305.1086519-2-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250724130305.1086519-1-km@mkukri.xyz>
References: <20250724130305.1086519-1-km@mkukri.xyz>
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns11.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FROM_SUSPICIOUS_NTLD=0.5,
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

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKU29tZSBvZiBvdXIg
cGF0aHMgYXJlIHRvbyBsb25nIGZvciB0YXItdjcgYXQgdGhpcyBwb2ludCwgYnV0IHRhci11c3Rh
cgppcyBzdXBwb3J0ZWQgYnkgZXNzZW50aWFsbHkgZXZlcnl0aGluZywgc28gbGV0J3MgdXNlIHRo
YXQuCgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+
Ci0tLQogY29uZmlndXJlLmFjIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
LCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFj
CmluZGV4IDgzZTNkZGY5MC4uMTAzNjYzOGE5IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysr
IGIvY29uZmlndXJlLmFjCkBAIC01Myw3ICs1Myw3IEBAIHNhdmVfcHJvZ3JhbV9wcmVmaXg9IiR7
cHJvZ3JhbV9wcmVmaXh9IgogQUNfQ0FOT05JQ0FMX1RBUkdFVAogcHJvZ3JhbV9wcmVmaXg9IiR7
c2F2ZV9wcm9ncmFtX3ByZWZpeH0iCiAKLUFNX0lOSVRfQVVUT01BS0UoWzEuMTFdKQorQU1fSU5J
VF9BVVRPTUFLRShbMS4xMSB0YXItdXN0YXJdKQogQUNfUFJFUkVRKDIuNjQpCiBBQ19DT05GSUdf
U1JDRElSKFtpbmNsdWRlL2dydWIvZGwuaF0pCiBBQ19DT05GSUdfSEVBREVSUyhbY29uZmlnLXV0
aWwuaF0pCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
