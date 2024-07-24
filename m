Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D14BC3DA63
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jul 2024 16:49:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sWfB3-0002SW-Mx; Wed, 24 Jul 2024 12:49:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWfB1-0002Hx-Di
 for grub-devel@gnu.org; Wed, 24 Jul 2024 12:49:19 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWfAz-0000Yt-9L
 for grub-devel@gnu.org; Wed, 24 Jul 2024 12:49:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1721839755; x=1722444555; i=scdbackup@gmx.net;
 bh=4p2V5UQCqTMTqOK83dVjsxGjkzidWFIEAfsDvl7wQvg=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-Id:
 MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Cs8ffuZ8K2G6WraHi4WTcf8JJu4OMg9xmr2UeO/KruD1EOU155WlkYZ2hBqYnaRX
 sm1tsintSGq0BINBSD56KsvAXXLmQLGAwQXe/tzvx90DRYBmk6nwxzYzzOFLhsTLI
 iqCs2APr+0MAZ+t5e0FDitC/HqZMcySrcRh5sLU5eOew3nAttviV/HDzng627F/7h
 +5r7RRuuDU16bRkMLfEZF3tVPu9a8/wmVGemuPPDmXyARtaPWqivXxwaqGB9hk2Fg
 ZAblIcsWH703tdmpzjQfpATdl1AOQPL0eL1DBkpje9H4LIPcZd3rMjZkliE7yXuaS
 dA6tm52ZA9hMZNwpHw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([91.8.161.246]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MOiHf-1swIwH3oRb-00UEzb; Wed, 24
 Jul 2024 18:49:14 +0200
To: grub-devel@gnu.org
Subject: [PATCH] tests: Let grub_cmd_cryptomount by default operate in /tmp
 rather than in /
Date: Wed, 24 Jul 2024 18:48:45 +0200
Message-Id: <20240724164845.21470-1-scdbackup@gmx.net>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
X-Provags-ID: V03:K1:62KY3fChISsxm8yCV5hrHbpXZimt600GjXngRZ++AgLgmB//vr+
 4vlbkA1AF96DIOMr2Y9lYFXJNzPG0YWl80ObD+bf3AWMZQ/T/uJZYvwwxBoA/HxXp+5UOKg
 lMATSGAHndlDYyi3STq5/0yr2BZp2hkjzZjzXTew8aSRsiRy2BCpD1aPLbYcIwZ7sAXVW0g
 Epn7CUVIYu7TgneJQ6J5g==
UI-OutboundReport: notjunk:1;M01:P0:TTeQFOf6O8o=;Upx9AisO2d5WGCLDMEjPvseNbIy
 WZAkzl96U3UI9NJOQBnDKHzTXJOA6FIL7WGjAxvbWX6S+fFg4VMjx47VD+tSqDSPvOpUTPUvx
 XozC7RLx3e5oFXFdjAngWDWB1LPUOppCwmB1XAhAHRKAh4wT3KGNm9HG/RSnBzZESmCowVTio
 venSppp6CqQ6KVytWLwrNHk/00dxKypNJwvG0zUWLWOwB0FtV/JPIThY3f1mgnkRpn8xvVNNf
 He4xhwNJiOkB2A3Fuaw1sK82+BZmpTphatgxD/7VL3mh+cuC9S9XTD296te9UWH08N2qH0YsB
 DjW3YUTR3MBVkGCjeqHrCtWmk48jBROB4V+v6AfrI5g78Ve3vK8hWqGuzGp/A8ddaZmt7OX0f
 6MEbCJ27qLXcS8hhYjqVbN8qTJ+O2ec/SoR8C/irOPpI1UgVTupehFJ70tF8wLzTjEf/h+1ZC
 XAy6wTWF9wmhUHu2RLyepliWe2UQ5IC//ctbRAGEqNQQ7eEgJGwFOhJ/rC6XQTmQ3V8fRHDU3
 thvn5Oy8ouUJlr/Wbqr7Lp+NGf2St6TJ09//7DoHe6TbwDl2XYXjcIhvqNoDRqJWTMNm+R4oh
 0wF9YpnrxGDW4izJwAHRLOhSSMTfMz8a1E5mkWyh9Xh09YlLNyDQh/uysVCdMpFH2y3reMgIJ
 ZNLb5lXQZJE6EXr0o14xAAWVt75yBdx378Rumadpu5veAysRtnc60+SCmVZYIPxwUvMjPHQzx
 SgK6p1CP2OK9cQevZ/DAf0AjsjtRExN2XMTmxgq9wz2D3YnjQJf91gXN8j2b1rdIHdgfplArB
 Vvn/CFUSXe+gUydmNTvNImkg==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SWYgbm90IFRNUERJUiBpcyBzZXQgYnkgdGhlIHVzZXIgdGhlbiB0aGUgdGVzdCBncnViX2NtZF9j
cnlwdG9tb3VudApjcmVhdGVzIGFib3V0IDIwIGRpcmVjdG9yaWVzIG5hbWVkICpMVUtTKl90ZXN0
KiBpbiB0aGUgcm9vdCBkaXJlY3RvcnkKYW5kIGxlYXZlcyB0aGVtIHRoZXJlIHdoZW4gdGhlIHRl
c3QgZW5kcy4KCkluaXRpYWxpemUgaW4gdGhlIHRlc3Qgc2NyaXB0IHRoZSB2YXJpYWJsZSBUTVBE
SVIgdG8gL3RtcCBpZiBpdCBpcyBub3QKc2V0IG9yIGlmIGl0IHNldCB0byBlbXB0eSB0ZXh0LiBU
byBiZSBjb25zaXN0ZW50IHdpdGggdGhlIHVzYWdlIG9mCiR7VE1QRElSOi0vdG1wfSBpbiB0aGUg
c2NyaXB0LCB1c2UgJHtUTVBESVI6PS90bXB9IG5vdCAke1RNUERJUj0vdG1wfS4KCkZ1cnRoZXIg
ZGVsZXRlIGVhY2ggY3JlYXRlZCBkaXJlY3RvcnkgYXMgc29vbiBhcyB0aGUgY29tbWFuZCBvZiBp
dHMKdGVzdCBjYXNlIGlzIGZpbmlzaGVkLgoKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFNjaG1pdHQg
PHNjZGJhY2t1cEBnbXgubmV0PgotLS0KIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIHwg
MTEgKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gYi90ZXN0cy9ncnViX2NtZF9jcnlw
dG9tb3VudC5pbgppbmRleCBmNGQ4ZjM1NDcuLjY5NmU2MWU5NiAxMDA2NDQKLS0tIGEvdGVzdHMv
Z3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KKysrIGIvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQu
aW4KQEAgLTQ0LDEyICs0NCwyMyBAQCBfdGVzdGNhc2UoKSB7CiAgICAgbG9jYWwgb3V0cHV0CiAg
ICAgc2hpZnQgMgoKKyAgICAjIFVzZSB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgVE1QRElSLCBm
YWxsaW5nIGJhY2sgdG8gL3RtcC4gVGhpcyBhbGxvd3MKKyAgICAjIHVzZXJzIHRvIHNwZWNpZnkg
YSBkaWZmZXJlbnQgdGVtcG9yYXJ5IGRpcmVjdG9yeSwgZm9yIGV4YW1wbGUsIGlmIHRoZWlyCisg
ICAgIyAvdG1wIGlzIGZpbGxlZCB1cCBvciB0b28gc21hbGwuCisgICAgIyBTb21lIG90aGVyIEdS
VUIgdGVzdHMgdXNlIHRoaXMgZ2VzdHVyZSB3aXRoICI9IiByYXRoZXIgdGhhbiAiOj0iLgorICAg
ICMgQnV0IGluIHN5bmMgd2l0aCB0aGUgbWFueSBvY2N1cmVuY2VzIG9mICR7VE1QRElSOi0vdG1w
fSwgdGhpcyB0ZXN0IHVzZXMKKyAgICAjICI6PSIgdG8gZmlsbCBlbXB0eSBUTVBESVIgd2l0aCAi
L3RtcCIsIHJlZ2FyZGxlc3Mgd2hldGhlciBUTVBESVIgd2FzCisgICAgIyBzZXQgdG8gZW1wdHkg
b3Igd2FzIG5vdCBzZXQgYXQgYWxsLgorICAgIDogJHtUTVBESVI6PS90bXB9CisKICAgICAjIENy
ZWF0ZSBhIHN1YmRpciBpbiBUTVBESVIgZm9yIGVhY2ggdGVzdGNhc2UKICAgICBfVE1QRElSPSRU
TVBESVIKICAgICBUTVBESVI9JFRNUERJUi9gZWNobyAtbiAiJChkYXRlICslcykuJExPR1BSRUZJ
WCIgfCBzZWQgLWUgJ3MsWyAvXSxfLGcnIC1lICdzLDokLCxnJ2AKICAgICBta2RpciAtcCAiJFRN
UERJUiIKCiAgICAgb3V0cHV0PWAiJEAiIDI+JjFgIHx8IHJlcz0kPworCisgICAgcm1kaXIgIiRU
TVBESVIiCiAgICAgVE1QRElSPSRfVE1QRElSCgogICAgIGlmIFsgIiRyZXMiIC1lcSAiJEVYUEVD
VEVEUkVTIiBdOyB0aGVuCi0tCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
