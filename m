Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07E33C4332F
	for <grub-devel@archiver.kernel.org>; Tue,  7 Nov 2023 19:31:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0RnF-0007iE-HF; Tue, 07 Nov 2023 14:31:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sebastian@breakpoint.cc>)
 id 1r0RnD-0007ht-ED
 for grub-devel@gnu.org; Tue, 07 Nov 2023 14:31:19 -0500
Received: from chamillionaire.breakpoint.cc ([2a0a:51c0:0:237:300::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sebastian@breakpoint.cc>)
 id 1r0Rn8-0001VH-Ec
 for grub-devel@gnu.org; Tue, 07 Nov 2023 14:31:19 -0500
Received: from bigeasy by Chamillionaire.breakpoint.cc with local (Exim 4.92)
 (envelope-from <sebastian@breakpoint.cc>)
 id 1r0Rn4-0007C0-HY; Tue, 07 Nov 2023 20:31:10 +0100
Date: Tue, 7 Nov 2023 20:31:10 +0100
From: Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ailiop@suse.com,
 Andrey Albershteyn <aalbersh@redhat.com>, mlewando@redhat.com
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
Message-ID: <20231107193110.cmBWlSq4@breakpoint.cc>
References: <20231026095339.31802-1-ailiop@suse.com>
 <20231026155552.3907026-1-aalbersh@redhat.com>
 <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
 <20231106181717.yhkhdygwdimfr7yc@tomti.i.net-space.pl>
 <20231106215300.OC12cUMb@breakpoint.cc>
 <20231107184524.45osyao6ayau436a@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231107184524.45osyao6ayau436a@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a0a:51c0:0:237:300::1;
 envelope-from=sebastian@breakpoint.cc; helo=Chamillionaire.breakpoint.cc
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gMjAyMy0xMS0wNyAxOTo0NToyNCBbKzAxMDBdLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gPiBJ
IGhhZCB0aGUgcHJldmlvdXMgdHdvIHBsdXMgdGhpcyBvbmUuIERpZCB0aGUgcHJldmlvdXMgdHdv
IGdldCBtZXJnZWQgaW4KPiA+IHRoZSBtZWFpbnRpbWUgb3IgYXJlIHRoZXkgc3RpbGwgdW5kZXJl
IHJldmlldz8KPiAKPiBJIG1lcmdlZCB0aGVtIGluIHRoZSBtZWFudGltZS4KCkkgZG9uJ3Qga25v
dyBob3cgdGhpcyB3b3JrcyBidXQKCWh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NDM3
NgoKY291bGQgYmUgY2xvc2VkICh1bmxlc3MgYSByZWxlYXNlIGlzIHJlcXVpcmVkIG9yIHNvKS4K
Cj4gRGFuaWVsCgpTZWJhc3RpYW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
