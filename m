Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8CE2C48260
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 16:46:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rY7XK-0007AJ-Of; Thu, 08 Feb 2024 11:46:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY7X8-00079i-S6
 for grub-devel@gnu.org; Thu, 08 Feb 2024 11:45:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY7X7-0008FR-FP
 for grub-devel@gnu.org; Thu, 08 Feb 2024 11:45:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47362 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1830783AbkBHQpu (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Feb 2024 17:45:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Feb 2024 17:45:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] util/bash-completion: Load scripts on demand
Message-ID: <20240208164549.y2vks55lp4xy6gzc@tomti.i.net-space.pl>
References: <20240130064110.23653-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240130064110.23653-1-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBKYW4gMzAsIDIwMjQgYXQgMDI6NDE6MTBQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhlcmUgYXJlIHR3byBzeXN0ZW0gZGlyZWN0b3JpZXMgZm9yIGJh
c2gtY29tcGxldGlvbiBzY3JpcHRzLiBPbmUgaXMKPiAvdXNyL3NoYXJlL2Jhc2gtY29tcGxldGlv
bi9jb21wbGV0aW9ucyBhbmQgdGhlIG90aGVyIGlzCj4gL2V0Yy9iYXNoX2NvbXBsZXRpb24uZC8u
IFRoZSAnZXRjJyBzY3JpcHRzIGFyZSBsb2FkZWQgaW4gYWR2YW5jZSBhbmQKPiBmb3IgYmFja3dh
cmQgY29tcGF0aWJpbGl0eSB3aGlsZSB0aGUgJ3Vzcicgc2NyaXB0cyBhcmUgbG9hZGVkIG9uIGRl
bWFuZC4KPiBUbyBsb2FkIHNjcmlwdHMgb24gZGVtYW5kLCBpdCByZXF1aXJlcyB0aGUgY29ycmVz
cG9uZGluZyBzY3JpcHQgdG8KPiBldmVyeSBjb21tYW5kLCBzbyB0aGUgbWFpbiBiYXNoLWNvbXBs
ZXRpb24gc2NyaXB0IGlzIHNwbGl0IGludG8gc2V2ZXJhbAo+IHN1YnNjcmlwdHMgZm9yIGRpZmZl
cmVudCBncnViIGNvbW1hbmRzLiBUbyBzaGFyZSB0aGUgY29kZSwgdGhlIHJlYWwKPiBjb21wbGV0
aW9uIGZ1bmN0aW9ucyBhcmUgc3RpbGwgaW1wbGVtZW50ZWQgaW4gJ2dydWInLCBhbmQgZWFjaAo+
IHN1YnNjcmlwdCBzb3VyY2VzICdncnViJyBhbmQgaW52b2tlcyB0aGUgY29ycmVzcG9uZGluZyBm
dW5jdGlvbi4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgoKUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
