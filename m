Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C30D6CDB474
	for <grub-devel@archiver.kernel.org>; Wed, 18 Oct 2023 02:50:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qswdc-0001PJ-S8; Tue, 17 Oct 2023 22:50:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qswdW-0001Ou-3F
 for grub-devel@gnu.org; Tue, 17 Oct 2023 22:50:18 -0400
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qswdU-0008Hf-Lw
 for grub-devel@gnu.org; Tue, 17 Oct 2023 22:50:17 -0400
Received: from feynman.vault24.org (unknown [IPv6:2601:40f:4000:c7d8::14])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id B373E6129;
 Tue, 17 Oct 2023 22:50:14 -0400 (EDT)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id 17D02302DCA8; Tue, 17 Oct 2023 22:50:14 -0400 (EDT)
Date: Tue, 17 Oct 2023 22:50:13 -0400
From: Jon DeVree <nuxi@vault24.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Lidong Chen <lidong.chen@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] fs/xfs: Incorrect short form directory data boundary
 check
Message-ID: <ZS9H5exHL1g3aK37@feynman.vault24.org>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>,
 Lidong Chen <lidong.chen@oracle.com>, grub-devel@gnu.org
References: <20230928223344.4027957-1-lidong.chen@oracle.com>
 <20231016175415.o7o6k3qx2ehkpn5a@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231016175415.o7o6k3qx2ehkpn5a@tomti.i.net-space.pl>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

T24gTW9uLCBPY3QgMTYsIDIwMjMgYXQgMTk6NTQ6MTUgKzAyMDAsIERhbmllbCBLaXBlciB3cm90
ZToKPiBKb24sIG1heSBJIGFzayB5b3UgdG8gdGFrZSBhIGxvb2sgYXQgdGhpcyBwYXRjaD8gRG9l
cyBub3QgaXQgY29uZmxpY3QKPiB3aXRoIHlvdXIgWEZTIHBhdGNoIFsxXS4KPiAKClRoZXkgYXJl
IHNpbWlsYXIgYnV0IGRpc3RpbmN0IGNvZGUgcGF0aHMuIFRoaXMgcGF0Y2ggaXMgZm9yIHRoZQpY
RlNfSU5PREVfRk9STUFUX0lOTyBjYXNlLCBteSBwYXRjaCBpcyBmb3IgdGhlIFhGU19JTk9ERV9G
T1JNQVRfRVhUIGFuZApYRlNfSU5PREVfRk9STUFUX0JUUkVFIGNhc2VzLgoKLS0gCkpvbgpEb2dl
IFdyYW5nbGVyClgoNyk6IEEgcHJvZ3JhbSBmb3IgbWFuYWdpbmcgdGVybWluYWwgd2luZG93cy4g
U2VlIGFsc28gc2NyZWVuKDEpIGFuZCB0bXV4KDEpLgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
