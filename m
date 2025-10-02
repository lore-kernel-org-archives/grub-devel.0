Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA58ECAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 15:56:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4LeK-0000QK-KT; Thu, 02 Oct 2025 11:55:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LeD-0000Pd-A8
 for grub-devel@gnu.org; Thu, 02 Oct 2025 11:55:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Le1-0002ok-KU
 for grub-devel@gnu.org; Thu, 02 Oct 2025 11:55:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33126 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248881AblJBPyt (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 17:54:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 17:54:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3 5/9] util/grub-editenv: wire unset_variables to
 optional fs_envblk
Message-ID: <20251002155447.tvekdhjma4lswlb2@tomti.i.net-space.pl>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-6-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002064622.154952-6-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDI6NDY6MThQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIHVwZGF0ZXMgdW5zZXRfdmFyaWFibGVz
IHNvIHRoYXQgcmVtb3ZhbHMgYXJlIGFsc28gYXBwbGllZCB0bwoKQWdhaW4gcy91bnNldF92YXJp
YWJsZXMvdW5zZXRfdmFyaWFibGVzKCkvLi4uCgo+IHRoZSBleHRlcm5hbCBlbnZpcm9ubWVudCBi
bG9jayB3aGVuIGl0IGlzIHByZXNlbnQuIFRoZSBjb2RlIG9wZW5zIHRoZQo+IGV4dGVybmFsIGJs
b2NrLCBkZWxldGVzIHRoZSBzYW1lIG5hbWVkIGtleXMgdGhlcmUsIGFuZCB0aGVuIHdyaXRlcyB0
aGUKPiBleHRlcm5hbCBibG9jayBiYWNrIHVzaW5nIGZzX2VudmJsa193cml0ZS4gVGhlIGZpbGUg
YmFzZWQgZW52YmxrIGlzCj4gc3RpbGwgdXBkYXRlZCBhbmQgd3JpdHRlbiBhcyBiZWZvcmUuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gUmV2aWV3
ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZu
aXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICB1dGlsL2dydWItZWRp
dGVudi5jIHwgMTQgKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlv
bnMoKykKPgo+IGRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVk
aXRlbnYuYwo+IGluZGV4IGVmYzZlYzVmMi4uYWQzMDg4NDc1IDEwMDY0NAo+IC0tLSBhL3V0aWwv
Z3J1Yi1lZGl0ZW52LmMKPiArKysgYi91dGlsL2dydWItZWRpdGVudi5jCj4gQEAgLTQ3NiwxOCAr
NDc2LDMyIEBAIHN0YXRpYyB2b2lkCj4gIHVuc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAqbmFt
ZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgewo+ICAgIGdydWJfZW52YmxrX3QgZW52Ymxr
Owo+ICsgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVMTDsKCnMvZW52YmxrX2ZzL2VudmJs
a19vbl9ibG9jay8/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
