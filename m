Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 383FFC52D7B
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 14:00:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sds3i-0008IE-JU; Tue, 13 Aug 2024 09:59:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sds3h-0008Hv-1W
 for grub-devel@gnu.org; Tue, 13 Aug 2024 09:59:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sds3f-0008W0-KC
 for grub-devel@gnu.org; Tue, 13 Aug 2024 09:59:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57296 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2093232AbkHMN71 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Aug 2024 15:59:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Aug 2024 15:59:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.co
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
Message-ID: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
References: <20240724164845.21470-1-scdbackup@gmx.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240724164845.21470-1-scdbackup@gmx.net>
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

T24gV2VkLCBKdWwgMjQsIDIwMjQgYXQgMDY6NDg6NDVQTSArMDIwMCwgVGhvbWFzIFNjaG1pdHQg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gSWYgbm90IFRNUERJUiBpcyBzZXQgYnkgdGhlIHVzZXIg
dGhlbiB0aGUgdGVzdCBncnViX2NtZF9jcnlwdG9tb3VudAo+IGNyZWF0ZXMgYWJvdXQgMjAgZGly
ZWN0b3JpZXMgbmFtZWQgKkxVS1MqX3Rlc3QqIGluIHRoZSByb290IGRpcmVjdG9yeQo+IGFuZCBs
ZWF2ZXMgdGhlbSB0aGVyZSB3aGVuIHRoZSB0ZXN0IGVuZHMuCj4KPiBJbml0aWFsaXplIGluIHRo
ZSB0ZXN0IHNjcmlwdCB0aGUgdmFyaWFibGUgVE1QRElSIHRvIC90bXAgaWYgaXQgaXMgbm90Cj4g
c2V0IG9yIGlmIGl0IHNldCB0byBlbXB0eSB0ZXh0LiBUbyBiZSBjb25zaXN0ZW50IHdpdGggdGhl
IHVzYWdlIG9mCj4gJHtUTVBESVI6LS90bXB9IGluIHRoZSBzY3JpcHQsIHVzZSAke1RNUERJUjo9
L3RtcH0gbm90ICR7VE1QRElSPS90bXB9Lgo+Cj4gRnVydGhlciBkZWxldGUgZWFjaCBjcmVhdGVk
IGRpcmVjdG9yeSBhcyBzb29uIGFzIHRoZSBjb21tYW5kIG9mIGl0cwo+IHRlc3QgY2FzZSBpcyBm
aW5pc2hlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IFRob21hcyBTY2htaXR0IDxzY2RiYWNrdXBAZ214
Lm5ldD4KPiAtLS0KPiAgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gfCAxMSArKysrKysr
KysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBh
L3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIGIvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91
bnQuaW4KPiBpbmRleCBmNGQ4ZjM1NDcuLjY5NmU2MWU5NiAxMDA2NDQKPiAtLS0gYS90ZXN0cy9n
cnViX2NtZF9jcnlwdG9tb3VudC5pbgo+ICsrKyBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50
LmluCj4gQEAgLTQ0LDEyICs0NCwyMyBAQCBfdGVzdGNhc2UoKSB7Cj4gICAgICBsb2NhbCBvdXRw
dXQKPiAgICAgIHNoaWZ0IDIKPgo+ICsgICAgIyBVc2UgdGhlIGVudmlyb25tZW50IHZhcmlhYmxl
IFRNUERJUiwgZmFsbGluZyBiYWNrIHRvIC90bXAuIFRoaXMgYWxsb3dzCj4gKyAgICAjIHVzZXJz
IHRvIHNwZWNpZnkgYSBkaWZmZXJlbnQgdGVtcG9yYXJ5IGRpcmVjdG9yeSwgZm9yIGV4YW1wbGUs
IGlmIHRoZWlyCj4gKyAgICAjIC90bXAgaXMgZmlsbGVkIHVwIG9yIHRvbyBzbWFsbC4KPiArICAg
ICMgU29tZSBvdGhlciBHUlVCIHRlc3RzIHVzZSB0aGlzIGdlc3R1cmUgd2l0aCAiPSIgcmF0aGVy
IHRoYW4gIjo9Ii4KPiArICAgICMgQnV0IGluIHN5bmMgd2l0aCB0aGUgbWFueSBvY2N1cmVuY2Vz
IG9mICR7VE1QRElSOi0vdG1wfSwgdGhpcyB0ZXN0IHVzZXMKPiArICAgICMgIjo9IiB0byBmaWxs
IGVtcHR5IFRNUERJUiB3aXRoICIvdG1wIiwgcmVnYXJkbGVzcyB3aGV0aGVyIFRNUERJUiB3YXMK
PiArICAgICMgc2V0IHRvIGVtcHR5IG9yIHdhcyBub3Qgc2V0IGF0IGFsbC4KPiArICAgIDogJHtU
TVBESVI6PS90bXB9Cj4gKwo+ICAgICAgIyBDcmVhdGUgYSBzdWJkaXIgaW4gVE1QRElSIGZvciBl
YWNoIHRlc3RjYXNlCj4gICAgICBfVE1QRElSPSRUTVBESVIKPiAgICAgIFRNUERJUj0kVE1QRElS
L2BlY2hvIC1uICIkKGRhdGUgKyVzKS4kTE9HUFJFRklYIiB8IHNlZCAtZSAncyxbIC9dLF8sZycg
LWUgJ3MsOiQsLGcnYAo+ICAgICAgbWtkaXIgLXAgIiRUTVBESVIiCj4KPiAgICAgIG91dHB1dD1g
IiRAIiAyPiYxYCB8fCByZXM9JD8KPiArCj4gKyAgICBybWRpciAiJFRNUERJUiIKCnMvcm1kaXIv
cm0gLXJmLz8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
