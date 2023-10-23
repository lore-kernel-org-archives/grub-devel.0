Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 214EDCDB474
	for <grub-devel@archiver.kernel.org>; Mon, 23 Oct 2023 14:27:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1quvtv-0004Bf-5V; Mon, 23 Oct 2023 10:27:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1quvtu-0004B1-9J
 for grub-devel@gnu.org; Mon, 23 Oct 2023 10:27:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1quvto-0002Nu-Hf
 for grub-devel@gnu.org; Mon, 23 Oct 2023 10:27:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36168 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1950474AbjJWO1L (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 23 Oct 2023 16:27:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 23 Oct 2023 16:27:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Richard Marko <srk@48.io>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] configure.ac: Make the DJVU_FONT_SOURCE
 configurable as --with-dejavufont=FILE
Message-ID: <20231023142710.m76nbapqg5dk2djk@tomti.i.net-space.pl>
References: <20231017155558.2453752-1-srk@48.io>
 <20231019132252.680191-1-srk@48.io>
 <20231019132252.680191-2-srk@48.io>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231019132252.680191-2-srk@48.io>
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

T24gVGh1LCBPY3QgMTksIDIwMjMgYXQgMDM6MjI6NTJQTSArMDIwMCwgUmljaGFyZCBNYXJrbyB3
cm90ZToKPiBGb250cyBtaWdodCBiZSBsb2NhdGVkIGluIGRpZmZlcmVudCBsb2NhdGlvbnMsCj4g
dGhlIGRlZmF1bHQgZm9udHMgKFVuaWZvbnQgYW5kIERlamFWdSBTYW5zKSBhcmUgbm90IGF2YWls
YWJsZQo+IG9uIGFsbCBzeXN0ZW1zIG9yIG90aGVyIGZvbnRzIG1pZ2h0IGJlIHByZWZlcnJlZAo+
Cj4gU2lnbmVkLW9mZi1ieTogUmljaGFyZCBNYXJrbyA8c3JrQDQ4LmlvPgoKUmV2aWV3ZWQtYnk6
IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpUaGFuayB5b3UgZm9yIGFk
ZGluZyB0aGVzZSBmZWF0dXJlcy4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
