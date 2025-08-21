Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD227CA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 14:00:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up5pn-0001Zt-O0; Thu, 21 Aug 2025 10:00:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1up5pk-0001YT-3p
 for grub-devel@gnu.org; Thu, 21 Aug 2025 10:00:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1up5pg-0002oE-Ih
 for grub-devel@gnu.org; Thu, 21 Aug 2025 10:00:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43554 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2273360AblHUN75 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 21 Aug 2025 15:59:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 21 Aug 2025 15:59:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
	mlewando@redhat.com
Subject: Re: [PATCH] Support environment block in btrfs reserved area
Message-ID: <20250821135956.bhnu43csiez7v7zf@tomti.i.net-space.pl>
References: <20250711042111.298421-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250711042111.298421-1-mchang@suse.com>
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

T24gRnJpLCBKdWwgMTEsIDIwMjUgYXQgMTI6MjE6MTFQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBPbiBCdHJmcywgR1JVQiBjYW5ub3QgdXBkYXRlIHRoZSBl
bnZpcm9ubWVudCBibG9jayAoZ3J1YmVudikgYmVjYXVzZQo+IGZpbGUgYmFzZWQgd3JpdGVzIHZp
YSBibG9ja2xpc3RzIGFyZSBpbmNvbXBhdGlibGUgd2l0aCBCdHJmcyBDT1cgKENvcHkKPiBPbiBX
cml0ZSkgZGVzaWduLiBBbHRob3VnaCBHUlVC4oCZcyBmaWxlc3lzdGVtIGRyaXZlcnMgYXJlIHJl
YWQgb25seSwKPiBlbnZpcm9ubWVudCB1cGRhdGVzIHJlbHkgb24gcmF3IGJsb2NrIGFjY2VzcyB0
byBmaXhlZCBsb2NhdGlvbnMsIHdoaWNoCj4gaXMgbm90IHNhZmUgb24gQnRyZnMgZHVlIHRvIGl0
cyBkeW5hbWljIGJsb2NrIHJlbG9jYXRpb24uCj4KPiBUbyBhZGRyZXNzIHRoaXMsIHdlIGludHJv
ZHVjZSBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVudmlyb25tZW50Cj4gYmxvY2sgaW4g
YSBmaXhlZCBibG9jayB3aXRoaW4gQnRyZnMgcmVzZXJ2ZWQgYm9vdGxvYWRlciBhcmVhLCBhbiB1
bnVzZWQKPiByZWdpb24gaW4gdGhlIGRldmljZSBoZWFkZXIgaW50ZW5kZWQgZm9yIGJvb3Rsb2Fk
ZXIgdXNlLgo+Cj4gVGhpcyBwYXRjaCBhZGRzIGZzX2VudmJsayBoZWxwZXJzIHRvIGdydWItZWRp
dGVudiBmb3IgYWNjZXNzaW5nIHRoZQo+IHJlc2VydmVkIGFyZWEgZGlyZWN0bHkuIFZhcmlhYmxl
cyB0aGF0IHJlcXVpcmUgcnVudGltZSB3cml0ZSBhY2Nlc3MKPiBkdXJpbmcgYm9vdCwgc3VjaCBh
cyBuZXh0X2VudHJ5LCB3aWxsIGJlIG1pcnJvcmVkIGludG8gdGhpcyBleHRlcm5hbAo+IGJsb2Nr
LiBPdGhlciB2YXJpYWJsZXMgd2lsbCByZW1haW4gc3RvcmVkIGluIHRoZSBmaWxlIGJhc2VkIGdy
dWJlbnYgc28KPiB0aGV5IGNhbiBrZWVwIHBlciBzbmFwc2hvdC4KPgo+IFRoZSBlbWJlZGRpbmcg
bG9naWMgaXMgYWxzbyB1cGRhdGVkIHRvIG1hcmsgdGhlIHJlc2VydmVkIGFyZWEgYXMgdXNlZCB0
bwo+IGF2b2lkIGNvbmZsaWN0cyB3aXRoIGVtYmVkZGVkIGNvcmUgaW1hZ2VzLgo+Cj4gVGhpcyBl
bmFibGVzIHN1cHBvcnQgZm9yIHJ1bnRpbWUgZW52aXJvbm1lbnQgdXBkYXRlcyBvbiBCdHJmcyBy
b290Cj4gdm9sdW1lcywgYWxsb3dpbmcgdG9vbHMgbGlrZSBncnViLXJlYm9vdCB0byBib290IGFu
IGVudHJ5IG9uY2UuCgpUaGUgY29tbWl0IG1lc3NhZ2Ugc3VnZ2VzdHMgdGhlIHBhdGNoIHNob3Vs
ZCBiZSBzcGxpdCBhdCBsZWFzdCBpbnRvIHR3bwpvciBtb3JlIHBhdGNoZXMuIFNvLCBwbGVhc2Ug
ZG8gdGhhdCBhbmQgcmViYXNlLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
