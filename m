Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01A92C98302
	for <grub-devel@archiver.kernel.org>; Tue, 22 Sep 2026 20:35:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x97CQ-0004Ys-UZ; Tue, 22 Sep 2026 16:34:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paul.vangenderen@freedom.nl>)
 id 1x96As-0006UB-Gd
 for grub-devel@gnu.org; Tue, 22 Sep 2026 15:29:08 -0400
Received: from outbound.soverin.net ([2a10:de80:1:4092:b9e9:2292:0:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <paul.vangenderen@freedom.nl>)
 id 1x96Aq-00030D-Dp
 for grub-devel@gnu.org; Tue, 22 Sep 2026 15:29:06 -0400
Received: from smtp.soverin.net (unknown [10.10.4.100])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by outbound.soverin.net (Postfix) with ESMTPS id 4hq9Bg6LZ7z1yVH;
 Tue, 22 Sep 2026 19:28:59 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.10.4.100]) by
 soverin.net (Postfix) with ESMTPSA id 4hq9Bg5f7XzKX; 
 Tue, 22 Sep 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freedom.nl; s=soverin1;
 t=1790105339;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Qh1f9LFWrQKh6q313vIe5ddZb5VsrsKP9PbYcfx3Dmo=;
 b=fgU+jvrwz2EyoELX5748gI+IiQtqw9W9IL3lo6PNL0ZzrY6NvOAaV4G2MKkBNvWC75OA5H
 TdYgSFOS1ihLTbMwoEoustGhO15UmBZ8Jj1SlHt6dZsYJBYwldjQXxVCW7RqIzIf4jmcGV
 wcRmYSoTIGtmCscts4nBQoNsvRxSMh/C5o3VRLxzgd98rWooL1Ce9mjVxctsXoRlg7z2XP
 bY7saXr8A5D6QXUUN0zooW0l2MUNYlpn+i85csiC2bU0mpyJgaHbz9csfXbJApFEoh97gc
 SzIkWo5Yco/OmOajUqR/Cab1BmKumttvzS8oRrL9y/1kaSHPgZaJIakLaE/kpQ==
X-CM-Envelope: MS4xfIOY3AVhV5HQzmkJZ6ECNoqyH41AwvAmYcrZIaOeMlP7RaK/woRS58Zt1WQN6A4JX/aU0OcjwLJnphiunJihWtxDaV9/rX4eqJOZVesMWiaXcxR+0qst
 sVQV3dRQLnQBwEYPbhink4Dp8Mty2ZIJYOMlqOWznJeRFUZ5u88wC1mxRxUqa8+C0OVS2pBdqZMnOZDqeEbqliNwj93YskTgFxYVTEJDbtYPN5I8SlAEjqBH
X-Soverin-Id: 01a0ca97-c478-72e4-bf15-771a687d0ab9
MIME-Version: 1.0
Date: Tue, 22 Sep 2026 19:28:59 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Delete GRUB 6.18. And give back GRUB 0.97!
In-Reply-To: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
References: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
Message-ID: <a723d3627efc72dc078269f805326324@freedom.nl>
X-Spampanel-Class: ham
Received-SPF: pass client-ip=2a10:de80:1:4092:b9e9:2292:0:1;
 envelope-from=paul.vangenderen@freedom.nl; helo=outbound.soverin.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Sep 2026 16:34:41 -0400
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
From: Paul van Genderen - Tjie A Loi via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Paul van Genderen - Tjie A Loi <paul.vangenderen@freedom.nl>,
 Kavish Jain <kavishoffical20@gmail.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGVsbG8gS2F2aXNoLAoKWW91IGNvdWxkIGFsc286CgppbnNtb2Qgc3lzbGludXhjZmcKc3lzbGlu
dXhfc291cmNlIC0tc3lzbGludXggKCRyb290KS9zeXNsaW51eC5jZmcKCkkgc3VwcG9zZSB5b3Ug
YWxyZWFkeSBrbm93IHdoYXQgc3lzbGludXguY2ZnIHNob3VsZCBsb29rIGxpa2UgOikKCklmIHlv
dSB1c2UgZ3J1Yi1ta2NvbmZpZywgeW91IGNvdWxkIHJlcGxhY2UgL2V0Yy9ncnViLmQvMTBfbGlu
dXgKd2l0aCAjIS9iaW4vY2F0IG9uIHRoZSBmaXJzdCBsaW5lIGZvbGxvd2VkIGJ5IHRoZSBhYm92
ZSBjb25maWcuCihJIGhhdmVuJ3QgdGVzdGVkIHRoYXQgYmVjYXVzZSBJIHdyaXRlIG15IG93biBj
b25maWcuKQoKLS0gCkNoZWVycywgL1AuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
