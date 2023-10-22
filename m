Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E9C8C001DF
	for <grub-devel@archiver.kernel.org>; Sun, 22 Oct 2023 16:37:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qubRZ-0003IL-V7; Sun, 22 Oct 2023 12:36:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sebastian@breakpoint.cc>)
 id 1qub3f-0001TT-Uo
 for grub-devel@gnu.org; Sun, 22 Oct 2023 12:12:07 -0400
Received: from chamillionaire.breakpoint.cc ([2a0a:51c0:0:237:300::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sebastian@breakpoint.cc>)
 id 1qub3e-0004Sh-0g
 for grub-devel@gnu.org; Sun, 22 Oct 2023 12:12:07 -0400
Received: from bigeasy by Chamillionaire.breakpoint.cc with local (Exim 4.92)
 (envelope-from <sebastian@breakpoint.cc>)
 id 1qub3Q-0002bp-5B; Sun, 22 Oct 2023 18:11:52 +0200
Date: Sun, 22 Oct 2023 18:11:52 +0200
From: Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Jon DeVree <nuxi@vault24.org>, mlewando@redhat.com, grub-devel@gnu.org,
 lidong.chen@oracle.com
Subject: Re: [PATCH v4] fs/xfs: Fix XFS directory extent parsing
Message-ID: <20231022161152.9TIrb4wr@breakpoint.cc>
References: <20231018030347.36174-1-nuxi@vault24.org>
 <20231018162325.4cfbohhcblkq3qzn@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231018162325.4cfbohhcblkq3qzn@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a0a:51c0:0:237:300::1;
 envelope-from=sebastian@breakpoint.cc; helo=Chamillionaire.breakpoint.cc
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 22 Oct 2023 12:36:43 -0400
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

T24gMjAyMy0xMC0xOCAxODoyMzoyNSBbKzAyMDBdLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gTWFy
dGEsIFNlYmFzdGlhbiwgY291bGQgeW91IHRlc3QgdGhpcyBwYXRjaCBhbmQgcGF0Y2ggWzFdIHRv
Z2V0aGVyPwoKSSBjb25maXJtIHRoYXQgSSBhcHBsaWVkCi0gZnMveGZzOiBGaXggWEZTIGRpcmVj
dG9yeSBleHRlbnQgcGFyc2luZwogICAgZnJvbSAyMDIzMTAxODAzMDM0Ny4zNjE3NC0xLW51eGlA
dmF1bHQyNC5vcmcKLSBmcy94ZnM6IEluY29ycmVjdCBzaG9ydCBmb3JtIGRpcmVjdG9yeSBkYXRh
IGJvdW5kYXJ5IGNoZWNrCiAgICBmcm9tIDIwMjMwOTI4MjIzMzQ0LjQwMjc5NTctMS1saWRvbmcu
Y2hlbkBvcmFjbGUuY29tCgphbmQgbXkgYm94IHN0aWxsIGJvb3RzLgoKVGVzdGVkLWJ5OiBTZWJh
c3RpYW4gQW5kcnplaiBTaWV3aW9yIDxzZWJhc3RpYW5AYnJlYWtwb2ludC5jYz4KCj4gRGFuaWVs
CgpTZWJhc3RpYW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
