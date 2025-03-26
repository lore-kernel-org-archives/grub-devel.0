Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90DDEC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 16:33:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txTgy-0007Y6-ES; Wed, 26 Mar 2025 12:33:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1txTgn-0007Vj-6L
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:33:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1txTgb-0005Kk-UV
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:33:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49614 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2253600AblCZQc6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Mar 2025 17:32:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Mar 2025 17:32:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>, Yann Diorcet <diorcet.yann@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tss2: restore buffer offset on tpm2_submit_command retry
Message-ID: <20250326163257.amb25e263q32ma26@tomti.i.net-space.pl>
References: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
 <2jzhtiqy7oqwvbhugb7o2a7tnzxgux3pmbvdocn7wcjuksi2if@efwrxy4zikld>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <2jzhtiqy7oqwvbhugb7o2a7tnzxgux3pmbvdocn7wcjuksi2if@efwrxy4zikld>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCBNYXIgMTAsIDIwMjUgYXQgMDM6NDg6MTZQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gT24gVGh1LCBNYXIgMDYsIDIwMjUgYXQgMDg6NDY6NTJQTSArMDEw
MCwgWWFubiBEaW9yY2V0IHdyb3RlOgo+ID4gV2hlbiB0cG0yX3N1Ym1pdF9jb21tYW5kX3JlYWwg
aXMgY2FsbGVkIGZvciBhIHJldHJ5LCB0aGUgY29udGVudCBvZgo+ID4gb3V0IGJ1ZmZlciBjYW4g
YWxyZWFkeSBiZSBzZXQgd2l0aCBwcmV2aW91cyBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQKPiA+
IGNhbGwncyByZXBseS4gUmVzdG9yZSBwcmV2aW91cyBvZmZzZXQgYWxsb3dpbmcgdGhlIG5leHQK
PiA+IHRwbTJfc3VibWl0X2NvbW1hbmRfcmVhbCBjYWxscyB0byBzdWNjZWVkLgo+ID4KPiA+IFRo
aXMgc29sdmVzIHRoZSBpc3N1ZXMgb2NjdXJyaW5nIGR1cmluZyBUUE1fQ0NfTG9hZCBjb21tYW5k
IG9uIHRoZSBpbnRlZ3JhdGVkCj4gPiBUUE0gMi4wIGluIEludGVsIEVsa2hhcnQgTGFrZSBjaGlw
Lgo+ID4KPiBUaGFua3MgZm9yIGNhdGNoaW5nIHRoaXMgaXNzdWUhCj4KPiA+IFNpZ25lZC1vZmYt
Ynk6IERpb3JjZXQgWWFubiA8ZGlvcmNldC55YW5uQGdtYWlsLmNvbT4KClNhZGx5IHRoaXMgcGF0
Y2ggZG9lcyBub3QgYXBwbHkgdG8gdXBzdHJlYW0uLi4KCj4gPiAtLS0KPiA+ICBncnViLWNvcmUv
bGliL3RzczIvdHBtMl9jbWQuYyB8IDQgKysrKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2Vy
dGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21k
LmMgYi9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYwo+ID4gaW5kZXggNmQyNWRiMWFiLi42
YmU2YzhmYzUgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYwo+
ID4gKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKPiA+IEBAIC04NSw2ICs4NSw3
IEBAIHRwbTJfc3VibWl0X2NvbW1hbmQgKGNvbnN0IFRQTUlfU1RfQ09NTUFORF9UQUdfdCB0YWcs
Cj4gPiAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciAqb3V0KQo+
ID4gIHsKPiA+ICAgIFRQTV9SQ190IGVycjsKPiA+ICsgIGdydWJfc2l6ZV90IG9mZnNldCA9IG91
dC0+b2Zmc2V0Owo+ID4gICAgaW50IHJldHJ5X2NudCA9IDA7Cj4gPgo+ID4gICAgLyogQ2F0Y2gg
VFBNX1JDX1JFVFJZIGFuZCBzZW5kIHRoZSBjb21tYW5kIGFnYWluICovCj4gU2luY2Ugd2UgYWx3
YXlzIG5lZWQgYSBjbGVhbiBvdXRwdXQgYnVmZmVyLCBtYXliZSB3ZSBjYW4gY2FsbAo+ICdncnVi
X3RwbTJfYnVmZmVyX2luaXQob3V0KScgcmlnaHQgYmVmb3JlICd0cG0yX3N1Ym1pdF9jb21tYW5k
X3JlYWwoKScKPiB0byBtYWtlIHN1cmUgdGhlIG91dHB1dCBidWZmZXIgaXMgYWx3YXlzIGluaXRp
YWxpemVkLiBCZXNpZGVzLCB3aXRoIHRoaXMKPiBjaGFuZ2UsIHdlIGNhbiByZW1vdmUgYWxsICdn
cnViX3RwbTJfYnVmZmVyX2luaXQgKCZvdXQpJyBpbiB0aGUgVFBNMgo+IGNvbW1hbmQgZnVuY3Rp
b25zLgoKSXQgd291bGQgYmUgbmljZSBpZiBHYXJ5J3MgY29tbWVudCBpcyB0YWtlbiBpbnRvIGFj
Y291bnQgdG9vLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
