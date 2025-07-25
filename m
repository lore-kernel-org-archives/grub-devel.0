Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CACBC87FCE
	for <grub-devel@archiver.kernel.org>; Fri, 25 Jul 2025 12:44:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufHm4-0001Vm-BI; Fri, 25 Jul 2025 08:43:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ufHlw-0001Pe-BZ
 for grub-devel@gnu.org; Fri, 25 Jul 2025 08:43:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ufHlu-0005QT-Em
 for grub-devel@gnu.org; Fri, 25 Jul 2025 08:43:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55506 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2270814AblGYMnb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 25 Jul 2025 14:43:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 25 Jul 2025 14:43:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Aaron Rainbolt <arraybolt3@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [RESEND PATCH v3 0/1] kern/xen: Add Xen command line parsing
Message-ID: <20250725124330.dbefpj3v5vopddcc@tomti.i.net-space.pl>
References: <20250721184225.0fdd5913@kf-m2g5>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250721184225.0fdd5913@kf-m2g5>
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

SGV5LAoKSSB3aWxsIHJldmlldyB0aGlzIHBhdGNoIHNldCB3aGVuIHlvdSBDQyBYZW4tZGV2ZWwg
TUwuIEkgaGF2ZSBhc2tlZAphYm91dCB0aGlzIGxhc3QgdGltZS4uLgoKRGFuaWVsCgpPbiBNb24s
IEp1bCAyMSwgMjAyNSBhdCAwNjo0MjoyNVBNIC0wNTAwLCBBYXJvbiBSYWluYm9sdCB3cm90ZToK
PiBUaGUgcHVycG9zZSBvZiB0aGlzIHBhdGNoIGlzIHRvIGFsbG93IHRoZSBYZW4gaHlwZXJ2aXNv
ciB0byBwYXNzIGV4dHJhCj4gZGF0YSB0byBHUlVCIGluIHRoZSBmb3JtIG9mIGEga2VybmVsIGNv
bW1hbmQgbGluZSwgYWxsb3dpbmcgdGhlIGhvc3QgdG8KPiBjdXN0b21pemUgdGhlIGJvb3QgcHJv
Y2VzcyBvZiB0aGUgZ3Vlc3QuIFRoZSBjb21tYW5kIGxpbmUgZnJvbSBYZW4gaXMKPiBwYXJzZWQs
IGFuZCBhbnkgdmFyaWFibGVzIHdpdGhpbiB0aGF0IHN0YXJ0IHdpdGggdGhlIHN0cmluZwo+IGB4
ZW5fZ3J1Yl9lbnZfYCBhcmUgZXhwb3NlZCBhcyBlbnZpcm9ubWVudCB2YXJpYWJsZXMuIFRoZSBn
cnViLmNmZwo+IHNjcmlwdCBjYW4gdGhlbiB1c2UgdGhvc2UgZW52aXJvbm1lbnQgdmFyaWFibGVz
IGFzIGl0IHNlZXMgZml0Lgo+Cj4gVGhlIG1haW4gcmVhc29uIGZvciBkb2luZyB0aGlzIGlzIHRv
IGFsbG93IGltcGxlbWVudGluZyBib290IG1vZGVzIGluCj4gUXViZXMgT1Mgd2hpbGUgYWxzbyB1
c2luZyBpbi1WTSBrZXJuZWxzLiBGb3IgbW9yZSBjb250ZXh0IG9uIFF1YmVzIGJvb3QKPiBtb2Rl
cywgc2VlIFsxXS4gSW4gb3JkZXIgZm9yIHRoaXMgdG8gd29yayB3aXRoIGluLVZNIGtlcm5lbHMs
IGl0IGlzCj4gbmVjZXNzYXJ5IGZvciBkb20wIHRvIHBhc3Mga2VybmVsIHBhcmFtZXRlcnMgdG8g
dGhlIGd1ZXN0IHdpdGhvdXQKPiBtb2RpZnlpbmcgdGhlIGd1ZXN0J3MgZ3J1Yi5jZmcgbWFudWFs
bHkuIFRoaXMgcGF0Y2ggYWxsb3dzIHRoaXMgdG8gYmUKPiBkb25lLCBieSBhbGxvd2luZyBkb20w
IHRvIHBhc3Mga2VybmVsIHBhcmFtZXRlcnMgdG8gR1JVQiwgd2hpY2ggdGhlbgo+IHByb3ZpZGVz
IHRoZW0gdG8gZ3J1Yi5jZmcgYXMgYW4gZW52aXJvbm1lbnQgdmFyaWFibGUuIFRoZSBncnViLmNm
Zwo+IHNjcmlwdCB3aXRoaW4gdGhlIFZNIGNhbiB0aGVuIGFwcGVuZCB0aG9zZSB2YXJpYWJsZXMg
dG8gdGhlIGtlcm5lbAo+IGNvbW1hbmQgbGluZS4KPgo+IFRoZSBwYXRjaCdzIGNvZGUgaXMgdW5j
aGFuZ2VkIGZyb20gdGhlIGxhc3QgdGltZSBJIHNlbnQgaXQgWzJdLCBJJ3ZlCj4gc2ltcGx5IHJl
YmFzZWQgaXQgb24gdG9wIG9mIHRoZSBsYXRlc3QgY29tbWl0IGF0IHRoZSB0aW1lIG9mIHRoaXMK
PiB3cml0aW5nICgwZTM2Nzc5KS4gSSBoYXZlIG5vdCBydW4gaXQgdGhyb3VnaCB0aGUgZnVsbCB0
ZXN0IHN1aXRlIHVzZWQKPiBwcmV2aW91c2x5LCBidXQgSSBoYXZlIGVuc3VyZWQgdGhhdCBib3Ro
IFBWIGFuZCBQVkggYm9vdGxvYWRlcnMgYnVpbGQKPiBzdWNjZXNzZnVsbHkgYW5kIGNhbiBib290
IGFuIEFyY2ggTGludXggdmlydHVhbCBtYWNoaW5lIG9uIGFuIEFyY2gKPiBMaW51eCBob3N0LgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
