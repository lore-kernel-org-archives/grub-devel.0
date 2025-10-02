Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90C61CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 17:04:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4Mi9-0004pg-1V; Thu, 02 Oct 2025 13:03:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Mhx-0004oO-3k
 for grub-devel@gnu.org; Thu, 02 Oct 2025 13:03:09 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Mhr-00018B-Mz
 for grub-devel@gnu.org; Thu, 02 Oct 2025 13:03:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33706 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78670AblJBRC5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 19:02:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 19:02:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH v3 0/7] TPM2 PCR Capping
Message-ID: <20251002170255.bljut2nrscm7p2wp@tomti.i.net-space.pl>
References: <20250902014722.27665-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902014722.27665-1-glin@suse.com>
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDk6NDc6MTVBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRm9yIHVzZXJzIHdobyByZXF1aXJlIGEgc2VhbGVkIGtleSB0byBi
ZSB1bnNlYWxhYmxlIG9ubHkgb25jZSBwZXIgYm9vdAo+IHByb2Nlc3MsIGEgc3RyYWlnaHRmb3J3
YXJkIHRlY2huaXF1ZSBpbnZvbHZlcyAiY2FwcGluZyIgdGhlIGtleSBieQo+IGV4dGVuZGluZyB0
aGUgYXNzb2NpYXRlZCBQQ1JzLiBUaGlzIHBhdGNoIHNldCBpbnRyb2R1Y2VzIFBDUiBjYXBwaW5n
Cj4gc3VwcG9ydCBmb3IgdGhlIFRQTTIga2V5IHByb3RlY3RvciwgYWxsb3dpbmcgdXNlcnMgdG8g
c2VsZWN0IHNwZWNpZmljCj4gUENScyB0byBleHRlbmQgaW1tZWRpYXRlbHkgYWZ0ZXIgdGhlIGtl
eSBpcyB1bnNlYWxlZC4KPgo+IHYzOgo+ICAgLSBBbWVuZGluZyB0aGUgY29uZGl0aW9uYWwgY2hl
Y2sgZm9yIHRoZSBldmVudCBidWZmZXIgaW4gZWZpL3RjZzIuYwo+IHYyOgo+ICAgLSBGaXhpbmcg
dHlwb3MKPiAgIC0gTW92aW5nIHRoZSBlcnJvciBtZXNzYWdlIHRvIGdydWJfaWVlZTEyNzVfaWJt
dnRwbV8yaGFzaF9leHRfbG9nKCkKPiAgIC0gUmVwbGFjaW5nICdTRVBBUkFUT1InIHdpdGggJ0VW
X1NFUEFSQVRPUicKClRoaXMgc2hvdWxkIGJlIEdSVUJfRVZfU0VQQVJBVE9SLi4uCgo+ICAgLSBB
bWVuZGluZyB0aGUgY29uZGl0aW9uYWwgY2hlY2sgZm9yIGdydWJfdHBtMl9idWZmZXIuZXJyb3IK
PiAgIC0gUmVtb3ZpbmcgdGhlIHVubmVjZXNzYXJ5ICdleHRlcm4nIGZyb20gZ3J1Yl90cG0yX3Bj
cl9ldmVudCgpCj4KPiBHYXJ5IExpbiAoNyk6Cj4gICB0c3MyOiBBZGQgVFBNMl9QQ1JfRXZlbnQg
Y29tbWFuZAo+ICAgdHNzMjogSW50cm9kdWNlIGdydWJfdGNnMl9jYXBfcGNyKCkKPiAgIHRzczI6
IEltcGxlbWVudCBncnViX3RjZzJfY2FwX3BjcigpIGZvciBFRkkKPiAgIHRzczI6IEltcGxlbWVu
dCBncnViX3RjZzJfY2FwX3BjcigpIGZvciBpZWVlMTI3NQo+ICAgdHNzMjogSW1wbGVtZW50IGdy
dWJfdGNnMl9jYXBfcGNyKCkgZm9yIEVNVQo+ICAgdHBtMl9rZXlfcHJvdGVjdG9yOiBTdXBwb3J0
IFBDUiBjYXBwaW5nCj4gICB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdDogQWRkIGEgdGVz
dCBmb3IgUENSIENhcHBpbmcKCkV4Y2VwdCBhIG5pdHBpY2sgbWVudGlvbmVkIGFib3ZlIGZvciBh
bGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
