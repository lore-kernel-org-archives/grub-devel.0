Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF3D4C3ABB2
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 15:55:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKJ7h-0005ID-CJ; Wed, 28 May 2025 11:55:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKJ7f-0005Hr-Uy
 for grub-devel@gnu.org; Wed, 28 May 2025 11:55:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKJ7e-0000eF-8z
 for grub-devel@gnu.org; Wed, 28 May 2025 11:55:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55944 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843241AblE1PzP (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 May 2025 17:55:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 May 2025 17:55:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2 08/21] appended signatures: import GNUTLS's ASN.1
 description files
Message-ID: <20250528155513.4isfozt2trnw73z4@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-9-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250326193242.703506-9-sudhakar@linux.ibm.com>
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6MjlBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+Cj4gSW4g
b3JkZXIgdG8gcGFyc2UgUEtDUyM3IG1lc3NhZ2VzIGFuZCBYLjUwOSBjZXJ0aWZpY2F0ZXMgd2l0
aCBsaWJ0YXNuMSwKPiB3ZSBuZWVkIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IHRoZXkgYXJl
IGVuY29kZWQuCj4KPiBXZSBnZXQgdGhlc2UgZnJvbSBHTlVUTFMsIHdoaWNoIGhhcyB0aGUgYmVu
ZWZpdCB0aGF0IHRoZXkgc3VwcG9ydCB0aGUKPiBmZWF0dXJlcyB3ZSBuZWVkIGFuZCBhcmUgd2Vs
bCB0ZXN0ZWQuCj4KPiBUaGUgR05VVExTIGZpbGVzIGFyZSBmcm9tOgo+Cj4gLSBodHRwczovL2dp
dGh1Yi5jb20vZ251dGxzL2dudXRscy9ibG9iLzg1NzU0M2NjMjQxMTQ0MzFkZDVkZGUwZTgzYzJj
NDRiOWI3ZTYwNTAvbGliL2dudXRsc19hc24xX3RhYi5jCj4gLSBodHRwczovL2dpdGh1Yi5jb20v
Z251dGxzL2dudXRscy9ibG9iLzg1NzU0M2NjMjQxMTQ0MzFkZDVkZGUwZTgzYzJjNDRiOWI3ZTYw
NTAvbGliL3BraXhfYXNuMV90YWIuYwoKRG8gd2UgaW1wb3J0IGxhdGVzdCB2ZXJzaW9ucz8KCj4g
VGhlIEdOVVRMUyBsaWNlbnNlIGlzIExHUEx2Mi4xKywgd2hpY2ggaXMgR1BMdjMgY29tcGF0aWJs
ZSwgYWxsb3dpbmcKPiB1cyB0byBpbXBvcnQgaXQgd2l0aG91dCBpc3N1ZS4KPgo+IFNpZ25lZC1v
ZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6IFN1
ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTog
U3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBBdm5p
c2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIC4uLi9jb21tYW5kcy9h
cHBlbmRlZHNpZy9nbnV0bHNfYXNuMV90YWIuYyAgICB8IDEyMSArKysrKwo+ICAuLi4vY29tbWFu
ZHMvYXBwZW5kZWRzaWcvcGtpeF9hc24xX3RhYi5jICAgICAgfCA0ODQgKysrKysrKysrKysrKysr
KysrCj4gIDIgZmlsZXMgY2hhbmdlZCwgNjA1IGluc2VydGlvbnMoKykKPiAgY3JlYXRlIG1vZGUg
MTAwNjQ0IGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9nbnV0bHNfYXNuMV90YWIuYwo+
ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL3BraXhf
YXNuMV90YWIuYwo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNp
Zy9nbnV0bHNfYXNuMV90YWIuYyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9nbnV0
bHNfYXNuMV90YWIuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi5k
ZGQxMzE0ZTYKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2dudXRsc19hc24xX3RhYi5jCj4gQEAgLTAsMCArMSwxMjEgQEAKPiArI2luY2x1ZGUg
PGdydWIvbW0uaD4KPiArI2luY2x1ZGUgPGdydWIvbGlidGFzbjEuaD4KPiArCj4gK2NvbnN0IGFz
bjFfc3RhdGljX25vZGUgZ251dGxzX2FzbjFfdGFiW10gPSB7CgpzL2dudXRsc19hc24xX3RhYi9n
cnViX2dudXRsc19hc24xX3RhYi9nCgpbLi4uXQoKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2FwcGVuZGVkc2lnL3BraXhfYXNuMV90YWIuYyBiL2dydWItY29yZS9jb21tYW5kcy9h
cHBlbmRlZHNpZy9wa2l4X2FzbjFfdGFiLmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4
IDAwMDAwMDAwMC4uYWRlZjY5ZDk1Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2dydWItY29yZS9j
b21tYW5kcy9hcHBlbmRlZHNpZy9wa2l4X2FzbjFfdGFiLmMKPiBAQCAtMCwwICsxLDQ4NCBAQAo+
ICsjaW5jbHVkZSA8Z3J1Yi9tbS5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9saWJ0YXNuMS5oPgo+ICsK
PiArY29uc3QgYXNuMV9zdGF0aWNfbm9kZSBwa2l4X2FzbjFfdGFiW10gPSB7CgpzL2dudXRsc19h
c24xX3RhYi9ncnViX3BraXhfYXNuMV90YWIvZwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
