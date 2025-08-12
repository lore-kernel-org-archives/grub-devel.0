Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 35A23CA0EC4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 11:50:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulnWQ-0000uk-Fc; Tue, 12 Aug 2025 07:50:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulnWN-0000tm-Us
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:50:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulnWI-0007tk-CS
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:50:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36838 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2272643AblHLLuT (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Aug 2025 13:50:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Aug 2025 13:50:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 12/20] appended signatures: Create db and dbx lists
Message-ID: <20250812115017.5aprxmdtr2d4w7bq@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-13-sudhakar@linux.ibm.com>
 <20250811172113.ttpkbz5pwsmlclmc@tomti.i.net-space.pl>
 <CE0E6C9D-F087-4CF7-B89B-CAC42E255F75@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CE0E6C9D-F087-4CF7-B89B-CAC42E255F75@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBBdWcgMTEsIDIwMjUgYXQgMTE6MDQ6MDNQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoYW5rIHlvdSBEYW5pZWwuCj4KPiA+IE9uIDExIEF1ZyAyMDI1LCBhdCAx
MDo1MeKAr1BNLCBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4g
T24gVHVlLCBKdWwgMjksIDIwMjUgYXQgMDg6MjE6NDhQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgoKWy4uLl0KCj4gPj4gKyAgZWxzZSBpZiAoZ3J1Yl9wa3NfdXNlX2tleXN0b3Jl
ID09IHRydWUgJiYgY2hlY2tfc2lncyA9PSB0cnVlKQo+ID4+ICsgICAgewo+ID4+ICsgICAgICBy
YyA9IGNyZWF0ZV9kYl9saXN0ICgpOwo+ID4+ICsgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9O
RSkKPiA+PiArICAgICAgICB7Cj4gPj4gKyAgICAgICAgICBmcmVlX2RiX2xpc3QgKCk7Cj4gPgo+
ID4gSSB3b3VsZCBub3QgY2FsbCBmcmVlX2RiX2xpc3QoKSBoZXJlIGJlY2F1c2UgZXZlbiBwYXJ0
aWFsbHkgcG9wdWxhdGVkCj4gPiBsaXN0IGNhbiBiZSB1c2VmdWwuIFRob3VnaCB3ZSBzaG91bGQg
YmUgc3VyZSBwYXJ0aWFsIG9yIGV2ZW4gZW1wdHkgbGlzdAo+ID4gZG9lcyBub3QgbGVhZCB0byBj
cmFzaGVzLgo+Cj4gU3VyZS4gRG8gSSBuZWVkIHRvIHVzZSBwYXJ0aWFsIG9yIGVtcHR5IGxpc3Qg
ZXZlbiBvdXQgb2YgbWVtb3J5IGNhc2U/CgpJIHdvdWxkIG5vdCB0cnkgdG8gZGlmZmVyZW50aWF0
ZSBmYWlsdXJlcyBoZXJlLiBSZWxlYXNpbmcgYSBmZXcga0Igb2YKbWVtb3J5IHdpbGwgbm90IGhl
bHAgbXVjaCBpbiBjYXNlIG9mIG91dCBvZiBtZW1vcnkgZXJyb3JzLgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
