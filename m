Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C25B7C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 11:13:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxmgX-0000ue-TR; Tue, 31 Oct 2023 07:13:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leah@libreboot.org>)
 id 1qxmg2-0008Jq-A0
 for grub-devel@gnu.org; Tue, 31 Oct 2023 07:12:54 -0400
Received: from libreland.libreboot.org ([81.187.172.134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leah@libreboot.org>)
 id 1qxmfi-0007Fa-Bl
 for grub-devel@gnu.org; Tue, 31 Oct 2023 07:12:54 -0400
Received: from unimatrix0 (unknown [10.0.0.2])
 by libreland.libreboot.org (Postfix) with ESMTPSA id 5730C2A2486
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 11:12:30 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=libreboot.org;
 s=201707; t=1698750750;
 bh=KDtWcshOFVtpCDolsVbZXDoB+IexI1XO1Rd4UwmS+bs=;
 h=Date:From:To:Subject:From;
 b=nTbqTxJ3o1CmJb0tm26uL6kENAbw4DpVyJOaOqup7103C+/gMAV/uKardGl55RyOl
 8WjUrgoIkrvi/C/pYSYxR7U4egPJvzpvjsStpt52Qyj6a7InDpELNl4a+nfkrmhQqA
 FHjDfqosMm4qIy6lYRB+rOPHpI3MNmQaFBxTzm6bH4g7nr++oe6J6ZgXozCHdpa2YY
 FeDHq0R5Agfj3VPvcaIRv7onJ10w0R/ITd78BPf58hzbZbkLqMOmEGEYevv4/xtk1w
 Rr6aG1mP7HeZC6QIvvEtoiRNs4dSXVG7gHavGE280+HpFSqEKrSSw2qGhmaYGEh2XE
 pYqbBO8Q6sM9w==
Date: Tue, 31 Oct 2023 11:12:29 +0000
To: grub-devel@gnu.org
Subject: PATCH: keylayouts: don't print "Unknown key" message
Message-Id: <20231031111229.967365d9180a636afba02b72@libreboot.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/mixed;
 boundary="Multipart=_Tue__31_Oct_2023_11_12_29_+0000_UN82CGk4jlP4wfw_"
Received-SPF: pass client-ip=81.187.172.134; envelope-from=leah@libreboot.org;
 helo=libreland.libreboot.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: Leah Rowe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leah Rowe <leah@libreboot.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.

--Multipart=_Tue__31_Oct_2023_11_12_29_+0000_UN82CGk4jlP4wfw_
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit


The attached patch (see attached) removes the message e.g. "Unknown key
0xff".

Faulty keyboards make GRUB unusable. Normally it happens
when a user plugs in a faulty USB keyboard, but if it's
the laptop keyboard, then GRUB becomes unusable and the
user cannot boot anything.

This has been observed when using GRUB as a coreboot payload.

So, your laptop keyboard is a ticking timebomb if you use
GRUB; with this patch, that's no longer the case.

-- 
Leah Rowe <leah@libreboot.org>

--Multipart=_Tue__31_Oct_2023_11_12_29_+0000_UN82CGk4jlP4wfw_
Content-Type: text/x-diff;
 name="0002-keylayouts-don-t-print-Unknown-key-message.patch"
Content-Disposition: attachment;
 filename="0002-keylayouts-don-t-print-Unknown-key-message.patch"
Content-Transfer-Encoding: 7bit

From 0a6abeb40ac4284fbff6ef5958989d561b6290a7 Mon Sep 17 00:00:00 2001
From: Leah Rowe <leah@libreboot.org>
Date: Tue, 31 Oct 2023 10:33:28 +0000
Subject: [PATCH 1/1] keylayouts: don't print "Unknown key" message

on keyboards with stuck keys, this results in GRUB just
spewing it repeatedly, preventing use of GRUB.

in such cases, it's still possible to use the keyboard,
and we should let the user at least boot.

it often appears when people plug in faulty usb keyboards,
but can appear for laptop keyboards too; one of my e6400
has stuck keys.

with this patch, grub should be a bit more reliable in
terms of user experience, when the keyboard is faulty.

Signed-off-by: Leah Rowe <leah@libreboot.org>
---
 grub-core/commands/keylayouts.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/grub-core/commands/keylayouts.c b/grub-core/commands/keylayouts.c
index aa3ba34f2..445fa0601 100644
--- a/grub-core/commands/keylayouts.c
+++ b/grub-core/commands/keylayouts.c
@@ -174,7 +174,6 @@ grub_term_map_key (grub_keyboard_key_t code, int status)
   key = map_key_core (code, status, &alt_gr_consumed);
 
   if (key == 0 || key == GRUB_TERM_SHIFT) {
-    grub_printf ("Unknown key 0x%x detected\n", code);
     return GRUB_TERM_NO_KEY;
   }
 
-- 
2.39.2


--Multipart=_Tue__31_Oct_2023_11_12_29_+0000_UN82CGk4jlP4wfw_
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--Multipart=_Tue__31_Oct_2023_11_12_29_+0000_UN82CGk4jlP4wfw_--

