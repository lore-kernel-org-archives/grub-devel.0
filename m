Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE39FCA1017
	for <grub-devel@archiver.kernel.org>; Fri,  5 Sep 2025 20:33:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uud70-0007k3-TZ; Fri, 05 Sep 2025 16:32:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uud6u-0007hU-ER
 for grub-devel@gnu.org; Fri, 05 Sep 2025 16:32:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uud6l-0000C1-Qf
 for grub-devel@gnu.org; Fri, 05 Sep 2025 16:32:39 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58050 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2274924AblIEUcZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 5 Sep 2025 22:32:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 5 Sep 2025 22:32:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH 0/8] Add support for external environment block on Btrfs
Message-ID: <20250905203224.lgovonklipxkkboh@tomti.i.net-space.pl>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDI6NDU6NTZQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIHNlcmllcyBhZGRzIHN1cHBvcnQgZm9y
IHN0b3JpbmcgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sgaW4KPiBhIHJlc2VydmVkIGFyZWEg
b2YgdGhlIEJ0cmZzIGhlYWRlci4gT24gY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtcyBzdWNoCj4g
YXMgQnRyZnMsIHRoZSBub3JtYWwgZmlsZSBiYXNlZCBlbnZibGsgY2Fubm90IGJlIHVwZGF0ZWQg
c2FmZWx5IGF0Cj4gcnVudGltZSBiZWNhdXNlIGJsb2NrIGFkZHJlc3NlcyBhcmUgbm90IHN0YWJs
ZS4gVGhlIHJlc2VydmVkIGFyZWEKPiBwcm92aWRlcyBhIGZpeGVkIGxvY2F0aW9uIHRoYXQgR1JV
QiBjYW4gd3JpdGUgZGlyZWN0bHksIGFsbG93aW5nCj4gY29tbWFuZHMgc3VjaCBhcyBncnViLXJl
Ym9vdCBhbmQgc2F2ZWRlZmF1bHQgdG8gd29yayBvbiBCdHJmcyB2b2x1bWVzLgo+Cj4gVGhlIHNl
cmllcyBwcm9jZWVkcyBpbiBzbWFsbCBjaHVua3MgdG8ga2VlcCBlYWNoIGNoYW5nZSBidWlsZGFi
bGUgYW5kCj4gZWFzaWVyIHRvIHJldmlldy4gVGhlIGZpcnN0IHBhdGNoZXMgYWRkIG5ldyBkYXRh
IHN0cnVjdHVyZXMgYW5kIGhlbHBlcnMKPiBmb3IgY3JlYXRpbmcsIG9wZW5pbmcsIGFuZCB3cml0
aW5nIGFuIGVudmlyb25tZW50IGJsb2NrIGluIHRoZSByZXNlcnZlZAo+IGFyZWEuIExhdGVyIHBh
dGNoZXMgdXBkYXRlIHNldF92YXJpYWJsZXMsIHVuc2V0X3ZhcmlhYmxlcywgYW5kCj4gbGlzdF92
YXJpYWJsZXMgc28gdGhleSBjYW4gdXNlIHRoZSBleHRlcm5hbCBibG9jayB3aGVuIGl0IGlzIHBy
ZXNlbnQuIEFuCj4gZW50cnkgaXMgYWRkZWQgdG8gdGhlIEJ0cmZzIGhlYWRlciB0byByZXNlcnZl
IHNwYWNlIGF0IDI1NiBLaUIgZm9yIHRoZQo+IGVudmlyb25tZW50IGJsb2NrLiBGaW5hbGx5LCBn
cnViLmNmZyBpcyBtb2RpZmllZCBzbyB0aGF0IGxvYWRfZW52IGFuZAo+IHNhdmVfZW52IHVzZSB0
aGUgZXh0ZXJuYWwgYmxvY2sgYXV0b21hdGljYWxseSB3aGVuIGVudl9ibG9jayBpcyBkZWZpbmVk
Lgo+Cj4gTWljaGFlbCBDaGFuZyAoOCk6Cj4gICB1dGlsL2dydWItZWRpdGVudjogYWRkIGJhc2lj
IHN0cnVjdHVyZXMgYW5kIHByb2JlIGNhbGwgZm9yIGV4dGVybmFsCj4gICAgIGVudmJsawo+ICAg
dXRpbC9ncnViLWVkaXRlbnY6IGFkZCBmc19lbnZibGsgb3BlbiBoZWxwZXIKPiAgIHV0aWwvZ3J1
Yi1lZGl0ZW52OiBhZGQgZnNfZW52YmxrIHdyaXRlIGhlbHBlcgo+ICAgdXRpbC9ncnViLWVkaXRl
bnY6IHdpcmUgc2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKPiAgIHV0aWwvZ3J1
Yi1lZGl0ZW52OiB3aXJlIHVuc2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKPiAg
IHV0aWwvZ3J1Yi1lZGl0ZW52OiB3aXJlIGxpc3RfdmFyaWFibGVzIHRvIG9wdGlvbmFsIGZzX2Vu
dmJsawo+ICAgYnRyZnM6IGFkZCBlbnZpcm9ubWVudCBibG9jayB0byByZXNlcnZlZCBoZWFkZXIg
YXJlYQo+ICAgMDBfaGVhZGVyLmluOiB3aXJlIGdydWIuY2ZnIHRvIHVzZSBlbnZfYmxvY2sgd2hl
biBwcmVzZW50CgpJIGhhdmUgc3RvcHBlZCByZXZpZXdpbmcgdGhlIHNlcmllcyBhdCB0aGUgcGF0
Y2ggIzQuIFNvbWUgY29kZSByZXF1aXJlcwpjbGFyaWZpY2F0aW9uLiBBZGRpdGlvbmFsbHksIHBs
ZWFzZSBhZGQgYSBkZXNjcmlwdGlvbiBvZiB0aGUgbmV3IGZlYXR1cmUKdG8gdGhlIEdSVUIgZG9j
dW1lbnRhdGlvbi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
