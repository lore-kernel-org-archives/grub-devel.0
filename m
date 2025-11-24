Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B392CFD313
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 11:40:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNUvc-0007tN-MG; Mon, 24 Nov 2025 06:40:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vNUvK-0007nn-RG
 for grub-devel@gnu.org; Mon, 24 Nov 2025 06:40:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vNUvJ-0002eT-3u
 for grub-devel@gnu.org; Mon, 24 Nov 2025 06:40:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49760 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281683AblKXLj7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Nov 2025 12:39:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Nov 2025 12:39:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/5] blsuki: fix blscfg command summary
Message-ID: <20251124113957.277smoy5cdigualk@tomti.i.net-space.pl>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
 <20251124093947.4040532-3-radoslav.kolev@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251124093947.4040532-3-radoslav.kolev@suse.com>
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

T24gTW9uLCBOb3YgMjQsIDIwMjUgYXQgMTE6Mzk6NDRBTSArMDIwMCwgUmFkb3NsYXYgS29sZXYg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gU2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJh
ZG9zbGF2LmtvbGV2QHN1c2UuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtp
LmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigt
KQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9ibHN1a2kuYwo+IGluZGV4IDg4MzdlMTFjOS4uY2RkOGRjYzFlIDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ICsrKyBiL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYwo+IEBAIC0xNDc2LDcgKzE0NzYsNyBAQCBzdGF0aWMgZ3J1Yl9leHRjbWRf
dCB1a2lfY21kOwo+ICBHUlVCX01PRF9JTklUKGJsc3VraSkKPiAgewo+ICAgIGJsc19jbWQgPSBn
cnViX3JlZ2lzdGVyX2V4dGNtZCAoImJsc2NmZyIsIGdydWJfY21kX2Jsc2NmZywgMCwKPiAtCQkJ
CSAgTl8oIlstcHwtLXBhdGhdIFstZnwtLWVuYWJsZS1mYWxsYmFja10gRElSIFstZHwtLXNob3ct
ZGVmYXVsdF0gWy1ufC0tc2hvdy1ub24tZGVmYXVsdF0gWy1lfC0tZW50cnldIEZJTEUiKSwKPiAr
CQkJCSAgTl8oIlstcHwtLXBhdGhdIERJUiBbLWZ8LS1lbmFibGUtZmFsbGJhY2tdIFstZHwtLXNo
b3ctZGVmYXVsdF0gWy1ufC0tc2hvdy1ub24tZGVmYXVsdF0gWy1lfC0tZW50cnldIEZJTEUiKSwK
CkkgdGhpbmsgdGhlIHBhdGNoIHNob3VsZCBoYXZlIGF0IGxlYXN0IG9uZSBzZW50ZW5jZSBvZiBl
eHBsYW5hdGlvbiBpbgp0aGUgY29tbWl0IG1lc3NhZ2Ugd2hhdCBpcyBmaXhlZC4gT3RoZXJ3aXNl
IGl0IGlzIG5vdCBvYnZpb3VzIGF0IGZpcnN0CnNpZ2h0IHdoYXQgaXMgZ29pbmcgb24gaGVyZS4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
