Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B85B1C001E0
	for <grub-devel@archiver.kernel.org>; Mon, 23 Oct 2023 12:55:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1quuT4-0002GS-Kz; Mon, 23 Oct 2023 08:55:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1quuT2-0002G9-Lg
 for grub-devel@gnu.org; Mon, 23 Oct 2023 08:55:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1quuT0-0005mV-4z
 for grub-devel@gnu.org; Mon, 23 Oct 2023 08:55:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35596 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2206161AbjJWMzL (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 23 Oct 2023 14:55:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 23 Oct 2023 14:55:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
Cc: Jon DeVree <nuxi@vault24.org>, mlewando@redhat.com,
 grub-devel@gnu.org, lidong.chen@oracle.com
Subject: Re: [PATCH v4] fs/xfs: Fix XFS directory extent parsing
Message-ID: <20231023125506.mpjmxzxokpojeox2@tomti.i.net-space.pl>
References: <20231018030347.36174-1-nuxi@vault24.org>
 <20231018162325.4cfbohhcblkq3qzn@tomti.i.net-space.pl>
 <20231022161152.9TIrb4wr@breakpoint.cc>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231022161152.9TIrb4wr@breakpoint.cc>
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

T24gU3VuLCBPY3QgMjIsIDIwMjMgYXQgMDY6MTE6NTJQTSArMDIwMCwgU2ViYXN0aWFuIEFuZHJ6
ZWogU2lld2lvciB3cm90ZToKPiBPbiAyMDIzLTEwLTE4IDE4OjIzOjI1IFsrMDIwMF0sIERhbmll
bCBLaXBlciB3cm90ZToKPiA+IE1hcnRhLCBTZWJhc3RpYW4sIGNvdWxkIHlvdSB0ZXN0IHRoaXMg
cGF0Y2ggYW5kIHBhdGNoIFsxXSB0b2dldGhlcj8KPgo+IEkgY29uZmlybSB0aGF0IEkgYXBwbGll
ZAo+IC0gZnMveGZzOiBGaXggWEZTIGRpcmVjdG9yeSBleHRlbnQgcGFyc2luZwo+ICAgICBmcm9t
IDIwMjMxMDE4MDMwMzQ3LjM2MTc0LTEtbnV4aUB2YXVsdDI0Lm9yZwo+IC0gZnMveGZzOiBJbmNv
cnJlY3Qgc2hvcnQgZm9ybSBkaXJlY3RvcnkgZGF0YSBib3VuZGFyeSBjaGVjawo+ICAgICBmcm9t
IDIwMjMwOTI4MjIzMzQ0LjQwMjc5NTctMS1saWRvbmcuY2hlbkBvcmFjbGUuY29tCj4KPiBhbmQg
bXkgYm94IHN0aWxsIGJvb3RzLgo+Cj4gVGVzdGVkLWJ5OiBTZWJhc3RpYW4gQW5kcnplaiBTaWV3
aW9yIDxzZWJhc3RpYW5AYnJlYWtwb2ludC5jYz4KCkNvb2whIFRoYW5rcyBhIGxvdCEKCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
