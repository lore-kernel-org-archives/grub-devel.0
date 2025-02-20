Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 358A9C021B3
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 16:44:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tl9eA-0002fu-Bq; Thu, 20 Feb 2025 11:43:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl9e8-0002fL-7k
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:43:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl9e5-0004W3-V4
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:43:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48438 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2230174AblBTQn1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Feb 2025 17:43:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Feb 2025 17:43:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Petr =?utf-8?B?xZhlaMOhaw==?= <rehak@adaptech.cz>
Cc: grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
Message-ID: <20250220164326.pih3ybjkatn57eud@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
 <893cf5b1-f6fa-441a-938b-7d0a191b2a66@adaptech.cz>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <893cf5b1-f6fa-441a-938b-7d0a191b2a66@adaptech.cz>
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

SGkgUGV0ciwKCk9uIFdlZCwgRmViIDE5LCAyMDI1IGF0IDA5OjE1OjUwQU0gKzAxMDAsIFBldHIg
xZhlaMOhayB3cm90ZToKPiBIZWxsbywKPgo+IHdoeSBpcyB0aGVyZSBhIGxvY2tkb3duIGZvciB0
aGUgTlRGUyBmaWxlIHN5c3RlbSwgcGxlYXNlPyBJcyBpdCB2dWxuZXJhYmxlCj4gYXMgd2VsbCB3
aGVuIG5vIENWRSBleGlzdHMgZm9yIGl0PyBXZSBhcmUgZGV2ZWxvcGVycyBvZiBjb21wdXRlci1h
aWRlZAo+IGFzc2lzdGl2ZSB0ZWNobm9sb2d5IGZvciBibGluZCBhbmQgdmlzdWFsbHkgaW1wYWly
ZWQgV2luZG93cyB1c2VycyBhbmQgdGhpcwo+IHdpbGwgcHJldmVudCBvdXIgR1JVQiB0byBjb21t
dW5pY2F0ZSB3aXRoIFdpbmRvd3MsIHN1cHBseWluZyBuZWNlc3NhcnkKPiBpbmZvcm1hdGlvbiB0
aHJvdWdoIHRoZSBFbnZpcm9ubWVudCBCbG9jayBvbiBhIE5URlMgdm9sdW1lIHdoaWNoIGNhbiBi
ZSByZWFkCgpXaHkgY291bGQgbm90IHlvdSBzdG9yZSBlbnZpcm9ubWVudCBibG9jayBvbiBFU1A/
Cgo+IGJ5IGEgV2luZG93cyBhcHBsaWNhdGlvbi4gVGhhbmtzIGZvciBhbnkgaW5mb3JtYXRpb24u
IFNob3VsZCB0aGUgbG9ja2Rvd24KPiBmb3IgTlRGUyByZW1haW4sIGlzIGl0IGhlcmUgdG8gc3Rh
eSBpbmRlZmluaXRlbHk/CgpXZSBkaWQgYSBsb3Qgb2Ygd29yayB0byBpbXByb3ZlIHRoZSBOVEZT
IGNvZGUgYnV0IHN0aWxsIHdlIGFyZSBub3Qgc3VyZQppdCBpcyBmdWxseSBjb3JyZWN0LiBJZiBz
b21lYm9keSB3aWxsIGRvIGZ1bGwgTlRGUyBjb2RlIGFuYWx5c2lzIGFuZApwcm9wZXJseSBmaXgg
YWxsIChwb3RlbnRpYWwpIHByb2JsZW1zIHRoZW4gSSB0aGluayB3ZSBjb3VsZCBjb25zaWRlcgpy
ZW1vdmluZyB0aGlzIGZpbGVzeXN0ZW0gZnJvbSBsb2NrZG93bi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
