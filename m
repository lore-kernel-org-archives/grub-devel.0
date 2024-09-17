Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C1F0CAC593
	for <grub-devel@archiver.kernel.org>; Tue, 17 Sep 2024 18:27:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqcua-0006Vw-H3; Tue, 17 Sep 2024 14:26:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1sqcuU-0006HZ-RL
 for grub-devel@gnu.org; Tue, 17 Sep 2024 14:26:47 -0400
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1sqcuS-0004CY-V1
 for grub-devel@gnu.org; Tue, 17 Sep 2024 14:26:46 -0400
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1sqcuN-0008Mi-G6
 for grub-devel@gnu.org; Tue, 17 Sep 2024 20:26:39 +0200
Message-ID: <8c091501-8a30-4488-9d54-94274c9bf476@plouf.fr.eu.org>
Date: Tue, 17 Sep 2024 20:26:36 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] util/grub.d/30_os-prober.in: Fix
 GRUB_OS_PROBER_SKIP_LIST for non-EFI
To: grub-devel@gnu.org
References: <E1s4kTu-00036R-EL@zenith>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <E1s4kTu-00036R-EL@zenith>
Received-SPF: pass client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMDgvMDUvMjAyNCBhdCAwMTowMywgUGFzY2FsIEhhbWJvdXJnIHdyb3RlOgo+IEdSVUIgZG9j
dW1lbnRhdGlvbiBzdGF0ZXM6Cj4gCj4g4oCYR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNU4oCZCj4g
ICAgTGlzdCBvZiBzcGFjZS1zZXBhcmF0ZWQgRlMgVVVJRHMgb2YgZmlsZXN5c3RlbXMgdG8gYmUg
aWdub3JlZCBmcm9tCj4gICAgb3MtcHJvYmVyIG91dHB1dC4gRm9yIGVmaSBjaGFpbmxvYWRlcnMg
aXTigJlzIDxVVUlEPkA8RUZJIEZJTEU+Cj4gCj4gQnV0IHRoZSBhY3R1YWwgYmVoYXZpb3VyIGRv
ZXMgbm90IG1hdGNoIHRoaXMgZGVzY3JpcHRpb24uCj4gCj4gICAgR1JVQl9PU19QUk9CRVJfU0tJ
UF9MSVNUPSI8VVVJRD4iCj4gCj4gZG9lcyBub3RoaW5nLiBJbiBvcmRlciB0byBza2lwIG5vbi1F
RkkgYm9vdGxvYWRlcnMsIHlvdSBtdXN0IHNldAo+IAo+ICAgIEdSVUJfT1NfUFJPQkVSX1NLSVBf
TElTVD0iPFVVSUQ+QDxERVZJQ0U+Igo+IAo+IHdoaWNoIGlzIGJvdGggYWJzdXJkICg8VVVJRD4g
YW5kIDxERVZJQ0U+IGFyZSByZWR1bmRhbnQpIGFuZCB3cm9uZwo+ICg8REVWSUNFPiBzdWNoIGFz
IC9kZXYvc2QqIG1heSBub3QgYmUgcGVyc2lzdGVudCBhY3Jvc3MgYm9vdHMpLgo+IAo+IEFsc28s
IGFueSBub24td29yZCBjaGFyYWN0ZXIgaXMgYWNjZXB0ZWQgYXMgYSBzZXBhcmF0b3IsIGluY2x1
ZGluZwo+ICctJyBhbmQgJ0AnIHdoaWNoIG1heSBiZSBwcmVzZW50IGluIFVVSURzLiBUaGlzIGNh
biBjYXVzZSBmYWxzZQo+IHBvc2l0aXZlcyBiZWNhdXNlIG9mIHBhcnRpYWwgVVVJRCBtYXRjaC4K
PiAKPiBUaGlzIHBhdGNoIGZpeGVzIHRoZXNlIGZsYXdzIHdoaWxlIHJldGFpbmluZyBzb21lIGJh
Y2t3YXJkCj4gY29tcGF0aWJpbGl0eSB3aXRoIHByZXZpb3VzIGJlaGF2aW91ciB3aGljaCBtYXkg
YmUgZXhwZWN0ZWQgYnkKPiBleGlzdGluZyBzZXR1cHM6Cj4gLSBhbHNvIGFjY2VwdCA8VVVJRD5A
L2Rldi8qICh3aXRoIHdhcm5pbmcpIGZvciBub24tRUZJIGJvb3Rsb2FkZXJzCj4gLSBhbHNvIGFj
Y2VwdCBjb21tYSBhbmQgc2VtaWNvbG9uIGFzIHNlcGFyYXRvcgo+IAo+IEZpeGVzOiA1NWU3MDZj
OSAoQWRkIEdSVUJfT1NfUFJPQkVSX1NLSVBfTElTVCB0byBzZWxlY3RpdmVseSBza2lwcGluZyBz
eXN0ZW1zKQoKR2VudGxlIHBpbmcuClBsZWFzZSBhZHZpc2UgaWYgYW55dGhpbmcgaXMgd3Jvbmcg
d2l0aCB0aGlzIHBhdGNoLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
