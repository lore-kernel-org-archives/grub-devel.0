Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5BE7CCD183
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 11:58:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8Gly-0001SK-0t; Mon, 13 Oct 2025 07:31:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Glw-0001S0-6L
 for grub-devel@gnu.org; Mon, 13 Oct 2025 07:31:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Glh-0006S3-1V
 for grub-devel@gnu.org; Mon, 13 Oct 2025 07:31:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56214 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278569AblJMLbG (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 13:31:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 13:31:05 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Neal Gompa <ngompa13@gmail.com>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v4 02/12] tests: add z modifier printf tests
Message-ID: <20251013113105.p3cekargx4mtor2s@tomti.i.net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-3-mchang@suse.com>
 <CAEg-Je-rAr2rXPfb0e3vjre=mptvuR5uMSpQZ+mEorXZX42QNg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEg-Je-rAr2rXPfb0e3vjre=mptvuR5uMSpQZ+mEorXZX42QNg@mail.gmail.com>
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

T24gRnJpLCBPY3QgMTAsIDIwMjUgYXQgMDY6MDc6NTZQTSAtMDQwMCwgTmVhbCBHb21wYSB3cm90
ZToKPiBPbiBUaHUsIE9jdCA5LCAyMDI1IGF0IDM6MTnigK9BTSBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+IHdyb3RlOgo+ID4KPiA+IEFkZCB1bml0IHRlc3RzIGZvciAlemQsICV6dSBh
bmQgJXp4IHRvIHZlcmlmeSBzaXplX3QgYW5kIHNzaXplX3QKPiA+IGZvcm1hdHRpbmcgbWF0Y2hl
cyBzeXN0ZW0gc25wcmludGYuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8
bWNoYW5nQHN1c2UuY29tPgo+ID4gLS0tCj4gPiAgdGVzdHMvcHJpbnRmX3VuaXRfdGVzdC5jIHwg
MTAgKysrKysrKysrKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCj4gPgo+
Cj4gTG9va3MgZ29vZC4KPgo+IFJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFp
bC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
