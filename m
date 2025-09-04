Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3049CA1013
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 17:18:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uuDav-000643-NY; Thu, 04 Sep 2025 13:17:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uuDat-00063a-RA
 for grub-devel@gnu.org; Thu, 04 Sep 2025 13:17:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uuDal-0007kZ-F0
 for grub-devel@gnu.org; Thu, 04 Sep 2025 13:17:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54122 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2250166AblIDRRm (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 4 Sep 2025 19:17:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 4 Sep 2025 19:17:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Enno Gotthold <egotthold@suse.com>,
 Michal Suchanek <msuchanek@suse.de>, Avnish Chouhan <avnish@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH v2] tcp: Fix TCP port number reused on reboot
Message-ID: <20250904171740.efyglbqnhfsv4mbv@tomti.i.net-space.pl>
References: <20250902065850.222101-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902065850.222101-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDI6NTg6NTBQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBHUlVCJ3MgVENQIHN0YWNrIGFzc2lnbnMgc291cmNlIHBv
cnRzIGZvciBvdXRnb2luZyBjb25uZWN0aW9ucyBzdGFydGluZwo+IGF0IDIxNTUwIGFuZCBpbmNy
ZW1lbnRzIHNlcXVlbnRpYWxseSBieSAxIChlLmcuLCAyMTU1MCwgMjE1NTEsIC4uLikuCj4gV2hp
bGUgdGhpcyBnZW5lcmFsbHkgd29ya3MsIGl0IGNhbiBsZWFkIHRvIGZhaWx1cmVzIGlmIHRoZSBz
eXN0ZW0KPiByZWJvb3RzIHJhcGlkbHkgYW5kIHJldXNlcyB0aGUgc2FtZSBzb3VyY2UgcG9ydCB0
b28gc29vbi4KPgo+IFRoaXMgaXNzdWUgd2FzIG9ic2VydmVkIG9uIHBvd2VycGMtaWVlZTEyNzUg
cGxhdGZvcm1zIHVzaW5nIENBUyAoQ2xpZW50Cj4gQXJjaGl0ZWN0dXJlIFN1cHBvcnQpIHJlYm9v
dC4gSW4gc3VjaCBjYXNlcywgbG9hZGluZyB0aGUgaW5pdHJkIG92ZXIKPiBIVFRQIG1heSBmYWls
IHdpdGggY29ubmVjdGlvbiB0aW1lb3V0cy4gUGFja2V0IGNhcHR1cmVzIHNob3cgdGhlIGZhaWxl
ZAo+IGNvbm5lY3Rpb25zIGFyZSBmbGFnZ2VkIGFzICJUQ1AgUG9ydCBOdW1iZXIgUmV1c2VkIiBi
eSBXaXJlc2hhcmsuCj4KPiBUaGUgcm9vdCBjYXVzZSBpcyB0aGF0IEdSVUIgcmV1c2VzIHRoZSBz
YW1lIHBvcnQgc2hvcnRseSBhZnRlciByZWJvb3QsCj4gd2hpbGUgdGhlIHNlcnZlciBtYXkgc3Rp
bGwgYmUgdHJhY2tpbmcgdGhlIHByZXZpb3VzIGNvbm5lY3Rpb24gaW4KPiBUSU1FX1dBSVQuIFRo
aXMgY2FuIHJlc3VsdCBpbiB0aGUgc2VydmVyIHJlamVjdGluZyB0aGUgY29ubmVjdGlvbgo+IGF0
dGVtcHQgb3IgcmVzcG9uZGluZyB3aXRoIGEgc3RhbGUgQUNLIG9yIFJTVCwgbGVhZGluZyB0byBo
YW5kc2hha2UKPiBmYWlsdXJlLgo+Cj4gVGhpcyBwYXRjaCBmaXhlcyB0aGUgaXNzdWUgYnkgaW50
cm9kdWNpbmcgYSB0aW1lIGJhc2VkIHNvdXJjZSBwb3J0Cj4gc2VsZWN0aW9uIHN0cmF0ZWd5LiBJ
bnN0ZWFkIG9mIGFsd2F5cyBzdGFydGluZyBmcm9tIHBvcnQgMjE1NTAsIEdSVUIgbm93Cj4gY29t
cHV0ZXMgYW4gaW5pdGlhbCBiYXNlIHBvcnQgYmFzZWQgb24gdGhlIGN1cnJlbnQgUlRDIHRpbWUs
IGRpdmlkZWQKPiBpbnRvIDUgbWludXRlIHdpbmRvd3MuIFRoZSBwdXJwb3NlIG9mIHRoaXMgdGlt
ZSBiYXNlZCBzdHJhdGVneSBpcyB0bwo+IGVuc3VyZSB0aGF0IEdSVUIgYXZvaWRzIHJldXNpbmcg
dGhlIHNhbWUgc291cmNlIHBvcnQgd2l0aGluIGEgNSBtaW51dGUKPiB3aW5kb3csIHRoZXJlYnkg
cHJldmVudGluZyBjb2xsaXNpb25zIHdpdGggc3RhbGUgc2VydmVyIHNpZGUgY29ubmVjdGlvbgo+
IHRyYWNraW5nIHRoYXQgY291bGQgaW50ZXJmZXJlIHdpdGggYSBuZXcgVENQIGhhbmRzaGFrZS4K
Pgo+IEEgc3RlcCBzaXplIG9mIDggZW5zdXJlcyB0aGF0IHRoZSBzYW1lIHBvcnQgd2lsbCBub3Qg
YmUgcmV1c2VkIGFjcm9zcwo+IHJlYm9vdHMgdW5sZXNzIEdSVUIgb3BlbnMgbW9yZSB0aGFuIDgg
VENQIGNvbm5lY3Rpb25zIHBlciBzZWNvbmQgb24KPiBhdmVyYWdlLCBzb21ldGhpbmcgdGhhdCBp
cyBoaWdobHkgdW5saWtlbHkuIEluIHR5cGljYWwgdXNhZ2UsIGEgR1JVQgo+IGJvb3QgY3ljbGUg
bGFzdHMgYWJvdXQgMTUgc2Vjb25kcyBhbmQgbWF5IG9wZW4gZmV3ZXIgdGhhbiAxMDAKPiBjb25u
ZWN0aW9ucyB0b3RhbCwgd2VsbCBiZWxvdyB0aGUgcmV1c2UgdGhyZXNob2xkLiBUaGlzIG1ha2Vz
IHRoZQo+IGFwcHJvYWNoIHJvYnVzdCBhZ2FpbnN0IHNob3J0IHJlYm9vdCBpbnRlcnZhbHMgd2hp
bGUga2VlcGluZyB0aGUgbG9naWMKPiBzaW1wbGUgYW5kIGRldGVybWluaXN0aWMuCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
