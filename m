Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72CBFC369C7
	for <grub-devel@archiver.kernel.org>; Wed, 16 Apr 2025 20:12:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u596V-0003Tl-KW; Wed, 16 Apr 2025 16:11:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paymon@encs.concordia.ca>)
 id 1u596H-0003Sa-FK
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:11:13 -0400
Received: from perseverance.encs.concordia.ca ([132.205.96.94])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paymon@encs.concordia.ca>) id 1u596F-00079c-BJ
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:11:13 -0400
X-Scanned-By: MIMEDefang 3.1 on perseverance.encs.concordia.ca at 2025-04-16
 16:11:09 EDT
Received: from frostbite.encs.concordia.ca (frostbite.encs.concordia.ca
 [132.205.47.172] port 37832)
 by perseverance.encs.concordia.ca (envelope-from paymon@encs.concordia.ca)
 (8.17.1/8.17.1) with ESMTP id 53GKB9Q2014401
 for <grub-devel@gnu.org>; Wed, 16 Apr 2025 16:11:09 -0400
DKIM-Filter: OpenDKIM Filter v2.11.0 perseverance.encs.concordia.ca
 53GKB9Q2014401
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=encs.concordia.ca;
 s=perseverance-2024; t=1744834269;
 bh=FMgKn1L0IbwyPV/cUDvTzuWbrNH2PbDfHYep06ETI5c=;
 h=Date:From:To:Subject:References:In-Reply-To:From;
 b=ruLeQVhcn4xFRXa25C2tItAvDKWdxf6b7g9g0KjWB4W5c219YlT+5bwmlEy0quima
 ExsltkAYiMcEeTniPNswM0m27dqpVZqH6Fm4yoPAUFZYcLIAOLSFG8eKKdGnR/qI6q
 v9hS9jVooktGu6NQcSi3NkxCp8gH5iGKpk/2d4rM=
Received: by frostbite.encs.concordia.ca (Postfix, from userid 60092)
 id 802DE2909D4E; Wed, 16 Apr 2025 16:11:09 -0400 (EDT)
Date: Wed, 16 Apr 2025 16:11:09 -0400
From: Paymon <paymon@encs.concordia.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
Message-ID: <7k6z7ibdia6hcb5xckg4hkfxxqfqdeokkxg7vekhcs3ilmbghy@erx5dseo7ift>
References: <20250416195914.3936384-1-paymon@encs.concordia.ca>
 <CAEaD8JOdCPmcND+uLENgKdRETddkchgUn5rQfPtsWuwYV_xEWQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JOdCPmcND+uLENgKdRETddkchgUn5rQfPtsWuwYV_xEWQ@mail.gmail.com>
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

T24gV2VkLCBBcHIgMTYsIDIwMjUgYXQgMTE6MDM6NDZQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gVGhpcyB3aWxsIGJyZWFrIHN5c3RlbXMgdGhhdCBoYXZl
IGEgYnVnIG9mIG1hcHBpbmcgb25seSA0R2lCIG9mIFJBTS4KCmkgYW0gc3VyZSBpdCBkb2VzLiBp
IHNob3VsZCBoYXZlIHRhZ2dlZCBpdCBSRkMuCgo+IFRoaXMgY29kZSBpcyBhIHdvcmthcm91bmQg
Zm9yIHRoYXQgYnVnLiBXaGljaCBzeXN0ZW0gZG8geW91IHVzZT8gSXMgaXQgYW4KPiB4NjQ/Cgp5
ZXMsIGRlbGwgcHJlY2lzaW9uIDM2NjAgKEludGVsIENvcmUgaTlrIGFwcGFyZW50bHkpCgo+IElm
IHNvIEkgc2VlIGEgc29sdXRpb24gaW4gaGF2aW5nIGEgY29kZSB0aGF0IHdvdWxkIGNoZWNrIHBh
Z2luZyB0YWJsZSBhbmQKPiB0aGVuIGRlY2lkZSBvbiBtYXhpbXVtIHVzYWJsZSBtZW1vcnkKCmFu
eSBvdGhlciBhcmNoIGRvaW5nIHRoaXMgdGhhdCBpIGNhbiBpbWl0YXRlPwoKLS0gCgogICAgICAg
ICAgICAgICBQYXltb24KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
