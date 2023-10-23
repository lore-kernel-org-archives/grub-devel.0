Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02973C001E0
	for <grub-devel@archiver.kernel.org>; Mon, 23 Oct 2023 14:28:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1quvtp-00049X-TS; Mon, 23 Oct 2023 10:27:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1quvtn-00046X-0V
 for grub-devel@gnu.org; Mon, 23 Oct 2023 10:27:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1quvtk-0002Nu-35
 for grub-devel@gnu.org; Mon, 23 Oct 2023 10:27:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36140 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1938545AbjJWOWU (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 23 Oct 2023 16:22:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 23 Oct 2023 16:22:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Richard Marko <srk@48.io>
Cc: grub-devel@gnu.org, Mads Kiilerich <mads@kiilerich.com>
Subject: Re: [PATCH v2 1/2] configure.ac: Make the unifont FONT_SOURCE
 configurable as --with-unifont=FILE
Message-ID: <20231023142219.gebefmgm46aichnn@tomti.i.net-space.pl>
References: <20231017155558.2453752-1-srk@48.io>
 <20231019132252.680191-1-srk@48.io>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231019132252.680191-1-srk@48.io>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBPY3QgMTksIDIwMjMgYXQgMDM6MjI6NTFQTSArMDIwMCwgUmljaGFyZCBNYXJrbyB3
cm90ZToKPiBGcm9tOiBNYWRzIEtpaWxlcmljaCA8bWFkc0BraWlsZXJpY2guY29tPgo+Cj4gRm9u
dHMgbWlnaHQgYmUgbG9jYXRlZCBpbiBkaWZmZXJlbnQgbG9jYXRpb25zLAo+IHRoZSBkZWZhdWx0
IGZvbnRzIChVbmlmb250IGFuZCBEZWphVnUgU2FucykgYXJlIG5vdCBhdmFpbGFibGUKPiBvbiBh
bGwgc3lzdGVtcyBvciBvdGhlciBmb250cyBtaWdodCBiZSBwcmVmZXJyZWQuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBSaWNoYXJkIE1hcmtvIDxzcmtANDguaW8+Cj4gU2lnbmVkLW9mZi1ieTogTWFkcyBL
aWlsZXJpY2ggPG1hZHNAa2lpbGVyaWNoLmNvbT4KClRoZSBvcmRlciBzaG91bGQgYmUgaW52ZXJ0
ZWQuIEFueXdheSwgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Li4uCkkgY2FuIGZpeCB0aGUgaXNzdWUgbWVudGlvbmVkIGFib3ZlIGJlZm9yZSBwdXNo
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
