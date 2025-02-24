Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DBB8C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 14:17:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmZFw-0000dc-5q; Mon, 24 Feb 2025 09:16:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmZFu-0000dF-4R
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:16:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmZFs-0003wf-Mc
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:16:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57736 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2228530AblBXOQM (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 15:16:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 15:16:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Pascal Hambourg <pascal@plouf.fr.eu.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Petr =?utf-8?B?xZhlaMOhaw==?= <rehak@adaptech.cz>
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
Message-ID: <20250224141609.vrn6ra4uu7upwvvn@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
 <893cf5b1-f6fa-441a-938b-7d0a191b2a66@adaptech.cz>
 <20250220164326.pih3ybjkatn57eud@tomti.i.net-space.pl>
 <dc833bd8-8739-4989-b4d5-9a3a1c30be22@plouf.fr.eu.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <dc833bd8-8739-4989-b4d5-9a3a1c30be22@plouf.fr.eu.org>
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

T24gRnJpLCBGZWIgMjEsIDIwMjUgYXQgMTI6MjA6MzlQTSArMDEwMCwgUGFzY2FsIEhhbWJvdXJn
IHdyb3RlOgo+IE9uIDIwLzAyLzIwMjUgYXQgMTc6NDMsIERhbmllbCBLaXBlciB3cm90ZToKPiA+
IE9uIFdlZCwgRmViIDE5LCAyMDI1IGF0IDA5OjE1OjUwQU0gKzAxMDAsIFBldHIgxZhlaMOhayB3
cm90ZToKPiA+Pgo+ID4+IHdoeSBpcyB0aGVyZSBhIGxvY2tkb3duIGZvciB0aGUgTlRGUyBmaWxl
IHN5c3RlbSwgcGxlYXNlPyBJcyBpdCB2dWxuZXJhYmxlCj4gPj4gYXMgd2VsbCB3aGVuIG5vIENW
RSBleGlzdHMgZm9yIGl0PyBXZSBhcmUgZGV2ZWxvcGVycyBvZiBjb21wdXRlci1haWRlZAo+ID4+
IGFzc2lzdGl2ZSB0ZWNobm9sb2d5IGZvciBibGluZCBhbmQgdmlzdWFsbHkgaW1wYWlyZWQgV2lu
ZG93cyB1c2VycyBhbmQgdGhpcwo+ID4+IHdpbGwgcHJldmVudCBvdXIgR1JVQiB0byBjb21tdW5p
Y2F0ZSB3aXRoIFdpbmRvd3MsIHN1cHBseWluZyBuZWNlc3NhcnkKPiA+PiBpbmZvcm1hdGlvbiB0
aHJvdWdoIHRoZSBFbnZpcm9ubWVudCBCbG9jayBvbiBhIE5URlMgdm9sdW1lIHdoaWNoIGNhbiBi
ZSByZWFkCj4gPj4gYnkgYSBXaW5kb3dzIGFwcGxpY2F0aW9uLgo+ID4KPiA+IFdoeSBjb3VsZCBu
b3QgeW91IHN0b3JlIGVudmlyb25tZW50IGJsb2NrIG9uIEVTUD8KPgo+IEFzIGZhciBhcyBJIGtu
b3csIG5vcm1hbCBXaW5kb3dzIGFwcGxpY2F0aW9ucyBjYW5ub3Qgc2VlIHRoZSBFU1AuCgpNYXli
ZSBpdCBjb3VsZCBub3QgYmUgcG9zc2libGUgdXNpbmcgRGV2aWNlSUQgZGlyZWN0bHkgYnV0IHlv
dSBjYW4gbW91bnQKaXQgYW5kIGRvIHdoYXQgeW91IG5lZWQsIGUuZy46IG1vdW50dm9sIGRyaXZl
OiAvcwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
