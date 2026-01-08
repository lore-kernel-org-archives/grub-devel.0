Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B38D3D1D47D
	for <grub-devel@archiver.kernel.org>; Thu,  8 Jan 2026 15:57:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vdsNT-0000Yz-Ba; Thu, 08 Jan 2026 10:56:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdsNP-0000YS-7O
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:56:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdsNN-0007z6-P4
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:56:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43488 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2282871AbmAHP4i (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Jan 2026 16:56:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Jan 2026 16:56:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 1/1] INSTALL: Add new requirement for configure
Message-ID: <20260108155635.uzcu6qucu5p3pbwi@tomti.i.net-space.pl>
References: <20251221154335.145378-1-adhamilt@gmail.com>
 <20251221154335.145378-2-adhamilt@gmail.com>
 <aUkNWOpkqhaDx6Er@tomti.i.net-space.pl>
 <CAPZ8gQvD5-+AB19dSWQn_0MjUCnX9+7kPAwdZrv4JXUxZLY7Ww@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAPZ8gQvD5-+AB19dSWQn_0MjUCnX9+7kPAwdZrv4JXUxZLY7Ww@mail.gmail.com>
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

T24gVGh1LCBKYW4gMDgsIDIwMjYgYXQgMTE6MjY6NTNBTSArMDIwMCwgUmFkb3NsYXYgS29sZXYg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gT24gTW9uLCBEZWMgMjIsIDIwMjUgYXQgMTE6MjHigK9B
TSBEYW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWwKPiA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90
ZToKPiA+IFNpbWlsYXIgcGF0Y2ggZnJvbSBHbGVlbiBpcyBpbiBub3cuIFRob3VnaCB0aGFuayB5
b3UgZm9yIHRha2luZyBhIHN0YWIgYXQKPiA+IHRoZSBpc3N1ZS4KPgo+IEkgcnVuIGludG8gdGhl
IHNhbWUgaXNzdWUgYW5kIEkgd2FzIHRoaW5raW5nIG9mIHByb3Bvc2luZyBhZGRpbmcKPiBzb21l
dGhpbmcgbGlrZSB0aGlzIHRvIGNvbmZpZ3VyZS5hYzoKPgo+IG00X2lmbmRlZihbQVhfQ0hFQ0tf
TElOS19GTEFHXSwgW200X2ZhdGFsKFthdXRvY29uZi1hcmNoaXZlIGlzCj4gbWlzc2luZy4gcGxl
YXNlIGluc3RhbGwgaXQgdmlhIHlvdXIgZGlzdHJvJ3MgcGFja2FnZSBtYW5hZ2VyLl0pXSkKPgo+
IFdoaWxlIGluIGFuIGlkZWFsIHdvcmxkIGV2ZXJ5b25lIGtlZXBzIHVwIHRvIGRhdGUgd2l0aCB0
aGUKPiBkb2N1bWVudGF0aW9uIHRoYXQgbWlnaHQgc2F2ZSBhIGJpdCBvZiB0aW1lIGZvciBzb21l
IHBlb3BJZS4KPiBJZiB5b3UgdGhpbmsgaXQncyBhIGdvb2QgaWRlYSBsZXQgbWUga25vdyBhbmQg
SSdsbCBwcmVwYXJlIGEgcGF0Y2guCgpJIHRoaW5rIGl0IGlzIGdvb2QgaWRlYS4gUGxlYXNlIGdv
IGFoZWFkIGFuZCBzZW5kIGEgcGF0Y2guCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
