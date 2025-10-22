Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B526ECCD1BB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 11:50:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBXLY-0006fl-Ew; Wed, 22 Oct 2025 07:49:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vBXLW-0006fN-Vr
 for grub-devel@gnu.org; Wed, 22 Oct 2025 07:49:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vBXLU-0003Xt-PD
 for grub-devel@gnu.org; Wed, 22 Oct 2025 07:49:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37582 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S27235AblJVLte (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 Oct 2025 13:49:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 Oct 2025 13:49:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Logan Gunthorpe <logang@deltatee.com>
Cc: grub-devel@gnu.org, Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nagy =?iso-8859-1?Q?Elem=E9r_K=E1roly?= <nagy.elemer.karoly@gmail.com>,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v3 0/4] Add zstdio support for booting Trixie kernels in
 Xen
Message-ID: <20251022114932.qa4k22wrml2fblab@tomti.i.net-space.pl>
References: <20251021155628.19445-1-logang@deltatee.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251021155628.19445-1-logang@deltatee.com>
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

T24gVHVlLCBPY3QgMjEsIDIwMjUgYXQgMDk6NTY6MjRBTSAtMDYwMCwgTG9nYW4gR3VudGhvcnBl
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEhpLAo+Cj4gSGVyZSBpcyB2MyBvZiB0aGlzIHNlcmll
cy4gSSd2ZSBhZGRyZXNzZWQgYWxsIHRoZSBub3RlZCBjb2RlIGZvcm1hdHRpbmcgaXNzdWVzLgo+
Cj4gQnV0IEkndmUgZGVjbGluZWQgdG8gbWFrZSB0aGUgY2hhbmdlIHRvIHRoZSBzYWZlIG1hdGgg
cHJpbWl0aXZlcyBiZWNhdXNlIEknbQo+IHN1cmUgb3ZlcmZsb3cgaXMgbm90IHBvc3NpYmxlIGFu
ZCBpdCBkaXZlcmVnZXMgZnJvbSB0aGUgb3JpZ2luYWwgeHppbyBzb3VyY2UKPiB0aGlzIHdvcmsg
aXMgYmFzZWQgb24uCj4KPiBMb2dhbgo+Cj4gLS0KPgo+IENoYW5nZXMgaW4gdjM6Cj4gICogRml4
ZWQgdmFyaW91cyBjb2RlIGNsZWFudXBzIGFzIHN1Z2dlc3RlZCBieSBEYW5pZWwKPiAgKiBSZW1v
dmVkIGFsbCB0YWIgY2hhcmFjdGVycyB0byBhZGRyZXNzIGZvcm1hdHRpbmcgaXNzdWVzIG5vdGlj
ZWQgYnkgQXZuaXNoCj4KPiBDaGFuZ2VzIGluIHYyOgo+ICAqIEZpeGVkIE51bWVyb3VzIGNvZGUg
Zm9ybWF0dGluZyBpc3N1ZXMgYXMgbm90aWNlZCBieSBBdm5pc2gKPgo+IC0tCj4KPiBEZWJpYW4g
aGFzIHN0YXJ0ZWQgY29tcHJlc3NpbmcgdGhlIGtlcm5lbCBpbWFnZXMgaW4gdGhlIFRyaXhpZSBy
ZWxlYXNlLgo+IFRoaXMgYnJlYWtzIGJvb3RpbmcgeGVuIGtlcm5lbHMgc2VlaW5nIGdydWIgaGFz
IG5vIHN1cHBvcnQgdG8gZGVjb21wcmVzcwo+IHRoZSB6c3RkIGltYWdlc1sxXVsyXS4KPgo+IFRv
IGltcHJvdmUgdGhpcyBzaXR1YXRpb24sIHRoaXMgcGF0Y2ggc2VyaWVzIGFkZHMgenN0ZGlvIHN1
cHBvcnQgaW4KPiBhIHdheSB0aGF0J3MgdmVyeSBzaW1pbGFyIHRvIHh6aW8uIFRoZSBmaXJzdCBw
YXRjaCBhZGRzIHRoaXMgc3VwcG9ydC4KPiBUaGUgcmVtYWluaW5nIHBhdGNocyBleHBhbmQgdGhl
IGZpbGVfZmlsdGVyIHRlc3RzIHNvIHRoaXMgZnVuY3Rpb25hbGl0eQo+IGlzIGNvdmVyZWQuCj4K
PiAtLQo+Cj4gWzFdIGh0dHBzOi8vYnVncy5kZWJpYW4ub3JnL2NnaS1iaW4vYnVncmVwb3J0LmNn
aT9idWc9MTEwMjA2Ngo+IFsyXSBodHRwczovL3d3dy5tYWlsLWFyY2hpdmUuY29tL2dydWItZGV2
ZWxAZ251Lm9yZy9tc2c0MTY2My5odG1sCj4KPiBMb2dhbiBHdW50aG9ycGUgKDQpOgo+ICAgaW86
IEltcGxlbWVudCB6c3RkaW8gZGVjb21wcmVzc2lvbgo+ICAgdGVzdHMvZmlsZV9maWx0ZXI6IFJl
Z2VuZXJhdGUgZ3BnIGtleXMKPiAgIHRlc3RzL2ZpbGVfZmlsdGVyOiBBZGQgenN0ZCB0ZXN0IGZp
bGUKPiAgIHRlc3RzL2ZpbGVfZmlsdGVyOiBBZGQgenN0ZCB0ZXN0cwoKRm9yIGFsbCBwYXRjaGVz
IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
