Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11987CFB43F
	for <grub-devel@archiver.kernel.org>; Sun,  6 Oct 2024 06:48:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxL47-0002Cl-Lf; Sun, 06 Oct 2024 02:48:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sxL46-0002CZ-Bv
 for grub-devel@gnu.org; Sun, 06 Oct 2024 02:48:26 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sxL43-0004oW-TW
 for grub-devel@gnu.org; Sun, 06 Oct 2024 02:48:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1728197300; x=1728802100; i=scdbackup@gmx.net;
 bh=bNJtg9FAMvTuj/PZrUaMbZkzLkL8GTfNnGqWi1lb6sY=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=fZxoVLl3N2RV39rOzm/6lEeYtYzWllM0l14FISdfUKNBQkn5R3ThLDIrltGCuA1J
 ZkxKNkohk2V3dYJWhV8CrxicFlAk/31vtRsdEIn25GatZhxLaN0+r0LRv7R6wYNl8
 /FCcdPVT7w4ZGLZD2qJFoV/owcVVm/755GlVn7BDqaMwXsE+QyIqy6qJqdwZZ8wkM
 0O5OiPBppdvrPRmz+xjGmT/NmBWNlIuBl7d4mo8ugaS3hW/XYiXVncYtLCfx2yUve
 vOTrGlezME1UBIuOu4vi6qUSVM4IffB7xAQ0x5V/WEp5hgEhzWQEonmXu0T7XujIb
 kXkDFy2BBMnqiy4F3A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.239.3]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MNKlu-1tL2sg2syA-00LBtd; Sun, 06 Oct 2024 08:48:20 +0200
Date: Sun, 06 Oct 2024 08:48:49 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
References: <20241005151158.59588006@crass-HP-ZBook-15-G2>
In-Reply-To: <20241005151158.59588006@crass-HP-ZBook-15-G2>
Message-Id: <17793329718253394234@scdbackup.webframe.org>
X-Provags-ID: V03:K1:VeQKzdxh4JjsCgE7B8LCkfoD9JNHC5B7VrIKcnEB8zo4Hb1LSxI
 F0DYL/i/r6zz9M8gdvutD9SQtPxbWV1tf/TfTxTaejwycSyQJLC8mjR/JTurS5uqD7BuYla
 Q0ebYjbX9WffpTty7vo2C24sm5X/l2OLK0dv8VWforNG94kK0bMl97Sc0YTR1ezVnwM+WOk
 f6Z3UEhf2iQv5NLWQUCag==
UI-OutboundReport: notjunk:1;M01:P0:xVPwjoC2EUs=;6nT3tC10wg4iTpfTk73G8BFhuLq
 v/Q5qSexRyFpRGoZ858dEqiz3brkx0+MT4aHZbCG/J/Pw6NCUK6mR2WwQhAPIOVLcS2WnSqrB
 1xy9yRe42NRRO713dvBVHxE0fYBzIFCdln5ndCv7Kn0ws7hQGVXm7g8b49ghCss4KlDMw5eJI
 jU+kuv6lBL8ablZwtZXTiRosKP3Fm7qo8tf27c7SrrZoK1zQD0iOGzfGRE5+/J1k/c8FQiMyP
 TyFDtNDmaDUNxUgZC4Yci9EAE+n5p3qT151FdO+CE3KRliQK6cbTZFByAeG4cuahNX24lnXL2
 A4dilpsJpLPZVOdKryPe+cJ8o4j9AXaNcy96Xj3yx8RWsDuxAnmtETDYrafTcuOX+eZnjhm3w
 xgaZS7fYjM64ove6XU/5dLHRotBMRM/tmFEHNGTETs2qtVkMFv6URxfAUb/6yKxVnF41cna9W
 GZVSUjrd2rCbWdhu5ZmGYgLF6/R+dkSXs1rD/5Tsth3I1lNRZ0JUEjP7JZxi/CK+NFZJhOrgV
 omJ0vp03CAJF83OS/nOT232X90qXQl+FmopwSPVdqUGQZqDRR/hsobaEXxhfg2tBOaq3DDgqa
 QUwo24KpHiWKj29j+4KOhvfK+FEfEmZ4QBsrKtethUhyHBpD7wuE1mnqiRF9J1wkCsEz9RVBL
 6QDHGA0+XbsQym/rGrYDrEuV9r6jnQ4E4ZFtgE2BdrFvpI/yA0MWJknTRHtqQkE6VmvnxnlMn
 f9NWSOyZwQ3rnPsPjHqF+UZ556o6h51ahY0qcAlPccN1Pe3CHXRJGXLBUBRkQ24rOPv9buBFk
 rBwQNni6+i77BSf89FbbxQ9SozqdfZFd9ZuF1hN7UePfJxydg20DPJFi+EuwgRSzSOZLPrpJV
 Xn444TyxPjCuuFg==
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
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

SGksCgpHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+ID4gIGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBb
ICIkUkVUIiAtZXEgIiR4ZmFpbCIgXTsgdGhlbgoKSSB3cm90ZToKPiA+IElmIGluZGVlZCBpbiBh
IHN1Y2Nlc3NmdWwgLS14ZmFpbCB0ZXN0IFJFVCBtdXN0IGhhdmUgdGhlIHZhbHVlIG9mICIkeGZh
aWwiCj4gPiAoaSBndWVzcyAxKSwgdGhlbiBpdCBpcyBjb25jaXNlIGFuZCBzdWZmaWNpZW50LgoK
PiBbLi4uXSB0aGUgb25seSBhY2NlcHRhYmxlIHhmYWlsIGNhc2UgaXMgZm9yIFJFVD0xLiBJZgo+
IFJFVCBpcyBncmVhdGVyIHRoYW4gMSwgdGhhdCBzaG91bGQgYmUgY29uc2lkZXJlZCBhIGhhcmQg
ZXJyb3IgKGlvdyBhCj4gZmFpbHVyZSBvZiB0aGUgdGVzdCBpdHNlbGYgYW5kIG5vdCB0aGUgdGhp
bmcgYmVpbmcgdGVzdGVkKS4KCkhvdyBhYm91dCBjYWxsaW5nIHRoZSB2YXJpYWJsZSAiZXhwZWN0
ZWRfcmV0IiBpbnN0ZWFkIG9mICJ4ZmFpbCIgPwpUaGlzIHdvdWxkIGV4cHJlc3MgaW4gdGhlIGNv
ZGUgdGhhdCByb2d1ZSByZXR1cm4gdmFsdWVzIGFyZSByZWFsbHkKaW50ZW5kZWQgdG8gcHJldmVu
dCBkZWxldGlvbiBvZiB0aGUgdGVzdCBkYXRhLgoKCkhhdmUgYSBuaWNlIGRheQoKVGhvbWFzCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
