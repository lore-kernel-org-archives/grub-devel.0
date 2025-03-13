Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B8DEC282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 13:22:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsiVl-0007wy-A5; Thu, 13 Mar 2025 09:22:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsiVj-0007wi-6P
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:22:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsiVh-00087R-Eg
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:22:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57448 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2259034AblCMNWC (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 14:22:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 14:22:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Yann Diorcet <diorcet.yann@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tss2: restore buffer offset on tpm2_submit_command retry
Message-ID: <20250313132200.anxd5i44otv6apvb@tomti.i.net-space.pl>
References: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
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

T24gVGh1LCBNYXIgMDYsIDIwMjUgYXQgMDg6NDY6NTJQTSArMDEwMCwgWWFubiBEaW9yY2V0IHdy
b3RlOgo+IFdoZW4gdHBtMl9zdWJtaXRfY29tbWFuZF9yZWFsIGlzIGNhbGxlZCBmb3IgYSByZXRy
eSwgdGhlIGNvbnRlbnQgb2YKPiBvdXQgYnVmZmVyIGNhbiBhbHJlYWR5IGJlIHNldCB3aXRoIHBy
ZXZpb3VzIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZAo+IGNhbGwncyByZXBseS4gUmVzdG9yZSBw
cmV2aW91cyBvZmZzZXQgYWxsb3dpbmcgdGhlIG5leHQKPiB0cG0yX3N1Ym1pdF9jb21tYW5kX3Jl
YWwgY2FsbHMgdG8gc3VjY2VlZC4KPgo+IFRoaXMgc29sdmVzIHRoZSBpc3N1ZXMgb2NjdXJyaW5n
IGR1cmluZyBUUE1fQ0NfTG9hZCBjb21tYW5kIG9uIHRoZSBpbnRlZ3JhdGVkCj4gVFBNIDIuMCBp
biBJbnRlbCBFbGtoYXJ0IExha2UgY2hpcC4KPgo+IFNpZ25lZC1vZmYtYnk6IERpb3JjZXQgWWFu
biA8ZGlvcmNldC55YW5uQGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
