Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7524DCCD192
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 14:20:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8fsU-0006UF-AH; Tue, 14 Oct 2025 10:19:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8fsS-0006Rr-Aj
 for grub-devel@gnu.org; Tue, 14 Oct 2025 10:19:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8fsJ-0006Gs-Jf
 for grub-devel@gnu.org; Tue, 14 Oct 2025 10:19:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42978 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78663AblJNOTc (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Oct 2025 16:19:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Oct 2025 16:19:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrea Postiglione <andrea.postiglione@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: grub argon2 gpl rewrite
Message-ID: <20251014141931.67vjwyxcrtqryz2u@tomti.i.net-space.pl>
References: <CAC276c=G6TS7kOB=3O4Pz8q8M4rFHaw21YKQ+o3_PWsLzzoGWQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAC276c=G6TS7kOB=3O4Pz8q8M4rFHaw21YKQ+o3_PWsLzzoGWQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

SGkgQW5kcmVhLAoKT24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDY6MTg6MzhQTSArMDIwMCwgQW5k
cmVhIFBvc3RpZ2xpb25lIHdyb3RlOgo+IEhpLAo+IHBsZWFzZSBjYW4geW91IHRyeSB0aGVzZSBw
YXRjaCBpZiBpdCBjYW4gaGVscCB5b3UKCkZZSSwgSSBhbSBsb29raW5nIGF0IHRoaXMgcGF0Y2gg
c2V0OgogIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjAyNTA5MDIwNzE4MDUu
MjU4NC0xLWdsaW5Ac3VzZS5jb20vCgpQbGVhc2UgdGVzdCBpdCBpZiB5b3UgY2FuLgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
