Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84A61C369D1
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 20:34:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7KJA-0006Ih-MI; Tue, 22 Apr 2025 16:33:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paymon@encs.concordia.ca>)
 id 1u7KJ8-0006Ht-KF
 for grub-devel@gnu.org; Tue, 22 Apr 2025 16:33:30 -0400
Received: from perseverance.encs.concordia.ca ([132.205.96.94])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paymon@encs.concordia.ca>) id 1u7KJ5-0004vh-T3
 for grub-devel@gnu.org; Tue, 22 Apr 2025 16:33:30 -0400
X-Scanned-By: MIMEDefang 3.1 on perseverance.encs.concordia.ca at 2025-04-22
 16:33:24 EDT
Received: from frostbite.encs.concordia.ca (frostbite.encs.concordia.ca
 [132.205.47.172] port 47102)
 by perseverance.encs.concordia.ca (envelope-from paymon@encs.concordia.ca)
 (8.17.1/8.17.1) with ESMTP id 53MKXONe009241; 
 Tue, 22 Apr 2025 16:33:24 -0400
DKIM-Filter: OpenDKIM Filter v2.11.0 perseverance.encs.concordia.ca
 53MKXONe009241
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=encs.concordia.ca;
 s=perseverance-2024; t=1745354004;
 bh=f+HvOrJ12LXuv1TQkBDEywdA3CZZRvneClcrxEyWECA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=X2GXYBHkC4Mg06aaMzuS4ans8JQZgwep5y2g6Rd9n020l4Fn9UrjwHFNhbnz/0yhy
 Vq1c8LfdWOcWv2Q6HN/qZom7p2yj0E/m2LG9UlX8GYz4gaZ1t02Zi/VJ+sh9NH5not
 7fIGstS8TxIGye4SyGBcH+vgAKwLWHxV0awXGWZo=
Received: by frostbite.encs.concordia.ca (Postfix, from userid 60092)
 id 9127D291E27D; Tue, 22 Apr 2025 16:33:24 -0400 (EDT)
Date: Tue, 22 Apr 2025 16:33:24 -0400
From: Paymon <paymon@encs.concordia.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 1/2] x86_64-efi: Ensure that memory is mapped when
 allocating This is a replacement workaround for EFIs that do not map memory
 above 4G and allows to increase maximum available address to 128TiB
Message-ID: <l2em7frqbbfqynj73jjzdccgjjh63dtsehurrtjt7r4xpv7v2x@uabgbchcb62f>
References: <20250422201335.864470-1-paymon@encs.concordia.ca>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250422201335.864470-1-paymon@encs.concordia.ca>
Received-SPF: pass client-ip=132.205.96.94;
 envelope-from=paymon@encs.concordia.ca; helo=perseverance.encs.concordia.ca
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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

b29wcyEgc29ycnkgYWJvdXQgdGhlIG1lc3M7IHBsZWFzZSBkaXNjYXJkLgoKLS0gCgogICAgICAg
ICAgICAgICBQYXltb24KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
