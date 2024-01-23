Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24465C47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 16:58:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSK6A-0006ax-04; Tue, 23 Jan 2024 11:58:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSK68-0006ae-5R
 for grub-devel@gnu.org; Tue, 23 Jan 2024 11:58:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSK66-0005uO-Ds
 for grub-devel@gnu.org; Tue, 23 Jan 2024 11:58:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54556 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2216771AbkAWQ56 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Jan 2024 17:57:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Jan 2024 17:57:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: State of Argon2 support
Message-ID: <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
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

T24gVGh1LCBKYW4gMDQsIDIwMjQgYXQgMTA6NDk6MDZBTSAtMDUwMCwgTmlrb2xhb3MgQ2hhdHpp
a29uc3RhbnRpbm91IHdyb3RlOgo+IE9uIE1vbiwgSmFuIDEsIDIwMjQgYXQgMjo0OOKAr1BNIFBh
dHJpY2sgU3RlaW5oYXJkdCA8cHNAcGtzLmltPiB3cm90ZToKPiA+IE9uIEZyaSwgRGVjIDIyLCAy
MDIzIGF0IDA5OjQzOjM1UE0gLTA2MDAsIE9za2FyaSBQaXJob25lbiB3cm90ZToKPiA+ID4gT24g
RnJpLCBEZWMgMjIsIDIwMjMgYXQgMTI6Mjk6MjIgLTA1MDAsIE5pa29sYW9zIENoYXR6aWtvbnN0
YW50aW5vdSB3cm90ZToKPiA+ID4gPiAyLiBsaWJnY3J5cHQgZG9lcyBub3QgaGF2ZSBzdXBwb3J0
IGZvciBBcmdvbjIuIFBvc3NpYmxlIHNvbHV0aW9uIGlzIHRvCj4gPiA+ID4gdXNlIHRoZSByZWZl
cmVuY2UgaW1wbGVtZW50YXRpb24sIGxpY2Vuc2VkIHVuZGVyIENDMC4gVGhpcyBpcyBicmluZ2lu
Zwo+ID4gPiA+IHVwIGlzc3VlcyAodGhhdCBJIGRvbid0IGZ1bGx5IHVuZGVyc3RhbmQpLCB3b3Vs
ZCBiZSBwcmVmZXJhYmxlIGlmIHRoZQo+ID4gPiA+IGF1dGhvcnMgcmVsZWFzZWQgdW5kZXIgR1BM
djMuIEhhcyB0aGVyZSBiZWVuIGEgZm9sbG93LXVwIG9uIHRoaXM/Cj4gPiA+ID4gPGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIwLTAzL21zZzAwMTcwLmh0
bWw+Cj4gPiA+ID4KPiA+ID4KPiA+ID4gTGliZ2NyeXB0IHN1cHBvcnRzIEFyZ29uMiBhcyBvZiAx
LjEwIChNYXJjaCAyMDIyKS4gVGhlIHZlcnNpb24gb2YKPiA+ID4gbGliZ2NyeXB0IHRoYXQgaXMg
YnVuZGxlZCB3aXRoIEdSVUIgaXMgb2xkZXIgdGhhbiB0aGF0Lgo+ID4KPiA+IEluZGVlZC4gVGhl
cmUgYXJlIHR3byBkaWZmZXJlbnQgd2F5cyB0byBpbXBsZW1lbnQgQXJnb24yIHN1cHBvcnQgaW4K
PiA+IEdSVUI6Cj4gPgo+ID4gICAtIFVzZSB0aGUgcmVmZXJlbmNlIGltcGxlbWVudGF0aW9uIG9m
IEFyZ29uMi4KPiA+Cj4gPiAgIC0gVXBkYXRlIGxpYmdjcnlwdCB0byBhIG5ld2VyIHZlcnNpb24u
Cj4gPgo+ID4gUHJvYmxlbSBpcyB0aGF0IHVwZ3JhZGluZyB0aGUgYnVuZGxlZCBsaWJnY3J5cHQg
bGlicmFyeSBpcyBub3QgdHJpdmlhbAo+ID4gYXQgYWxsLiBJJ3ZlIHRyaWVkIG11bHRpcGxlIHRp
bWVzLCBhbmQgZXZlcnkgc2luZ2xlIHRpbWUgSSBxdWlja2x5IGdhdmUKPiA+IHVwLiBUaGVyZSdz
IHNpbXBseSB0b28gbWFueSB0aGluZ3MgdGhhdCBoYXZlIGNoYW5nZWQsIGFuZCBHUlVCIGRvZXMg
aGF2ZQo+ID4gcXVpdGUgYSBsb3Qgb2YgcGF0Y2hlcyBvbiB0b3Agb2YgdGhlIGN1cnJlbnQgYnVu
ZGxlZCB2ZXJzaW9uIG9mIHRoZQo+ID4gbGlicmFyeS4gUmVnYXJkbGVzcyBvZiB0aGF0IGl0IHdv
dWxkIGJlIHRoZSByaWdodCB0aGluZyB0byBkbywgYmVjYXVzZQo+ID4gaW4gdGhlIGxvbmcgcnVu
IHdlIGRvIHdhbnQgYW4gdXAtdG8tZGF0ZSB2ZXJzaW9uIG9mIGxpYmdyY3lwdCByZWdhcmRsZXNz
Cj4gPiBvZiBBcmdvbjIgc3VwcG9ydCBhbnl3YXkuCj4KPiBUaGF0IGlzIGludGVyZXN0aW5nISBN
YXliZSBJIGNhbiBnaXZlIGl0IGEgdHJ5Lgo+Cj4gSXQgc2VlbXMgdG8gbWUgdGhhdCBteSBnYW1l
IHBsYW4gaXMgdG8gZmluZCB0aGUgdHdvIHZlcnNpb25zIG9mCj4gbGliZ2NyeXB0IChvbGQgYW5k
IG5ldykgYW5kIHJlYWQgdGhlIE5FV1MgZmlsZSBjYXJlZnVsbHkgZm9yIGhvdyB0bwo+IG1pZ3Jh
dGUuCgpJZiB5b3UgbWFuYWdlIHRvIGRvIHRoYXQgaXQgd291bGQgYmUgcGVyZmVjdC4uLgoKSWYg
eW91IGhhdmUgYW55IHF1ZXN0aW9ucyBvciBuZWVkIGhlbHAgZHJvcCBtZSBhIGxpbmUuCgpEYW5p
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
