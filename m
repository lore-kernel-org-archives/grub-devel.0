Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2257ECDE03A
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 20:44:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stvLc-00010E-80; Thu, 26 Sep 2024 16:44:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1stvLa-0000zr-DC
 for grub-devel@gnu.org; Thu, 26 Sep 2024 16:44:22 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1stvLY-0005Hm-DI
 for grub-devel@gnu.org; Thu, 26 Sep 2024 16:44:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1727383457; x=1727988257; i=scdbackup@gmx.net;
 bh=RSWoVIMnmEkUv0whyoIfa1gtQ1qWr+UrImSeh3KNxIk=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=omVrD8T7myhmxdomKRLO19/ohHNtjwWjTM0q1+S35HQNWB5ub/GkNoiKVIIzNPlS
 pExXDyZz6k51Z7c0WJ31gDWckb/lC9K6rBeMWf7aXckFxOEKOHbguNKGUcwShqKui
 njtiuZfYZ2+23PGFPq4cb1eZk2j6PeSe4I2mGswTMidXlA11xu5urVinrr0r+vxhY
 bTtS4BumZenqJF6Sk+F2i4s2hxdRQDr3rXLPbzN43lLdnlOngQcKiJ3dkpfbGQHM6
 iJcDvoOX6bkg2xcPf52g/B10BmaUMMLxikDloKJ7gdGiL8np+PzLA4WVprxzfMwp1
 tg7Nwv5N4nRYx8vJqA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.239.3]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MLi8g-1scFyC3UzQ-00LlkB; Thu, 26 Sep 2024 22:44:16 +0200
Date: Thu, 26 Sep 2024 22:44:20 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
References: <20240926141926.53dd7ae0@crass-HP-ZBook-15-G2>
In-Reply-To: <20240926141926.53dd7ae0@crass-HP-ZBook-15-G2>
Message-Id: <311030729333650288@scdbackup.webframe.org>
X-Provags-ID: V03:K1:8zpb3hhwMwOT2kDYR4UKrKMjdCe+/eyUgj8GN+pZox4IOdVjU4/
 XN8rOsuZ/piK7FedlOGIghx7ZpPr+WxArVODC3AoU9oq7MI4vxOOBm6Oc8j8kmQqAEpt9ec
 XBLxQSag7F7ydcN46uON1P3epKMLrWrdsmE13hodFLEs2KtC6qIqnoXADn6ho6F0zVzm+wc
 OtnAmYpe+i2hpRr5riKMQ==
UI-OutboundReport: notjunk:1;M01:P0:DEtrcsdmOJg=;UTdBNWxiguDsMRh/z9mqmyWdVXp
 xxOBTYrztF2p+HovNOkGWbms8rQjOVgTsBwtrbLUKbwHozEkWGhD0YnCulqhwywMgwyWBL4Rj
 WBv3+OT6pKHR2h6gqZiFuq94STgs86tQqiP9saaoB9gQMxIFUIsbuI2hHM81yJd7x9LtQw1fr
 CZuaa3rxGa1jkmU1dxuuGq7uMtfdmHoyogLX5vwe+i51r3au43uC+IBtRGiWRvYlHWgXAVP6F
 Gh7QhAICby5cI02woys2l+VJ2z2VHbyq7C6m3b+vmMQ3iQjCsLPQXR6oRsg2khtP/2CCjIVer
 WoeB0TaR1c8DdAYt7g9Mh7tCvnz5JFUI/a9bBxV/ogyj6B3iK+qUjgEpnxs7a7W0tsiIiUK5u
 y2tYu7b8FGS6OTYUWyUNgsNFH/ZIaJOiJlxgEgJD7eFDCcgSdOLOLplI0r6rkwXkF1JBcJcAi
 VdYhetj+c1/2UfuIilfSnoK66+SjTlc1YiJ+L24V6HG0mnPD594pKsMCbj+6WIw2l32fgD51c
 MObyK9Ji11Ws+qfIXeZcVdMm1hiUS2WiIvKT2bLXKPkjytGjbl7vyH0/S87UEpEVpbhwBvQYZ
 Q/6kvA+QRg4qCYwrhXRVfBxUtPaWeZwKf/KkssKbymZX4LxLXOIv6Cs3txsAW+QAv2F3t6S2k
 bN8LWbiwwlGiiKhbr4GlhL2uIjTwtEpGX0MnEjF0RI1uaz9E+hK25IQB17PllNxxtKhK/j7Hs
 86Y/Xm5rLrTm2fob8KE7ZEXJjGm2mX1510xpeigLz0Eg7iMgtHexdFoJolMaW/P/hPp9JIvgZ
 NENbqUY+072HJpkYxTBiLTsDrV8lZueMwZjX+XgEhcE80eY0ok7wZwvQufx4nEahOl+vX2Ayx
 knVyppxkZ7to56A==
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIHdyb3RlOgo+ID4gSSBtZWFud2hpbGUgZm9yZ290IHdoeSBpIHByb3Bvc2VkCj4gPiA+
ICsgICAgdW5zZXQgVE1QRElSCj4gPiBidXQgdGhlcmUgd2FzIHNvbWUgdGhlb3JldGljYWwgcmVh
c29uIGZvciB0aGlzIC4uLgoKR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gTXkgZ3Vlc3Mgd2FzIHRo
YXQgeW91IHdhbnRlZCB0byB1bmV4cG9ydCBUTVBESVIuCgpZZXMuIFRoZSByZWFzb24gd2FzIHRo
YXQgaSB3YW50ZWQgdG8gbGltaXQgdGhlIGVmZmVjdCBvZiBleHBvcnRpbmcgdG8KdGhlIHJ1biBv
ZiBncnViLXNoZWxsLWx1a3MtdGVzdGVyLCBqdXN0IGluIGNhc2UgdGhhdCBhbnkgZnVydGhlciBj
b2RlCmRvZXMgbm90IGV4cGVjdCBleHBvcnRlZCBUTVBESVIuCgoKPiA+ICAgTFVLUzIgdGVzdCB3
aXRoIGFyZ29uMiBwYmtkZjogWEZBSUwKCj4gWEZBSUwgbWVhbnMgImV4cGVjdGVkIGZhaWwiLCBz
byBpdHMgb2theS4KCkJ1dCB3aHkgZG9lc24ndCBpdCBjbGVhbiB1cCB0aGVuID8KVGhpcyBwYXJ0
aWN1bGFyIHN1Yi10ZXN0IGxlYXZlcyBub3Qgb25seSB0aGUgZW1wdHkgLi9tbnQgZmlyZWN0b3J5
IGJ1dAphbHNvIGEgMjAgTUIgZGV2aWNlIGltYWdlICg/KSBhbmQgc29tZSBzbWFsbCBkYXRhIGZp
bGVzLgoKQWxsIG90aGVyIHN1Yi10ZXN0cyBvZiB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudCBs
ZWF2ZSBhIG5lYXRseSBlbXB0eQpkaXJlY3Rvcnkgd2hpY2ggZ3J1Yl9jbWRfY3J5cHRvbW91bnQg
Y2FuIHJtZGlyIGFmdGVyIHRoZSBzdWItdGVzdCBpcyBkb25lLgoKCkhhdmUgYSBuaWNlIGRheSA6
KQoKVGhvbWFzCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
