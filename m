Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1A71CA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 14:36:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utS7C-0005v5-C4; Tue, 02 Sep 2025 10:36:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1utS6e-0005iM-Br
 for grub-devel@gnu.org; Tue, 02 Sep 2025 10:35:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1utS6b-0001lH-Hd
 for grub-devel@gnu.org; Tue, 02 Sep 2025 10:35:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49470 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78664AblIBOfV (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 2 Sep 2025 16:35:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 2 Sep 2025 16:35:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Ana=EBlle?= Cazuc <acazuc@acazuc.fr>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-image: fix riscv32 relocation offset
Message-ID: <20250902143519.dx5sr5myfzi3y6a4@tomti.i.net-space.pl>
References: <20250902095051.2656269-1-acazuc@acazuc.fr>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902095051.2656269-1-acazuc@acazuc.fr>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMTE6NTA6NTFBTSArMDIwMCwgQW5hw6tsbGUgQ2F6dWMg
d3JvdGU6Cj4gV2hlbiB1c2luZyBncnViLW1rcmVzY3VlIGZvciBhIHJpc2N2MzIgdGFyZ2V0LCBh
biBpbnZhbGlkIGltcGxpY2l0Cj4gY2FzdCBvbiB0aGUgb2Zmc2V0IGNhbGN1bGF0aW9uIHByb2R1
Y2VzIGFuIGVycm9yIGR1cmluZyB0aGUgcmVsb2NhdGlvbgo+IHByb2Nlc3M6IGdydWItbWtyZXNj
dWU6IGVycm9yOiB0YXJnZXQgWFhYIG5vdCByZWFjaGFibGUgZnJvbSBwYz1mYy4KPgo+IFRoaXMg
cGF0Y2ggYWRkcyBhbiBleHBsaWNpdCBpbnQ2NF90IGNhc3QgdG8gY29tcHV0ZSB0aGUgb2Zmc2V0
IGFzIGEKPiA2NGJpdCBzdWJ0cmFjdGlvbi4KPgo+IFNpZ25lZC1vZmYtYnk6IEFuYcOrbGxlIENh
enVjIDxhY2F6dWNAYWNhenVjLmZyPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
