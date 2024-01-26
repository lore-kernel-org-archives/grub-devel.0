Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 44291C47422
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 20:15:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTSb2-0005nL-SJ; Fri, 26 Jan 2024 15:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rTSb0-0005n1-Ki
 for grub-devel@gnu.org; Fri, 26 Jan 2024 15:14:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rTSaw-0002vU-Se
 for grub-devel@gnu.org; Fri, 26 Jan 2024 15:14:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55062 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1809189AbkAZUOb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Jan 2024 21:14:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Jan 2024 21:14:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] cli_lock: Added build option to block command line
 interface
Message-ID: <20240126201429.7fw7ju65ebm32kjj@tomti.i.net-space.pl>
References: <20240124062637.2271127-1-alec.r.brown@oracle.com>
 <CAEaD8JMeuWMKe4UYtXsoP6sGB7dR5QkUKzGWqtD62jfxY43n1w@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMeuWMKe4UYtXsoP6sGB7dR5QkUKzGWqtD62jfxY43n1w@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKYW4gMjYsIDIwMjQgYXQgMDI6MTI6MzFBTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gUGxlYXNlIGRldGFpbCB5b3VyIHVzZSBjYXNlLiBHUlVC
IGFscmVhZHkgaGFkIHVzZXIgZnJhbWV3b3JrIGluIHRoZSBzYW1lCj4gcHJvYmxlbSBzcGFjZS4K
CkkgYW0gbm90IHN1cmUgd2hhdCBleGFjdGx5IHlvdSBtZWFuIGJ5ICJ1c2VyIGZyYW1ld29yayIu
IENvdWxkIHlvdQplbGFib3JhdGUgb3IgcG9pbnQgdXMgY29kZSBleGFtcGxlcz8KCkFueXdheSwg
d2UgbmVlZCBhIG1lY2hhbmlzbSB0byBkaXNhbGxvdyBhY2Nlc3MgdG8gQ0xJLCBhcmd1bWVudHMg
ZWRpdGluZwpmb3Iga2VybmVscywgZXRjLiBJLmUuIHVzZXIgY2Fubm90IGNoYW5nZSB3aWRlbHkg
dW5kZXJzdG9vZCBib290IGNvbmZpZwpldmVuIGJlaW5nIGF0IHRoZSBjb25zb2xlLgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
