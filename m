Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77273CD1296
	for <grub-devel@archiver.kernel.org>; Thu,  4 Apr 2024 21:04:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rsUFX-0002xW-0q; Thu, 04 Apr 2024 17:03:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rsUFV-0002wV-Er
 for grub-devel@gnu.org; Thu, 04 Apr 2024 17:03:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rsUFU-0000C7-0B
 for grub-devel@gnu.org; Thu, 04 Apr 2024 17:03:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40754 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78702AbkDDVDs (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 4 Apr 2024 23:03:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 4 Apr 2024 23:03:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Subject: Re: [PATCH v9 00/22] Automatic Disk Unlock with TPM2
Message-ID: <20240404210347.3nkirokhvosuass3@tomti.i.net-space.pl>
References: <20240205073955.1171-1-glin@suse.com>
 <ZcUyc/8Wvy/3axiE@tomti.i.net-space.pl>
 <20240307085905.4y4pazm2obwjugui@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240307085905.4y4pazm2obwjugui@GaryLaptop>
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

T24gVGh1LCBNYXIgMDcsIDIwMjQgYXQgMDQ6NTk6MDVQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gT24gVGh1LCBGZWIgMDgsIDIwMjQgYXQgMDg6NTg6NDNQTSArMDEw
MCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gSGV5LAo+ID4KPiAtLTg8LS0KPiA+Cj4gPiBBbmQg
SSBoYXZlIGF0dGFjaGVkIHRoZSBDb3Zlcml0eSByZXBvcnQuIEFsbCBpc3N1ZXMgcmVwb3J0ZWQg
dGhlcmUgaGF2ZQo+ID4gdG8gYmUgZml4ZWQuIElmIHlvdSBjYW5ub3QgZml4IGFuIGlzc3VlIHlv
dSBoYXZlIHRvIGV4cGxhaW4gd2h5IHlvdQo+ID4gY2Fubm90IGRvIHRoYXQgYW5kIHdoYXQgaXMg
cG90ZW50aWFsIGltcGFjdCBvbiB0aGUgY29kZSBzdGFiaWxpdHksCj4gPiBzZWN1cml0eSwgZXRj
Lgo+ID4KPiBJIGhhdmUgd2VudCB0aHJvdWdoIGFsbCB0aGUgY292ZXJpdHkgaXNzdWVzLiBUaGVy
ZSBhcmUgNiBpc3N1ZXMgaW4gdGhlCj4gVFBNMiBzdGFjayBhbmQgdGhlIHV0aWxpdHk6CgpbLi4u
XQoKQW55IHByb2dyZXNzIG9uIHRoaXM/IFlvdSBhcmUgYmxvY2tpbmcgYW5vdGhlciBwYXRjaCBz
ZXQgd2hpY2ggZGVwZW5kcwpvbiBzb21lIGNvZGUgd2hpY2ggeW91IGludHJvZHVjZS4gSWYgdGhl
cmUgaXMgbm8gcHJvZ3Jlc3MgaGVyZSBJIHdpbGwKYXNrIGFuIGF1dGhvciBvZiB0aGUgb3RoZXIg
cGF0Y2ggc2V0IHRvIHJlc3VtZSB0aGUgd29yayBhbmQgcXVldWUgeW91cgpwYXRjaCBzZXQgYXMg
YSBzZWNvbmQgb25lIHRvIG1lcmdlLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
