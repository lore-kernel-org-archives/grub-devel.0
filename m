Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D2F3CE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 17:32:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL35E-0008Sh-Bb; Mon, 17 Nov 2025 12:32:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL34u-0008N8-4B
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:31:50 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL34p-0002BP-W7
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:31:47 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33280 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281139AblKQRbl (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Nov 2025 18:31:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Nov 2025 18:31:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gitignore: Remove po/*.po and po/LINGUAS
Message-ID: <20251117173140.dihihy3m63rndl67@tomti.i.net-space.pl>
References: <20251111071553.286496-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251111071553.286496-1-development@efficientek.com>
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

T24gVHVlLCBOb3YgMTEsIDIwMjUgYXQgMDE6MTU6NTNBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gcG8gZmlsZXMgd2lsbCBub3cgYmUgdHJhY2tlZC4gVGhpcyBoYXMgdGhlIGZvbGxv
d2luZyBiZW5lZml0cyBhcyBsaXN0ZWQKPiBieSBDb2xpbiBXYXRzb246Cj4KPiAgICogQnVpbGQg
cHJvY2Vzc2VzIHdvdWxkIG5vIGxvbmdlciBiZSB2dWxuZXJhYmxlIHRvIGFuIGV4dGVybmFsIHNl
cnZlcgo+ICAgICBwb3RlbnRpYWxseSBnb2luZyBkb3duIGZvciBhbiBleHRlbmRlZCBwZXJpb2Qg
b2YgdGltZTsgdGhleSdkIGJlCj4gICAgIHN0dWNrIHdpdGggb3V0ZGF0ZWQgdHJhbnNsYXRpb25z
IHVudGlsIHRoZSBzZXJ2ZXIgd2FzIGZpeGVkIG9yIGNhbWUKPiAgICAgdXAgd2l0aCBhIHdvcmth
cm91bmQsIGJ1dCB0aGF0J3MgYmV0dGVyIHRoYW4gbm90aGluZy4KPgo+ICAgKiBJdCB3b3VsZCBi
ZSBlYXNpZXIgdG8gbWFuYWdlIGJyYW5jaGVzIG9mIHN0YWJsZSByZWxlYXNlcywgcmF0aGVyIHRo
YW4KPiAgICAgYXNzdW1pbmcgdGhhdCB0cmFuc2xhdGlvbnMgZG93bmxvYWRlZCBmb3IgbWFzdGVy
IHdpbGwgbWF0Y2ggdGhlIFBPVAo+ICAgICBmaWxlcyBmb3IgYSBzdGFibGUgcmVsZWFzZS4KPgo+
ICAgKiBUZXN0cyB3b3VsZCBiZSBhYmxlIHRvIHBhc3MgZnJvbSBhIGNsZWFuIGdpdCBjaGVja291
dCB3aXRob3V0IHJlbHlpbmcKPiAgICAgb24gYW4gZXh0ZXJuYWwgc2VydmVyLCBpbXByb3Zpbmcg
UUEgcmVsaWFiaWxpdHkuCj4KPiAgICogSXQgd291bGQgYmUgZWFzaWVyIHRvIG1ha2UgYW5kIHRl
c3QgYnJhbmNoZXMgd2hpbGUgb2ZmbGluZS4KPgo+ICAgKiBUaGUgdHJhbnNsYXRpb25zIHNoaXBw
ZWQgd2l0aCBhIHJlbGVhc2UgdGFyYmFsbCBjb3VsZCBiZSB0YWdnZWQgaW4KPiAgICAgZ2l0IHNv
IHRoYXQgaXQncyBlYXN5IHRvIGludmVzdGlnYXRlIGJ1Z3MgaW4gdGhlbS4KPgo+ICAgKiBEb3du
c3RyZWFtIGRpc3RyaWJ1dG9ycyB3b3VsZCBiZSBhYmxlIHRvIHVzZSBnaXQgYnJhbmNoZXMgd2l0
aG91dAo+ICAgICBoYXZpbmcgdG8gZmlsbCBpbiBhZGRpdGlvbmFsIGZpbGVzLgo+Cj4gU2lnbmVk
LW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
