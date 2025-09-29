Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55885CAC5B5
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 04:44:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v35jb-0004z3-9S; Mon, 29 Sep 2025 00:43:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v35jW-0004yp-TT
 for grub-devel@gnu.org; Mon, 29 Sep 2025 00:43:31 -0400
Received: from sender4-pp-o92.zoho.com ([136.143.188.92])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v35jM-0000vX-0J
 for grub-devel@gnu.org; Mon, 29 Sep 2025 00:43:28 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1759120984; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=iFrfGbUND7jXZxqXAkFXpfwRgsfhQqHjDrmH7f5ApIZpVHpN5erxooKuPCVEmSRpGgUCvNVMUsw6+n8mRcfv2HklCDo+Y/w+YcQDxxo0Jt51v6B0bAHZ8QXqF3N+I0y6HjiouYhzc+vaOorE/DlOfhDQ9Zqf4fkaWFz/5uTsJsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1759120984;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=b4HB2cCYeGbhcUVi6y7MkPggUluJLV9XIs+w2DHAXCA=; 
 b=HPzoaZCggx0vNVsvuaQ9XLvPYJven3cydQBkIoRuglqmjYY86yo3Z7FZW5qwX98mnD68fJF1Y+4s58ST4TOO6ZBWxq5tv5e9pCR+ZDq5+w5YeIznHH2qyv7HAT0GG7BIl1LyFwL0/et1EUjSJVjhdMYTrpKWHdxWedx7iBOFEJE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1759120984; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=b4HB2cCYeGbhcUVi6y7MkPggUluJLV9XIs+w2DHAXCA=;
 b=LQMBgbU3tVq2gjn/qlKdZIw1p0Bzjh30ZGsR0lvDbELOtTIWl7aAvGLAA2mM0eDi
 lbdNH6wHGpo4mtYhwLMS3m6kNca/HzGEGFlj72lZXqwyqLm+9Co6nEyyEkENt9xwlIF
 DfKvFvYmQMbvwuJce+oem+NoLlPEd+/X3VCUWH20=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1759120981587200.6175554519757;
 Sun, 28 Sep 2025 21:43:01 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Sun, 28 Sep 2025 21:43:01 -0700 (PDT)
Date: Mon, 29 Sep 2025 08:43:01 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>,
 "Andrew Hamilton" <adhamilt@gmail.com>
Message-ID: <19993c7fe3e.11742c1c455552.7689013802903905281@zohomail.com>
In-Reply-To: <20250928142949.142548-1-adhamilt@gmail.com>
References: <20250928142949.142548-1-adhamilt@gmail.com>
Subject: Re: [PATCH 0/1] Correct Video Corruption for EFI Plus Bochs
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr08011227edf984c8b89f0de1e142b25d0000e5d875d6bcccc41a9eb8c074ec6cddba40b2acc2d66f468ef3:zu08011227b62fae88dfc1c0d50de1945200003aafabb9a79d3c3ad3c7e8d9957a44fe12b619b10c7ce4d073:rf0801122b216e5235eb9559892b2461340000c63cbba98a7c4ca6463d4bd34ce6fbf5adc4fc87812f9eec094bcfd6cc:ZohoMail
Received-SPF: pass client-ip=136.143.188.92;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o92.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>,
 "daniel.kiper" <daniel.kiper@oracle.com>, benh <benh@debian.org>,
 bluca <bluca@debian.org>, kibi <kibi@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

IC0tLS0gT24gU3VuLCAyOCBTZXAgMjAyNSAxODoyOTo0OCArMDQwMCAgQW5kcmV3IEhhbWlsdG9u
IDxhZGhhbWlsdEBnbWFpbC5jb20+IHdyb3RlIC0tLSAKID4gRGlzYWJsZSBidWlsZGluZyB2aWRl
b19ib2NocyBmb3IgRUZJIHg4NiBwbGF0Zm9ybXMuIEZvciBFRkkgcGxhdGZvcm1zCiA+IGVmaV9n
b3Agb3IgZWZpX3VnYSBzaG91bGQgcHJvdmlkZSB0aGUgdmlkZW8gc3VwcG9ydC4gQ3VycmVudGx5
LAoKVGhhbmsgeW91ISBJIHRlc3RlZCB5b3VyIHBhdGNoLCBhbmQgaXQgaW5kZWVkIHNvbHZlcyB0
aGUgaXNzdWUuCkJ1dCB0aGUgcHJvYmxlbSBzdGlsbCBleGlzdHMgaWYgSSBwYXNzICItdmdhIGNp
cnJ1cyIgdG8gUWVtdS4KSS4gZS4gd2UgbmVlZCB0byBkaXNhYmxlIHZpZGVvX2NpcnJ1cywgdG9v
LgoKU28sIHBsZWFzZSwgZGlzYWJsZSBBTEwgdmlkZW8gZHJpdmVycywgZXhjZXB0IGZvciBlZmlf
Z29wIGFuZCBlZmlfdWdhLgoKQW5kIHRoaXMgc2hvdWxkIGFwcGx5IHRvIGFsbCBVRUZJIGFyY2hp
dGVjdHVyZXMsIG5vdCBvbmx5IHRvIHg4Ni4KLS0gCkFza2FyIFNhZmluCmh0dHBzOi8vdHlwZXMu
cGwvQHNhZmluYXNrYXIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
