Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6276AC282C6
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 14:27:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpTEl-00023E-VD; Tue, 04 Mar 2025 09:27:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tpTEj-00022D-QA
 for grub-devel@gnu.org; Tue, 04 Mar 2025 09:27:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tpTEi-0005ov-DM
 for grub-devel@gnu.org; Tue, 04 Mar 2025 09:27:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40344 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198127AblCDO1F (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 4 Mar 2025 15:27:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 4 Mar 2025 15:27:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: "Zhang, Wentao" <wentao.zhang@windriver.com>
Cc: grub-devel@gnu.org
Subject: Re: GRUB Error: Couldn't Find Suitable Memory Target for 210MB
 Initramfs
Message-ID: <20250304142704.qey5urdb5p3vbfev@tomti.i.net-space.pl>
References: <26fff81d-ff92-42b6-9f06-48639cf40ef6@windriver.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <26fff81d-ff92-42b6-9f06-48639cf40ef6@windriver.com>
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

T24gTW9uLCBNYXIgMDMsIDIwMjUgYXQgMDQ6NDI6MDdQTSArMDgwMCwgWmhhbmcsIFdlbnRhbyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBIaSBHUlVCLWRldmVsIHRlYW0KPiDCoAo+IEkgZW5jb3Vu
dGVyZWQgYW4gaXNzdWUgd2l0aCBhIDIxME1CIGluaXRyYW1mcyB3aGVyZSBHUlVCIHByaW50cyB0
aGUgZm9sbG93aW5nCj4gZXJyb3I6Cj4gZXJyb3I6IGNvdWxkbid0IGZpbmQgc3VpdGFibGUgbWVt
b3J5IHRhcmdldC4KPiDCoAo+IEJlbG93IGFyZSBwYXJ0cyBvZiBteSBtZW1vcnkgbGF5b3V0Ogo+
IC4uLi4uLgo+IG1tYXAvZWZpL21tYXAuYzo2MzogRUZJIG1lbW9yeSByZWdpb24gMHhkZjZlMDAw
LTB4MTcyMzgwMDA6IDcKPiBtbWFwL2VmaS9tbWFwLmM6NjM6IEVGSSBtZW1vcnkgcmVnaW9uIDB4
MTcyMzgwMDAtMHgyMzUyNDAwMDogMQo+IC4uLi4uLgo+IG1tYXAvZWZpL21tYXAuYzo2MzogRUZJ
IG1lbW9yeSByZWdpb24gMHg1ZGU2OTAwMC0weDZmODAwMDAwOiA3Cj4gLi4uLi4uCj4gSGVyZSBh
cmUgdGhlIG1lbW9yeSBzaXplOgo+IDB4ZGY2ZTAwMC0weDE3MjM4MDAwOiAxNDYuNzkgTUIKPiAw
eDE3MjM4MDAwLTB4MjM1MjQwMDA6IDE5NC45MiBNQgo+IDB4NWRlNjkwMDAtMHg2ZjgwMDAwMDog
MjgxLjU5IE1CCj4gwqAKPiBJcyBpdCBwb3NzaWJsZSB0byBtZXJnZSB0aGUgZmlyc3QgdHdvIG1l
bW9yeSByZWdpb25zLCBhbmQgaWYgc28sIGhvdyBjYW4gdGhpcwo+IGJlIGFjaGlldmVkPwo+IEFs
dGVybmF0aXZlbHksIGhvdyBjYW4gSSBleHBhbmQgdGhlIG1lbW9yeSByZWdpb24/IE15IGdydWIg
dmVyc2lvbiBpcyAyLjA2LTEuCj4gVGhlcmUgaXMgc3VmZmljaWVudCBtZW1vcnkgaW4gdGhlIHJl
Z2lvbiAweDVkZTY5MDAwLTB4NmY4MDAwMDAsIGJ1dCB0aGUKPiBHUlVCX0xJTlVYX0lOSVRSRF9N
QVhfQUREUkVTUyBpcyBzZXQgdG8gMHgzN0ZGRkZGRi4gSSBjaGFuZ2VkIHRoZSBtYXggYWRkcmVz
cwo+IHRvCj4gMHg3RkZGRkZGRiBhbmQgc3VjY2Vzc2Z1bGx5IGJvb3RlZCB0aGUgc3lzdGVtIHVz
aW5nIHRoZSBtZW1vcnkgaW4gMHg1ZGU2OTAwMC0KPiAweDZmODAwMDAwLgo+IMKgCj4gQXJlIHRo
ZXJlIGFueSByaXNrcyBhc3NvY2lhdGVkIHdpdGggdGhpcyBtb2RpZmljYXRpb24gb24gYW4gNjQt
Yml0IG1hY2hpbmU/CgpQbGVhc2UgdXNlIEdSVUIgMi4xMi4gSXQgaGFzIG1hbnkgaW1wcm92ZW1l
bnRzIGluIG1lbW9yeSBtYW5hZ2VtZW50IGFuZApzaG91bGQgd29yayBpbiB5b3VyIGNhc2UuCgpE
YW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
