Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C801ECEDD86
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 13:41:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLLxJ-0005ol-BE; Tue, 18 Nov 2025 08:41:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLLxI-0005oH-1x
 for grub-devel@gnu.org; Tue, 18 Nov 2025 08:41:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLLxE-0000Tu-Ga
 for grub-devel@gnu.org; Tue, 18 Nov 2025 08:41:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35024 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78479AblKRNlF (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 18 Nov 2025 14:41:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 18 Nov 2025 14:41:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Check linker for --image-base support
Message-ID: <20251118134104.p7j7g6ajvjzzasko@tomti.i.net-space.pl>
References: <7de3d067a244eccc2844b7ebe6fc22a50b4ec2c8.1763319692.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7de3d067a244eccc2844b7ebe6fc22a50b4ec2c8.1763319692.git.nvinson234@gmail.com>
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

T24gU3VuLCBOb3YgMTYsIDIwMjUgYXQgMDI6MDI6MDRQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IEluIHNldmVyYWwgc2NlbmFyaW9zLCBjb25maWd1cmUgdGVzdHMgYXNzdW1lIGl0
J3Mgc2FmZSB0byB1c2UKPiAnLVdsLC1UdGV4dCw8YWRkcmVzcz4nLCBidXQgc3RhcnRpbmcgd2l0
aCBsZC5sbGQtMjEsIGJsaW5kbHkgdXNpbmcgdGhhdAo+IGZsYWcgbWF5IHJlc3VsdCBpbiBjb25m
aWd1cmUtdGVzdCBmYWlsdXJlcyBkdWUgdG8gbGQubGxkIGZhaWxpbmcgdG8KPiBsaW5rLiBUaGUg
ZmFpbHVyZSBpcyBiZWNhdXNlIGxkLmxsZC0yMSBubyBsb25nZXIgYWxsb3dzIHRoZSBzcGVjaWZp
ZWQKPiBhZGRyZXNzIGlzIGxlc3MgdGhhbiB0aGUgYmFzZSBhZGRyZXNzLgo+Cj4gSG93ZXZlciwg
bGQubGxkLTIxKyBhbmQgbGQuYmZkLTIuNDQrIGJvdGggcHJvdmlkZSBzdXBwb3J0IGZvciB0aGUK
PiAtLWltYWdlLWJhc2UgZmxhZyBtYWtpbmcgaXQgcHJlZmVyYWJsZSBvdmVyIHRoZSBvbGRlciBg
LVR0ZXh0YCBmbGFnLgo+Cj4gRml4ZXM6IDY3NjYyCj4gU2lnbmVkLW9mZi1ieTogTmljaG9sYXMg
Vmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KCllvdXIgcGF0Y2ggYnJlYWtzIC4vYm9vdHN0
cmFwIGluIHRoZSBmb2xsb3dpbmcgd2F5OgoKICBhdXRvcmVjb25mOiBydW5uaW5nOiAvdXNyL2Jp
bi9hdXRvY29uZiAtLWZvcmNlCiAgY29uZmlndXJlLmFjOjE3OTY6IHdhcm5pbmc6IEFDX0xBTkdf
Q09ORlRFU1Q6IG5vIEFDX0xBTkdfU09VUkNFIGNhbGwgZGV0ZWN0ZWQgaW4gYm9keQogIC4vbGli
L2F1dG9jb25mL2xhbmcubTQ6MTk5OiBBQ19MQU5HX0NPTkZURVNUIGlzIGV4cGFuZGVkIGZyb20u
Li4KICAuL2xpYi9hdXRvY29uZi9nZW5lcmFsLm00OjI4OTQ6IF9BQ19MSU5LX0lGRUxTRSBpcyBl
eHBhbmRlZCBmcm9tLi4uCiAgLi9saWIvYXV0b2NvbmYvZ2VuZXJhbC5tNDoyOTExOiBBQ19MSU5L
X0lGRUxTRSBpcyBleHBhbmRlZCBmcm9tLi4uCiAgbGliL200c3VnYXIvbTRzaC5tNDo2OTI6IF9B
U19JRl9FTFNFIGlzIGV4cGFuZGVkIGZyb20uLi4KICBsaWIvbTRzdWdhci9tNHNoLm00OjY5OTog
QVNfSUYgaXMgZXhwYW5kZWQgZnJvbS4uLgogIC4vbGliL2F1dG9jb25mL2dlbmVyYWwubTQ6MjI0
OTogQUNfQ0FDSEVfVkFMIGlzIGV4cGFuZGVkIGZyb20uLi4KICAuL2xpYi9hdXRvY29uZi9nZW5l
cmFsLm00OjIyNzA6IEFDX0NBQ0hFX0NIRUNLIGlzIGV4cGFuZGVkIGZyb20uLi4KICBhY2xvY2Fs
Lm00OjYxOiBBWF9DSEVDS19MSU5LX0ZMQUcgaXMgZXhwYW5kZWQgZnJvbS4uLgogIGNvbmZpZ3Vy
ZS5hYzoxNzk2OiB0aGUgdG9wIGxldmVsCgpQbGVhc2UgZml4IGl0Li4uCgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
