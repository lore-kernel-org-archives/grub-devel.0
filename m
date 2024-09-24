Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5E79CF9C71
	for <grub-devel@archiver.kernel.org>; Tue, 24 Sep 2024 07:22:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sszrd-00085a-B8; Tue, 24 Sep 2024 03:21:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sszrU-00084a-6j
 for grub-devel@gnu.org; Tue, 24 Sep 2024 03:21:31 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sszrQ-0003EH-Bp
 for grub-devel@gnu.org; Tue, 24 Sep 2024 03:21:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1727162476; x=1727767276; i=scdbackup@gmx.net;
 bh=oWeF78QzwbwSawOojP+hV1BdhiihLjGNCVtBli9nO9Q=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=f2LNySu956z+Z7Cd/lR+FFotKLUXL8Y4Y8wiSPEKDPlXVCr7abN588pJsot2bnwg
 XnPDNz07VQfPPxGHNLuC5kihdHJ1OP4SCke22KNgzz5DtsY+NXg8xWU9TG9qTa6TN
 SYAO9UIFlYLt5QwNo70mC/xlPKTn/OhfhWHb/aI4iG3U1Jk53C49YIBg0C8dg1TLU
 CrKua/NKwB7zQs5zdjLz1Hj5aiEssMHnVOxrcSd6c1LKWEKkd8N3z92GaFTM1e/Ec
 /syYx02yrgYxH//fnmHyW5OqnqGARnkMXKR1oBPj30pv85HvrqVtQXnPtTMVyL+1z
 DbmkUAHWoIisDtKDFQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.193]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MUGeB-1sSDtf0XK7-00LfWy; Tue, 24 Sep 2024 09:21:16 +0200
Date: Tue, 24 Sep 2024 09:21:12 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 1/4] tests/util/grub-shell-luks-tester: Add missing line
 to create RET variable in cleanup
References: <1515930754093681440@scdbackup.webframe.org>
In-Reply-To: <1515930754093681440@scdbackup.webframe.org>
Message-Id: <24395307708756734341@scdbackup.webframe.org>
X-Provags-ID: V03:K1:NH1CGCWxdEEkKNZyRrG5NSMmyw8vq3LAGnBGXV3qOO9BrgIcLFY
 0/tq8/xkTSVgQptEsS5IHBkK3xau3Qni9I76JV5p+ttmuCCYYLf95yr9NCVx4t1A3wXiriE
 Y1SDaaDhcwcna58OI608HopBPlI5HDAIgsHPZ20nwlZutgzKKpDBNg2J2Z0j+A9O6vcwmTo
 xuMOYprY8gN8nLi1qgD9Q==
UI-OutboundReport: notjunk:1;M01:P0:CqrwJMNi60E=;oP6ojmKknO7pvDbPDBfQGnI66Bd
 Iw5ghGJi8MyOwNPSlXUWjqaG2f5/BvvJFokjp2xYK/WH0hMKlgiqPCa5Dqr14hVY4QuhFH3dp
 R9qr4T0NGrjnMEcdNYg7SPAFt7JwvoAOFjOiqoZM6LsJ2IZ3H6gMrXLoVWeTUFg5VXiZqe2+X
 3qE7wfivpKd1Wun/FNw8Ipu+8nH/RmmbZqFQafx8UpiOjIp660g6MwHsU5nEFoPzXUDB6hiRA
 cd+Pn3opLhv8sL/FQl7kiFxNHdzv2nxvxGDC9I1ad9oOdIGST99Gn78Dmr1hNQBIefzZLX/6Q
 N59k3PwannyQlYL2e82SAsuEIr+AeVRCY9qBEKGKpv2bAHdLW1oKk+0prookrmHjA4mlXaah1
 wUO9BRO+cSbVwoXZYjvWXBWMYiHc4O1AICo91+zc8ycPIHLlUoxCACkLecIbapAQWI4jLLnka
 thz6rO7W5UWLiFFylXV55xmm3R5NWqPPifwyMutuaeI+zV4Ll0f56fqRudFZBLt13ZxfQuYQ9
 5fPMjDZGL2mn7+4UeY9gtXoB0q6KiA87yLzPyTu1VMvHPewisFo+HgjwEWrJggx77M2tNlFKx
 QCgPSM1rP6PCF3pw5U/jeE2pTHbf84hRgBUgngQM9NIJVwLOIi2vLVe0eFt9WaflaLnfR97fE
 i0FwCyAoQuPBGXCk2rRyqIkw2XIOqM2zX5SiPrKRpdfxH/mNKbY3AK8HBFeGIn+Jl+uegUc/E
 5XSYxJ93f/kasrOfSLj4lOhFOX9Rb6ZJC25VbeiVCSiY2RObG74bUAHVzp9VaWJbLyjPq3mwJ
 LyGb9xOQ9XPkkySMBP/LcWEcZu8h4LHXXjb19rWcd3S8eWM3x7HobJJT8kgKMm5JKlE6FjzKH
 kPt+/yaizyuxvtA==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.928,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com,
 daniel.kiper@oracle.com, phcoder@gmail.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpwbGVhc2UgaWdub3JlIG15IHByb3Bvc2FsIGFib3V0ICJzZXQgLWUiLgoKTXkgYXNzZXNz
bWVudCBvZiAic2V0IC1lIiBpbgogIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5p
bgppcyBvYnZpb3VzbHkgd3JvbmcsIHByb2JhYmx5IGJlY2F1c2UgInNldCAtZSIgaXMgbm90IGlu
aGVyaXRlZCBieQpzdWItc2hlbGxzLgoKVGhlIGxpbmUKICAjISBAQlVJTERfU0hFQkFOR0AgLWUK
ZW5hYmxlcyBzY3JpcHQgYWJvcnQgb24gY29tbWFuZCBlcnJvciwgYnV0IGNhdXNlcyByZXBseQog
IGVycmV4aXQgICAgICAgICBvbgpvbmx5IHdpdGgKICBlY2hvIHNldCAtbyB8IGdyZXAgZXJyZXhp
dApidXQgbm90IHdpdGgKICBlY2hvICJncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluOiAkKHNldCAt
byB8IGdyZXAgZXJyZXhpdCkiID4+L3RtcC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmVycmV4aXQu
bG9nCgpTb3JyeSBmb3IgdGhlIG5vaXNlLgoKCkhhdmUgYSBuaWNlIGRheSA6KQoKVGhvbWFzCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
