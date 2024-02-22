Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34491C54788
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 15:24:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdAvu-0002Kv-Hm; Thu, 22 Feb 2024 10:24:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAvt-0002Kl-Q6
 for grub-devel@gnu.org; Thu, 22 Feb 2024 10:24:21 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAvs-0007WW-3m
 for grub-devel@gnu.org; Thu, 22 Feb 2024 10:24:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59214 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998644AbkBVPYS (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Feb 2024 16:24:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Feb 2024 16:24:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, grub-devel@gnu.org
Subject: Re: [PATCH v9 00/22] Automatic Disk Unlock with TPM2
Message-ID: <20240222152417.cfn3capy7pp2uogr@tomti.i.net-space.pl>
References: <20240205073955.1171-1-glin@suse.com>
 <ZcUyc/8Wvy/3axiE@tomti.i.net-space.pl>
 <20240221081014.k7aqqx6bguqulawc@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240221081014.k7aqqx6bguqulawc@GaryLaptop>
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

T24gV2VkLCBGZWIgMjEsIDIwMjQgYXQgMDQ6MTA6MTRQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gT24gVGh1LCBGZWIgMDgsIDIwMjQgYXQgMDg6NTg6NDNQTSArMDEw
MCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gSGV5LAo+ID4KPiA+IEFkZGluZyBQYXRyaWNrLi4u
Cj4gPgo+ID4gT24gTW9uLCBGZWIgMDUsIDIwMjQgYXQgMDM6Mzk6MzNQTSArMDgwMCwgR2FyeSBM
aW4gd3JvdGU6Cj4gPiA+IEdJVCByZXBvIGZvciB2OTogaHR0cHM6Ly9naXRodWIuY29tL2xjcC9n
cnViMi90cmVlL3RwbTItdW5sb2NrLXY5Cj4gPiA+Cj4gPiA+IFRoaXMgcGF0Y2ggc2VyaWVzIGlz
IGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVkIGJ5Cj4gPiA+
IEhlcm5hbiBHYXR0YSB0byBpbnRyb2R1Y2UgdGhlIGtleSBwcm90ZWN0b3IgZnJhbWV3b3JrIGFu
ZCBUUE0yIHN0YWNrCj4gPiA+IHRvIEdSVUIyLCBhbmQgdGhpcyBjb3VsZCBiZSBhIHVzZWZ1bCBm
ZWF0dXJlIGZvciB0aGUgc3lzdGVtcyB0bwo+ID4gPiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVuY3J5
cHRpb24uCj4gPgo+ID4gU2FkbHkgdGhpcyBwYXRjaCBzZXQgaGF2ZSBtYW55IGlzc3Vlcy4uLgo+
ID4KPiA+IFRoZSBnaXQgY29tcGxhaW5zIGluIHRoZSBmb2xsb3dpbmcgd2F5Li4uCj4gPgo+ID4g
ICBBcHBseWluZzogYXNuMV90ZXN0OiB0ZXN0IG1vZHVsZSBmb3IgbGlidGFzbjEKPiA+ICAgLmdp
dC9yZWJhc2UtYXBwbHkvcGF0Y2g6MTM3NDogbmV3IGJsYW5rIGxpbmUgYXQgRU9GLgo+ID4gICB3
YXJuaW5nOiAxIGxpbmUgYWRkcyB3aGl0ZXNwYWNlIGVycm9ycy4KPiBXaWxsIGJlIGZpeGVkIGlu
IHYxMC4KPgo+ID4gICBBcHBseWluZzogbGlidGFzbjE6IEFkZCB0aGUgZG9jdW1lbnRhdGlvbgo+
ID4gICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDo5MDogdHJhaWxpbmcgd2hpdGVzcGFjZS4KPiA+
ICAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6OTI6IHRyYWlsaW5nIHdoaXRlc3BhY2UuCj4gPiAg
IC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjk5OiB0cmFpbGluZyB3aGl0ZXNwYWNlLgo+ID4gICAu
Z2l0L3JlYmFzZS1hcHBseS9wYXRjaDoxMDI6IHRyYWlsaW5nIHdoaXRlc3BhY2UuCj4gPiAgIC5n
aXQvcmViYXNlLWFwcGx5L3BhdGNoOjEwODogdHJhaWxpbmcgd2hpdGVzcGFjZS4KPiA+ICAgd2Fy
bmluZzogc3F1ZWxjaGVkIDgwIHdoaXRlc3BhY2UgZXJyb3JzCj4gPiAgIHdhcm5pbmc6IDg1IGxp
bmVzIGFkZCB3aGl0ZXNwYWNlIGVycm9ycy4KPiA+Cj4gVGhvc2Ugd2hpdGVzcGFjZXMgbmF0dXJh
bGx5IGV4aXN0IGluIHRoZSB0d28gJ3BhdGNoJyBmaWxlcyBhZGRlZCBpbiB0aGlzCj4gY29tbWl0
LCBzbyBpdCdzIGhhcmQgdG8gYXZvaWQgdGhlIHdhcm5pbmcuCgpPSywgcGxlYXNlIGlnbm9yZSBt
eSBjb21tZW50IHRoZW4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
