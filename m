Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52CD7CF34B0
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 15:32:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swNo6-0004EZ-BF; Thu, 03 Oct 2024 11:31:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swNo4-0004EQ-MW
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:31:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swNo3-0004LM-8C
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:31:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48842 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2222793AbkJCPbw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Oct 2024 17:31:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Oct 2024 17:31:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix screen coud be filled with leftover artifacts
Message-ID: <20241003153150.syjjkfwbc6if5hos@tomti.i.net-space.pl>
References: <20241003072308.21934-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241003072308.21934-1-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDMsIDIwMjQgYXQgMDM6MjM6MDhQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBIHJlZ3Jlc3Npb24gaW4gZ3J1YiAyLjEyIGNhdXNlcyB0
aGUgZ3J1YiBzY3JlZW4gdG8gYmVjb21lIGNsdXR0ZXJlZAo+IHdpdGggYXJ0aWZhY3RzIGZyb20g
dGhlIHByZXZpb3VzIHNjcmVlbiwgd2hldGhlciBpdCdzIHRoZSBVRUZJIHBvc3QgdWksCj4gVUVG
SSBzaGVsbCwgb3IgYW55IGdyYXBoaWNhbCBVSSBydW5uaW5nIGJlZm9yZSBncnViLiB0aGlzIGlz
c3VlIG9jY3Vycwo+IGluIHNpdHVhdGlvbnMgbGlrZSBib290aW5nIGdydWIgZnJvbSB0aGUgVUVG
SSBzaGVsbCBhbmQgZ29pbmcgc3RyYWlnaHQKPiB0byB0aGUgcmVzY3VlIG9yIGNvbW1hbmQgc2hl
bGwsIGNhdXNpbmcgdmlzdWFsIGRpc2NvbWZvcnQuCj4KPiBUaGUgcmVncmVzc2lvbiB3YXMgaW50
cm9kdWNlZCBieSBjb21taXQgMmQ3YzNhYmQ4IChlZmkvY29uc29sZTogRG8gbm90Cj4gc2V0IHRl
eHQtbW9kZSB1bnRpbCBpdCBpcyBhY3R1YWxseSBuZWVkZWQpLiBUbyBhZGRyZXNzIHRoZSBzY3Jl
ZW4KPiBmbGlja2VyaW5nIGlzc3VlLCB0aGlzIGNvbW1pdCBzdXBwcmVzc2VzIHRoZSB0ZXh0LW1v
ZGUgc2V0dGluZyB1bnRpbCB0aGUKPiBmaXJzdCBvdXRwdXQgaXMgcmVxdWVzdGVkLiBCZWZvcmUg
dGV4dC1tb2RlIGlzIHNldCwgYW55IGF0dGVtcHQgdG8gY2xlYXIKPiB0aGUgc2NyZWVuIGhhcyBu
byBlZmZlY3QuIFRoaXMgaW5hY3RpdmUgcGVyaW9kIHJlbmRlcnMgdGhlIGNsZWFyIHNjcmVlbgo+
IGluZWZmZWN0aXZlIGluIGVhcmx5IGJvb3Qgc3RhZ2VzLCBwb3RlbnRpYWxseSBsZWF2aW5nIGxl
ZnRvdmVyIGFydGlmYWN0cwo+IHRoYXQgd2lsbCBjbHV0dGVyIHRoZSBncnViIGNvbnNvbGUgZGlz
cGxheSwgYXMgdGhlcmUgaXMgbm8gZ3VhcmFudGVlCj4gdGhlcmUgd2lsbCBhbHdheXMgYmUgYSBj
bGVhciBzY3JlZW4gYWZ0ZXIgdGhlIGZpcnN0IG91dHB1dC4KPgo+IFRoZSBpc3N1ZSBpcyBmaXhl
ZCBieSBlbnN1cmluZyBncnViX2NvbnNvbGVfY2xzKCkgdG8gd29yayB0aHJvdWdoIGxhenkKPiBt
b2RlLXNldHRpbmcsIHdoaWxlIGFsc28gYXZvaWRpbmcgc2NyZWVuIGNsZWFyaW5nIGZvciB0aGUg
aGlkZGVuIG1lbnUsCj4gd2hpY2ggdGhlIGZsaWNrZXItZnJlZSBwYXRjaCBhaW1zIHRvIGltcHJv
dmUuCj4KPiBGaXhlczogMmQ3YzNhYmQ4IChlZmkvY29uc29sZTogRG8gbm90IHNldCB0ZXh0LW1v
ZGUgdW50aWwgd2UgYWN0dWFsbHkgbmVlZCBpdCkKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENo
YW5nIDxtY2hhbmdAc3VzZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
