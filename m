Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2EE1DC4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 21:53:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r07Wx-0002U8-6t; Mon, 06 Nov 2023 16:53:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sebastian@breakpoint.cc>)
 id 1r07Wv-0002Tf-4K
 for grub-devel@gnu.org; Mon, 06 Nov 2023 16:53:09 -0500
Received: from chamillionaire.breakpoint.cc ([2a0a:51c0:0:237:300::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sebastian@breakpoint.cc>)
 id 1r07Ws-0004Aj-Ki
 for grub-devel@gnu.org; Mon, 06 Nov 2023 16:53:08 -0500
Received: from bigeasy by Chamillionaire.breakpoint.cc with local (Exim 4.92)
 (envelope-from <sebastian@breakpoint.cc>)
 id 1r07Wm-00058q-AV; Mon, 06 Nov 2023 22:53:00 +0100
Date: Mon, 6 Nov 2023 22:53:00 +0100
From: Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ailiop@suse.com,
 Andrey Albershteyn <aalbersh@redhat.com>, mlewando@redhat.com
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
Message-ID: <20231106215300.OC12cUMb@breakpoint.cc>
References: <20231026095339.31802-1-ailiop@suse.com>
 <20231026155552.3907026-1-aalbersh@redhat.com>
 <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
 <20231106181717.yhkhdygwdimfr7yc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231106181717.yhkhdygwdimfr7yc@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a0a:51c0:0:237:300::1;
 envelope-from=sebastian@breakpoint.cc; helo=Chamillionaire.breakpoint.cc
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gMjAyMy0xMS0wNiAxOToxNzoxNyBbKzAxMDBdLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gU2Vi
YXN0aWFuLCBkaWQgeW91IGhhdmUgYSBjaGFuY2UgdG8gdGVzdCB0aGlzIHBhdGNoPwoKSnVzdCBk
aWQgc28uCgpUZXN0ZWQtYnk6IFNlYmFzdGlhbiBBbmRyemVqIFNpZXdpb3IgPHNlYmFzdGlhbkBi
cmVha3BvaW50LmNjPgoKSSBoYWQgdGhlIHByZXZpb3VzIHR3byBwbHVzIHRoaXMgb25lLiBEaWQg
dGhlIHByZXZpb3VzIHR3byBnZXQgbWVyZ2VkIGluCnRoZSBtZWFpbnRpbWUgb3IgYXJlIHRoZXkg
c3RpbGwgdW5kZXJlIHJldmlldz8KCj4gRGFuaWVsCgpTZWJhc3RpYW4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
