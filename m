Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22D0ACA0EFD
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 17:06:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk54s-00018L-Jf; Fri, 30 Aug 2024 13:06:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk54q-00010O-Br
 for grub-devel@gnu.org; Fri, 30 Aug 2024 13:06:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk54o-0000Vq-KU
 for grub-devel@gnu.org; Fri, 30 Aug 2024 13:06:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42158 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2241424AbkH3RGT (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 19:06:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 19:06:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 25/25] tests: Add tpm2_key_protector_test
Message-ID: <20240830170617.34fxjjwdq422jj43@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-26-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-26-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDhQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRm9yIHRoZSB0cG0yX2tleV9wcm90ZWN0b3IgbW9kdWxlLCB0aGUg
VENHMiBjb21tYW5kIHN1Ym1pc3Npb24gZnVuY3Rpb24KPiBpcyB0aGUgb25seSBkaWZmZXJlbmNl
IGJldHdlZW4gYSBRRU1VIGluc3RhbmNlIGFuZCBncnViLWVtdS4gVG8gdGVzdAo+IFRQTTIga2V5
IHVuc2VhbGluZyB3aXRoIGEgUUVNVSBpbnN0YW5jZSwgaXQgcmVxdWlyZXMgYW4gZXh0cmEgT1Mg
aW1hZ2UKPiB0byBpbnZva2UgZ3J1Yi1wcm90ZWN0IHRvIHNlYWwgdGhlIExVS1Mga2V5LCByYXRo
ZXIgdGhhbiBhIHNpbXBsZQo+IGdydWItc2hlbGwgcmVzY3VlIENEIGltYWdlLiBPbiB0aGUgb3Ro
ZXIgaGFuZCwgZ3J1Yi1lbXUgY2FuIHNoYXJlIHRoZQo+IGVtdWxhdGVkIFRQTTIgZGV2aWNlIHdp
dGggdGhlIGhvc3QsIHNvIHRoYXQgd2UgY2FuIHNlYWwgdGhlIExVS1Mga2V5IG9uCj4gaG9zdCBh
bmQgdGVzdCBrZXkgdW5zZWFsaW5nIHdpdGggZ3J1Yi1lbXUuCj4KPiBUaGlzIHRlc3Qgc2NyaXB0
IGZpcnN0bHkgY3JlYXRlcyBhIHNpbXBsZSBMVUtTIGltYWdlIHRvIGJlIGxvYWRlZCBhcyBhCj4g
bG9vcGJhY2sgZGV2aWNlIGluIGdydWItZW11LiBUaGVuIGFuIGVtdWxhdGVkIFRQTTIgZGV2aWNl
IGlzIGNyZWF0ZWQgYnkKPiAic3d0cG0gY2hhcmRldiIgYW5kIFBDUiAwIGFuZCAxIGFyZSBleHRl
bmRlZC4KPgo+IFRoZXJlIGFyZSBzZXZlcmFsIHRlc3QgY2FzZXMgaW4gdGhlIHNjcmlwdCB0byB0
ZXN0IHZhcmlvdXMgc2V0dGluZ3MuIEVhY2gKPiB0ZXN0IGNhc2UgdXNlcyBncnViLXByb3RlY3Qg
b3IgdHBtMi10b29scyB0byBzZWFsIHRoZSBMVUtTIHBhc3N3b3JkCj4gd2l0aCBQQ1IgMCBhbmQg
UENSIDEuIFRoZW4gZ3J1Yi1lbXUgaXMgbGF1bmNoZWQgdG8gbG9hZCB0aGUgTFVLUyBpbWFnZSwK
PiB0cnkgdG8gbW91bnQgdGhlIGltYWdlIHdpdGggdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgYW5k
IGNyeXB0b21vdW50LCBhbmQKPiB2ZXJpZnkgdGhlIHJlc3VsdC4KPgo+IEJhc2VkIG9uIHRoZSBp
ZGVhIGZyb20gTWljaGFlbCBDaGFuZy4KPgo+IENjOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3Vz
ZS5jb20+Cj4gQ2M6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBDYzog
R2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPiBTaWduZWQtb2Zm
LWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
