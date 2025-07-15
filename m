Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C72BC83F21
	for <grub-devel@archiver.kernel.org>; Tue, 15 Jul 2025 13:30:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubfjE-0007yK-91; Tue, 15 Jul 2025 09:29:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ubfEI-0000Jo-Om
 for grub-devel@gnu.org; Tue, 15 Jul 2025 08:57:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ubfEG-0008Ml-H7
 for grub-devel@gnu.org; Tue, 15 Jul 2025 08:57:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59138 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78568AblGOM5s (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Jul 2025 14:57:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Jul 2025 14:57:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, Rashmica Gupta <rashmica.g@gmail.com>
Subject: Re: [PATCH v5 01/21] powerpc-ieee1275: Add support for signing GRUB
 with an appended signature
Message-ID: <20250715125747.r2jdndqwrgo5hmom@tomti.i.net-space.pl>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
 <20250714173513.68324-2-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250714173513.68324-2-sudhakar@linux.ibm.com>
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

T24gTW9uLCBKdWwgMTQsIDIwMjUgYXQgMTE6MDQ6NTNQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEFkZCBpbmZyYXN0cnVjdHVyZSB0byBhbGxvdyBmaXJtd2FyZSB0byB2ZXJp
ZnkgdGhlIGludGVncml0eSBvZiBHUlVCCj4gYnkgdXNlIG9mIGEgTGludXgta2VybmVsLW1vZHVs
ZS1zdHlsZSBhcHBlbmRlZCBzaWduYXR1cmUuIFdlIGluaXRpYWxseQo+IHRhcmdldCBwb3dlcnBj
LWllZWUxMjc1LCBidXQgdGhlIGNvZGUgc2hvdWxkIGJlIGV4dGVuc2libGUgdG8gb3RoZXIKPiBw
bGF0Zm9ybXMuCj4KPiBVc3VhbGx5IHRoZXNlIHNpZ25hdHVyZXMgYXJlIGFwcGVuZGVkIHRvIGEg
ZmlsZSB3aXRob3V0IG1vZGlmeWluZyB0aGUKPiBFTEYgZmlsZSBpdHNlbGYuIChUaGlzIGlzIHdo
YXQgdGhlICdzaWduLWZpbGUnIHRvb2wgZG9lcywgZm9yIGV4YW1wbGUuKQo+IFRoZSB2ZXJpZmll
ciBsb2FkcyB0aGUgc2lnbmVkIGZpbGUgZnJvbSB0aGUgZmlsZSBzeXN0ZW0gYW5kIGxvb2tzIGF0
IHRoZQo+IGVuZCBvZiB0aGUgZmlsZSBmb3IgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSG93ZXZl
ciwgb24gcG93ZXJwYy1pZWVlMTI3NQo+IHBsYXRmb3JtcywgdGhlIGJvb3Rsb2FkZXIgaXMgb2Z0
ZW4gc3RvcmVkIGRpcmVjdGx5IGluIHRoZSBQUmVQIHBhcnRpdGlvbgo+IGFzIHJhdyBieXRlcyB3
aXRob3V0IGEgZmlsZS1zeXN0ZW0uIFRoaXMgbWFrZXMgZGV0ZXJtaW5pbmcgdGhlIGxvY2F0aW9u
Cj4gb2YgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIG1vcmUgZGlmZmljdWx0Lgo+Cj4gVG8gYWRkcmVz
cyB0aGlzLCB3ZSBhZGQgYSBuZXcgRUxGIG5vdGUuCj4KPiBUaGUgbmFtZSBmaWVsZCBvZiBzaGFs
bCBiZSB0aGUgc3RyaW5nICJBcHBlbmRlZC1TaWduYXR1cmUiLCB6ZXJvLXBhZGRlZAo+IHRvIDQg
Ynl0ZSBhbGlnbm1lbnQuIFRoZSB0eXBlIGZpZWxkIHNoYWxsIGJlIDB4NDE1MzY5NjcgKHRoZSBB
U0NJSSB2YWx1ZXMKPiBmb3IgdGhlIHN0cmluZyAiQVNpZyIpLiBJdCBtdXN0IGJlIHRoZSBmaW5h
bCBzZWN0aW9uIGluIHRoZSBFTEYgYmluYXJ5Lgo+Cj4gVGhlIGRlc2NyaXB0aW9uIHNoYWxsIGNv
bnRhaW4gdGhlIGFwcGVuZGVkIHNpZ25hdHVyZSBzdHJ1Y3R1cmUgYXMgZGVmaW5lZAo+IGJ5IHRo
ZSBMaW51eCBrZXJuZWwuIFRoZSBkZXNjcmlwdGlvbiB3aWxsIGFsc28gYmUgcGFkZGVkIHRvIGJl
IGEgbXVsdGlwbGUKPiBvZiA0IGJ5dGVzLiBUaGUgcGFkZGluZyBzaGFsbCBiZSBhZGRlZCBiZWZv
cmUgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZQo+IHN0cnVjdHVyZSAobm90IGF0IHRoZSBlbmQpIHNv
IHRoYXQgdGhlIGZpbmFsIGJ5dGVzIG9mIGEgc2lnbmVkIEVMRiBmaWxlCj4gYXJlIHRoZSBhcHBl
bmRlZCBzaWduYXR1cmUgbWFnaWMuCj4KPiBBIHN1YnNlcXVlbnQgcGF0Y2ggZG9jdW1lbnRzIGhv
dyB0byBjcmVhdGUgYSBHUlVCIGNvcmUuaW1nIHZhbGlkbHkgc2lnbmVkCj4gdW5kZXIgdGhpcyBz
Y2hlbWUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBSYXNobWljYSBHdXB0YSA8cmFzaG1pY2EuZ0BnbWFp
bC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4g
U2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29t
Pgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4g
UmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KClJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
