Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A67AEEAA56
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 16:48:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgpV1-0002IG-1u; Thu, 14 Sep 2023 12:47:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgpUw-0002HS-OS
 for grub-devel@gnu.org; Thu, 14 Sep 2023 12:47:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgpUt-0003AT-DJ
 for grub-devel@gnu.org; Thu, 14 Sep 2023 12:47:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35774 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2194308AbjINQrO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Sep 2023 18:47:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Sep 2023 18:47:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 dimitri.ledkov@canonical.com
Subject: Re: [PATCH 0/4] EFI envblk
Message-ID: <20230914164713.4vme66qzcufcvpul@tomti.i.net-space.pl>
References: <cover.1690405064.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1690405064.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gV2VkLCBKdWwgMjYsIDIwMjMgYXQgMDM6NTk6NThQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhpcyBwYXRjaCBzZXJpZXMgKGZvciBtZSkgd2FzIG1vdGl2YXRlZCBieSB0aGUg
ImdkYjogQWRkIG1vcmUgc3VwcG9ydCBmb3IKPiBkZWJ1Z2dpbmcgb24gRUZJIHBsYXRmb3JtcyIg
cGF0Y2ggc2VyaWVzLCB3aGljaCBhbGxvd2VkIHByaW50aW5nIGluIGVhcmx5Cj4gRUZJIGluaXQg
b2YgdGhlIEdEQiBjb21tYW5kIGZvciBwcm9wZXJseSBsb2FkaW5nIHN5bWJvbHMuIFRoYXQgYXBw
cm9hY2ggb2YKPiBoYXZpbmcgdGhlIGZ1bmN0aW9uYWxpdHkgYmUgaW5jbHVkZWQgYXQgY29tcGls
ZSB0aW1lIHdhcyB1bHRpbWF0ZWx5Cj4gcmVqZWN0ZWQuIER1cmluZyB0aGUgZGlzY3Vzc2lvbiBv
ZiB0aGF0IHNlcmllcywgUm9iYmllIHN1Z2dlc3RlZFsxXSB1c2luZwo+IHBhdGNoZXMgYnkgUGV0
ZXIgYW5kIGluIHRoZSBSZWRoYXQgZG93bnN0cmVhbSByZXBvIHdoaWNoIHVzZXMgYW4gRUZJCj4g
dmFyaWFibGUgdG8gc3RvcmUgYSBHUlVCIGVudiBibG9jay4gVXNpbmcgdGhpcywgYSB1c2VyIGNv
dWxkIHN0b3JlIGEKPiB2YXJpYWJsZSBpbiB0aGUgZW52IGJsb2NrIHN0b3JlZCBpbiB0aGUgRUZJ
IHZhcmlhYmxlIGFuZCB0aGVuIGhhdmUgR1JVQgo+IGxvYWQgdGhhdCBlbnYgYmxvY2sgaW4gZWFy
bHkgaW5pdCBhcyBhIHdheSB0byBlbmFibGUgdGhlIHByaW50aW5nIG9mIHRoZQo+IEdEQiBjb21t
YW5kLgo+Cj4gSSd2ZSB0YWtlbiB0aGUgb3JpZ2luYWwgcGF0Y2hlcyBieSBQZXRlciwgbWFkZSBt
b3JlIHN1aXRhYmxlIGZvciBpbmNsdWRpbmcKPiBpbiBHUlVCLCBmaXhlZCBzb21lIGJ1Z3MsIGFu
ZCBhZGRlZCBhIG1pbm9yIGZlYXR1cmUuIFRoZSBmaXJzdCBwYXRjaCwgYWRkcwo+IGVudiBibG9j
ayBsb2FkaW5nIGluIGVhcmx5IEVGSSBpbml0IGZyb20gdGhlIEdSVUJfRU5WIEVGSSB2YXJpYWJs
ZS4gVGhlCj4gc2Vjb25kIHBhdGNoIGlzIGluY2x1ZGVkIHRvIHByb3ZpZGUgdG9vbHMgZm9yIEdS
VUIgdG8gc2V0IHRoaXMgRUZJIGVudgo+IGJsb2NrIGl0c2VsZiwgYXMgb3Bwb3NlZCB0byBuZWVk
aW5nIHRvIHVzZSB0aGUgbWV0aG9kIHN1Z2dlc3RlZCBieQo+IFJvYmJpZVsxXSwgd2hpY2ggcmVx
dWlyZXMgR05VL0xpbnV4IGFuZCB0aGUgdXNlci1zcGFjZSBncnViMi1lZGl0ZW52Cj4gdXRpbGl0
eS4gT2YgY291cnNlLCBpZiBHUlVCIGlzIGNyYXNoaW5nIGJlZm9yZSBvbmUgY2FuIHJ1biB0aGUK
PiBlZmktZXhwb3J0LWVudiBjb21tYW5kLCB0aGVuIG90aGVyIHdheXMgb2YgY3JlYXRpbmcgYW5k
IHNldHRpbmcgdGhlIEVGSQo+IGVudmJsayB2YXJpYWJsZSBhcmUgbmVjZXNzYXJ5LiBUaGUgdGhp
cmQgcGF0Y2ggYWRkcyBhIHRlc3Qgd2hpY2ggY2hlY2tzIHRoZQo+IHVzYWJpbGl0eSBvZiB0aGUg
Y29tbWFuZHMgYW5kIHRoZSBlYXJseSBpbml0IGxvYWRpbmcuIEFuZCB0aGUgbGFzdCBwYXRjaCwK
PiB3aGljaHZtb3RpdmF0ZWQgdGhpcyBzZXJpZXMsIHByaW50cyB0aGUgR0RCIGNvbW1hbmQgc3Ry
aW5nIGlmIHRoZSBHUlVCCj4gdmFyaWFibGUgbmFtZWQgImVuYWJsZV9lYXJseWluaXRfZ2RiaW5m
byIgaXMgcHJlc2VudCBhbmQgaXMgc2V0IHRvICIxIiwgYWZ0ZXIKPiB0aGUgZW52IGJsb2NrIGlz
IGxvYWRlZCBmcm9tIHRoZSBHUlVCX0VOViBFRkkgdmFyaWFibGUuIFdlIG1pZ2h0IHdhbnQgYQo+
IGRpZmZlcmVudCBuYW1lIGZvciB0aGUgR1JVQiB2YXJpYWJsZSwgSSBkb24ndCByZWFsbHkgaGF2
ZSBhIHByZWZlcmVuY2UuCgpJIGFtIHRvcm4gYXBhcnQuIE9uIG9uZSBoYW5kIGl0IGlzIG5pY2Ug
ZmVhdHVyZS4gT24gdGhlIG90aGVyIGhhbmQKaXQgcmVxdWlyZXMgYSBsb3Qgb2YgY2hhbmdlcy4g
U28sIEkgd291bGQgcHJlZmVyIHRvIGRlZmVyIG1lcmdpbmcgdGhpcwp0aGluZyBhZnRlciB0aGUg
cmVsZWFzZS4gVW50aWwgeW91IGNvbnZpbmNlIG1lIEkgc2hvdWxkIGRvIG90aGVyd2lzZS4uLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
