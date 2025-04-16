Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15C2CC369C7
	for <grub-devel@archiver.kernel.org>; Wed, 16 Apr 2025 20:35:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u59TV-0007wP-Uc; Wed, 16 Apr 2025 16:35:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paymon@encs.concordia.ca>)
 id 1u59TQ-0007tR-8r
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:35:09 -0400
Received: from perseverance.encs.concordia.ca ([132.205.96.94])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paymon@encs.concordia.ca>) id 1u59TN-0005hy-I3
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:35:07 -0400
X-Scanned-By: MIMEDefang 3.1 on perseverance.encs.concordia.ca at 2025-04-16
 16:35:03 EDT
Received: from frostbite.encs.concordia.ca (frostbite.encs.concordia.ca
 [132.205.47.172] port 46276)
 by perseverance.encs.concordia.ca (envelope-from paymon@encs.concordia.ca)
 (8.17.1/8.17.1) with ESMTP id 53GKZ3Dp024188
 for <grub-devel@gnu.org>; Wed, 16 Apr 2025 16:35:03 -0400
DKIM-Filter: OpenDKIM Filter v2.11.0 perseverance.encs.concordia.ca
 53GKZ3Dp024188
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=encs.concordia.ca;
 s=perseverance-2024; t=1744835703;
 bh=NjNB/lfRxgk1vyYa9brw6F5pOHZ2dEhQVeGelcJccfE=;
 h=Date:From:To:Subject:References:In-Reply-To:From;
 b=PXC2clyVmb6Jp2tUAJNBnarl9JRi1gIjOif0gSAG6bASH2wCwoJG275tVF6+bfCuO
 E8bLiLw0kjacbCsNr7SQRYkt/BMzb1pOB4jmJ1v+Mf5ttQON+YKtGLdG7tOjUXGAJn
 JitLqxfEtg5NQU4qgfWZocWLU2Uc3R+DoICh8y3Y=
Received: by frostbite.encs.concordia.ca (Postfix, from userid 60092)
 id 7BFD82909D52; Wed, 16 Apr 2025 16:35:03 -0400 (EDT)
Date: Wed, 16 Apr 2025 16:35:03 -0400
From: Paymon <paymon@encs.concordia.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
Message-ID: <wjwxrpf4r54gylrulod6qudixdekpdxqcydvzbc5pkrs7bdtwc@wtsrpxz7ihf7>
References: <20250416195317.3935851-1-paymon@encs.concordia.ca>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250416195317.3935851-1-paymon@encs.concordia.ca>
Received-SPF: pass client-ip=132.205.96.94;
 envelope-from=paymon@encs.concordia.ca; helo=perseverance.encs.concordia.ca
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

aHVoLCBpIHRob3VnaHQgZWdnIHJlamVjdGVkIHRoZSBmaXJzdCBvbmUgYmVjYXVzZSBpdCB3YXMg
dHJ5aW5nIHRscy4KCmFueXdheXMsIGRpc2NhcmQgdGhpcyBvbmUgcGxlYXNlOyBpdCdzIGEgZHVw
bGljYXRlLgoKLS0gCgogICAgICAgICAgICAgICBQYXltb24KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
