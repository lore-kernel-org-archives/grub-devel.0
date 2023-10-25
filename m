Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D811C0032E
	for <grub-devel@archiver.kernel.org>; Wed, 25 Oct 2023 12:05:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qvcdV-0006KN-UF; Wed, 25 Oct 2023 08:05:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qvcdT-0006Js-LB
 for grub-devel@gnu.org; Wed, 25 Oct 2023 08:05:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qvcdR-00078x-Q6
 for grub-devel@gnu.org; Wed, 25 Oct 2023 08:05:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50790 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2206287AbjJYME6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Oct 2023 14:04:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Oct 2023 14:04:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Marta Lewandowska <mlewando@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Jon DeVree <nuxi@vault24.org>, sebastian@breakpoint.cc,
 lidong.chen@oracle.com
Subject: Re: [PATCH v4] fs/xfs: Fix XFS directory extent parsing
Message-ID: <20231025120457.p6dmixvivaub7c7o@tomti.i.net-space.pl>
References: <20231018030347.36174-1-nuxi@vault24.org>
 <20231018162325.4cfbohhcblkq3qzn@tomti.i.net-space.pl>
 <3dc55417-14f1-200b-982c-47a6469dfcb8@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3dc55417-14f1-200b-982c-47a6469dfcb8@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gVHVlLCBPY3QgMjQsIDIwMjMgYXQgMDg6NDY6MDNBTSArMDIwMCwgTWFydGEgTGV3YW5kb3dz
a2Egd3JvdGU6Cj4gSGksCj4gSSBhbHNvIGFwcGxpZWQgYm90aCBwYXRjaGVzLCBhbmQgdGVzdGVk
IHRoZW0gb24gYWFyY2g2NCwgcHBjNjRsZSwgYW5kCj4gb24geDY0IFVFRkkgYW5kIEJJT1MuIE1h
Y2hpbmVzIHdlcmUgYWxsIGFibGUgdG8gYm9vdCwgYW5kIG91cm5vcm1hbAo+IGdhdGluZyB0ZXN0
cyBwYXNzZWQuCgpDb29sISBUaGFua3MgYSBsb3QgZm9yIHJ1bm5pbmcgdGhlIHRlc3RzLiBNYXkg
SSBhZGQgIlRlc3RlZC1ieTogTWFydGEgTGV3YW5kb3dza2EgPG1sZXdhbmRvQHJlZGhhdC5jb20+
Igp0byB0aGUgcGF0Y2ggb24geW91ciBiZWhhbGY/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
