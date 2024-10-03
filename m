Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84D1BCF34B0
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 15:12:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swNUO-0001C8-GD; Thu, 03 Oct 2024 11:11:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swNUM-0001Bl-W8
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:11:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swNUL-0000oZ-GP
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:11:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48810 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2228241AbkJCPL2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Oct 2024 17:11:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Oct 2024 17:11:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tpm: Skip loopback image measurement
Message-ID: <20241003151122.hxfn3llpvkp7reji@tomti.i.net-space.pl>
References: <20241003072322.21975-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241003072322.21975-1-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDMsIDIwMjQgYXQgMDM6MjM6MjJQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgbG9vcGJhY2sgaW1hZ2UgaXMgY29uZmlndXJlZCB0
byBmdW5jdGlvbiBhcyBhIGRpc2sgYnkgYmVpbmcgbWFwcGVkCj4gYXMgYSBibG9jayBkZXZpY2Uu
IEluc3RlYWQgb2YgbWVhc3VyaW5nIHRoZSBlbnRpcmUgYmxvY2sgZGV2aWNlLCB3ZQo+IHNob3Vs
ZCBmb2N1cyBvbiB0cmFja2luZyB0aGUgaW5kaXZpZHVhbCBmaWxlcyBhY2Nlc3NlZCBmcm9tIGl0
LiBGb3IKPiBleGFtcGxlLCB3ZSBkbyBub3QgZGlyZWN0bHkgbWVhc3VyZSBibG9jayBkZXZpY2Vz
IGxpa2UgZGlzayBoZDAsIGJ1dCB0aGUKPiBmaWxlcyBvcGVuZWQgZnJvbSBpdC4KPgo+IFRoaXMg
bWV0aG9kIGlzIGltcG9ydGFudCB0byBhdm9pZCBydW5uaW5nIG91dCBvZiBtZW1vcnksIHNpbmNl
IGxvb3BiYWNrCj4gaW1hZ2VzIGNhbiBiZSB2ZXJ5IGxhcmdlLiBUcnlpbmcgdG8gcmVhZCBhbmQg
bWVhc3VyZSB0aGUgd2hvbGUgaW1hZ2UgYXQKPiBvbmNlIGNvdWxkIGNhdXNlIG91dCBvZiBtZW1v
cnkgZXJyb3JzIGFuZCBkaXNydXB0IHRoZSBib290IHByb2Nlc3MuCj4KPiBTaWduZWQtT2ZmLWJ5
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
