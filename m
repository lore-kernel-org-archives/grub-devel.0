Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03663F506C0
	for <grub-devel@archiver.kernel.org>; Mon, 16 Mar 2026 12:34:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w2795-0007qm-VG; Mon, 16 Mar 2026 08:34:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@azban.net>) id 1w21Vw-0000c8-4A
 for grub-devel@gnu.org; Mon, 16 Mar 2026 02:33:20 -0400
Received: from mail-06.mail-europe.com ([85.9.210.45])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@azban.net>) id 1w21Vs-0003Ql-F9
 for grub-devel@gnu.org; Mon, 16 Mar 2026 02:33:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=azban.net;
 s=protonmail; t=1773642783; x=1773901983;
 bh=x9StfAG/SH/P+/8V7bIHnpE2p5DvcX0F4u2LVPXcL50=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=QzNerO2DzPkG/J51F2BeAhDuuyZR+xJSkmZS0E8YNKZX4bHG7evRC6zR/lFaAfAeN
 ixJxKVQc6tZW7wlXEV4AU8hIR+tVc/zfUSBdxPvGDZgVTL7QdmkuCEsxLOk4VS9MHX
 3GB0lIAeCKAq0ngae/bxZz20hGouQ/DmsjO0cwbUZEnho8d2ziIYxa3/1KHpy0jEun
 b+IYB+LYDrt9GLWQWXiGNiQkEPuubt+I7HhLJ/OPCWhHhMAoCVSMnVc3Vy0v/dmmLH
 aNRxQDgJTUUzMpwtZXrnZddBBc6kAXqXhK4ocsT4wLGGSZxvp1NZk+E6HvnMCo8212
 B+9EKjKU1KOyQ==
Date: Mon, 16 Mar 2026 06:32:58 +0000
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: azban <me@azban.net>
Subject: [PATCH] Fix bootstrap check for po directory
Message-ID: <jda_8V2BshJiBaxRlfYbPA5IzB3fCZfwF2UOIaxCBXP6PEzudVEzzOsjeGm9C5rivhiKcndEQJlWm0pBFOpDHI3wmin-K5XQz77381ClNlw=@azban.net>
Feedback-ID: 9660861:user:proton
X-Pm-Message-ID: afdce0b055c0aed8cee74ee13f9eb6b38f783aac
MIME-Version: 1.0
Received-SPF: pass client-ip=85.9.210.45; envelope-from=me@azban.net;
 helo=mail-06.mail-europe.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 16 Mar 2026 08:34:01 -0400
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

VGhlIHN5bnRheCBmb3IgdGhlIGNoZWNrIGhlcmUgd2FzIGluY29ycmVjdC4gSWYgdGhlIGRpcmVj
dG9yeSBkaWRuJ3QgZXhpc3QsIGl0IHdvdWxkIGNyZWF0ZSBpdCwgYnV0IGlmIGl0IGRpZCBleGlz
dCwgaXQgd291bGQgbm90IHJldHVybiBhbmQgaXQgd291bGQgcmVkb3dubG9hZC4KCmRpZmYgLS1n
aXQgYS9ib290c3RyYXAgYi9ib290c3RyYXAKaW5kZXggZGM5ZmI0MzgzLi4xZDljNmE3MGYgMTAw
NzU1Ci0tLSBhL2Jvb3RzdHJhcAorKysgYi9ib290c3RyYXAKQEAgLTkzMSw3ICs5MzEsNyBAQCB1
cGRhdGVfcG9fZmlsZXMoKSB7CiAgICMgVXN1YWxseSBjb250YWlucyAqLnMxIGNoZWNrc3VtIGZp
bGVzLgogICByZWZfcG9fZGlyPSIkcG9fZGlyLy5yZWZlcmVuY2UiCgotICB0ZXN0IC1kICRyZWZf
cG9fZGlyIHx8IG1rZGlyICRyZWZfcG9fZGlyIHx8IHJldHVybgorICB0ZXN0IC1kICRyZWZfcG9f
ZGlyICYmIHJldHVybiB8fCBta2RpciAkcmVmX3BvX2RpcgogICBkb3dubG9hZF9wb19maWxlcyAk
cmVmX3BvX2RpciAkZG9tYWluIFwKICAgICAmJiBscyAiJHJlZl9wb19kaXIiLyoucG8gMj4vZGV2
L251bGwgfAogICAgICAgc2VkICdzfC4qL3x8OyBzfFwucG8kfHwnID4gIiRwb19kaXIvTElOR1VB
UyIgfHwgcmV0dXJuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
