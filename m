Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6A52CF34A9
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 15:21:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swNdy-00032a-ED; Thu, 03 Oct 2024 11:21:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swNdv-00032G-GE
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:21:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swNdt-0002rp-TK
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:21:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48824 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2232033AbkJCPVX (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Oct 2024 17:21:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Oct 2024 17:21:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efinet: Skip virtual VLAN devices during card enumeration
Message-ID: <20241003152122.ehvw7petikxgr2k5@tomti.i.net-space.pl>
References: <20241003072315.21955-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241003072315.21955-1-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDMsIDIwMjQgYXQgMDM6MjM6MTVQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBTaW1pbGFyIHRvIHRoZSBmaXggaW4gY29tbWl0ICJjNTJh
ZTQwNTcgZWZpbmV0OiBza2lwIHZpcnR1YWwgSVB2NCBhbmQKPiBJUHY2IGRldmljZXMgZHVyaW5n
IGNhcmQgZW51bWVyYXRpb24iLCB0aGUgVUVGSSBQWEUgZHJpdmVyIGNyZWF0ZXMKPiBhZGRpdGlv
bmFsIFZMQU4gY2hpbGQgZGV2aWNlcyB3aGVuIGEgVkxBTiBJRCBpcyBjb25maWd1cmVkIG9uIGEg
bmV0d29yawo+IGludGVyZmFjZSBhc3NvY2lhdGVkIHdpdGggYSBwaHlzaWNhbCBOSUMuIFRoZXNl
IHZpcnR1YWwgVkxBTiBkZXZpY2VzCj4gbXVzdCBiZSBza2lwcGVkIGR1cmluZyBjYXJkIGVudW1l
cmF0aW9uIHRvIGVuc3VyZSB0aGF0IHRoZSBzdWJzZXF1ZW50Cj4gU05QIGV4Y2x1c2l2ZSBvcGVu
IG9wZXJhdGlvbiB0YXJnZXRzIHRoZSBjb3JyZWN0IHBoeXNpY2FsIGNhcmQKPiBpbnN0YW5jZXMs
IG90aGVyd2lzZSBwYWNrZXQgdHJhbnNmZXIgd291bGQgZmFpbC4KPgo+IEV4YW1wbGUgZGV2aWNl
IHBhdGggd2l0aCBWTEFOIG5vZGVzOgo+Cj4gL01BQygxMjM0NTY3ODlBQkMsMHgxKS9WbGFuKDIw
KS9JUHY0KDAuMC4wLjAsMHgwLERIQ1AsMC4wLjAuMCwwLjAuMC4wLDAuMC4wLjApCj4KPiBTaWdu
ZWQtT2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+CgpSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
