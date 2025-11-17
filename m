Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A649ACEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 17:47:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL3JI-0002HA-7N; Mon, 17 Nov 2025 12:46:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL3Iu-000240-8Y
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:46:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL3Is-0004WV-Hb
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:46:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33324 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281000AblKQRqN (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Nov 2025 18:46:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Nov 2025 18:46:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH 0/2] Expect success for argon2 cryptomount test
Message-ID: <20251117174612.4t5d5hum2h57wuni@tomti.i.net-space.pl>
References: <cover.1763360459.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1763360459.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTcsIDIwMjUgYXQgMTI6NDA6MjRBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gUGF0Y2ggIzEgZml4ZXMgYSBmaWFsaW5nIHRlc3QgY2F1c2VkIGJ5IGFyZ29uMiBp
bnRlZ3JhdGlvbiAod2hpY2ggaXMKPiBleHBlY3RlZCBiZWNhdXNlIGl0IHdhcyB3cml0dGVuIHRv
IHZlcmlmeSB0aGF0IEdSVUIgY291bGQgbm90IG9wZW4KPiBMVUtTMiB2b2x1bWVzIHVzaW5nIGFu
IEFyZ29uMiBrZXlzbG90KS4KPgo+IFRoZSBzZWNvbmQgcGF0Y2gsIGZpeGVzIHBvdGVudGlhbCBp
c3N1ZXMgd2l0aCBoYXZpbmcgc3BhY2VzIGluIHRoZQo+IGJ1aWxkZGlyIHBhdGggYW5kIHB1dHMg
dGhlIGJ1aWxkZGlyIGF1dG9jb25mIG1hY3JvIGludG8gYSB2YXJpYWJsZQo+IHNvIGl0IG9ubHkg
Z2V0cyBleHBhbmRlZCBvbmNlLgo+Cj4gR2xlbm4KPgo+IEdsZW5uIFdhc2hidXJuICgyKToKPiAg
IHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50OiBFeHBlY3QgdGVzdCBzdWNjZXNzLCBub3cgdGhh
dCBHUlVCCj4gICAgIHN1cHBvcnRzIEFyZ29uMgo+ICAgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91
bnQ6IFVzZSBidWlsZGRpciBzaGVsbCB2YXJpYWJsZSBhbmQgcXVvdGUKCkZvciBib3RoIHBhdGNo
ZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4u
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
