Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 30F6EC021B3
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 16:09:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tl96p-0005vz-1W; Thu, 20 Feb 2025 11:09:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl96m-0005vb-Lm
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:09:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tl96k-0006oG-TH
 for grub-devel@gnu.org; Thu, 20 Feb 2025 11:09:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2197710AblBTQI5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Feb 2025 17:08:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Feb 2025 17:08:54 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: Scottie Shore <scottie.shore@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/6 v13] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20250220160854.zouljznjqoshhfqz@tomti.i.net-space.pl>
References: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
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

T24gU2F0LCBKYW4gMDQsIDIwMjUgYXQgMDM6MTY6NTlQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IEluIGFuIGVmZm9ydCB0byBzb2x2ZQo+IGh0dHBzOi8vYnVncy5kZWJpYW4u
b3JnL2NnaS1iaW4vYnVncmVwb3J0LmNnaT9idWc9MTA2MTE2OCBmb3IgbXlzZWxmLAo+IEkgaW1w
bGVtZW50ZWQgYmFzaWMgc3VwcG9ydCBmb3IgY2FjaGV2b2wgYW5kIGludGVncml0eSB2b2x1bWVz
IGluIExWTS4KPgo+IFRoaXMgaXMganVzdCBhbiBleHRlbnNpb24gb2YgdGhlIGNhY2hlcG9vbCBz
dXBwb3J0IHRoYXQgYWxyZWFkeQo+IGV4aXN0ZWQsIGFuZCBqdXN0IGxpa2UgdGhhdCBzdXBwb3J0
LCBJIGlnbm9yZSBhbGwgb2YgdGhlIG1ldGFkYXRhIGFuZAo+IGp1c3QgZ28gZm9yIHRoZSBkYXRh
LiBUaGlzIG9idmlvdXNseSBtZWFucyB0aGF0IHdyaXRpbmcgdG8gIndyaXRlYmFjayIKPiBjYWNo
ZXBvb2xzLCBhbmQgYW55IHJhaWRpbnRlZ3JpdHkgdm9sdW1lcyB3aWxsIGNhdXNlIGNvcnJ1cHRp
b24gYXMKPiBiZWZvcmUsIGJ1dCBhcyBncnViIG9ubHkgcmVhZHMgZmlsZXMsIEkgdGhpbmsgdGhh
dCBzaG91bGQgYmUgZmluZS4KPgo+IFdpdGhvdXQgdGhlc2UgcGF0Y2hlcywgYSBzeXN0ZW0gd2l0
aCAvYm9vdCBvbiBhIExWIGluIGEgVkcgdGhhdCBhbHNvCj4gaGFzIGNhY2hldm9sIG9yIGludGVn
cml0eSB2b2x1bWVzIHdpbGwgZmFpbCB0byBib290Lgo+Cj4gVGhlc2UgcGF0Y2hlcyBhcmUgYWxz
byBhdmFpbGFibGUgYXR0YWNoZWQgYW5kIGF0Cj4gaHR0cHM6Ly9naXRodWIuY29tL2J5dGVpdDEw
MS9ncnViMi9jb21taXRzL2dydWItbHZtaW50ZWdyaXR5Lwo+Cj4gVGhpcyBpcyBpZGVudGljYWwg
dG8gdGhlIHByZXZpb3VzIHZlcnNpb25zLCBleGNlcHQgZm9yIGNoYW5nZWQgY29tbWl0Cj4gbWVz
c2FnZXMgb24gcGF0Y2ggNS4KPgo+IFBhdHJpY2sgUGxlbmVmaXNjaCAoNik6Cj4gICBkaXNrL2x2
bTogTWFrZSBjYWNoZV9sdiBtb3JlIGdlbmVyaWMgYXMgaWdub3JlZF9mZWF0dXJlX2x2Cj4gICBk
aXNrL2x2bTogUmVtb3ZlIHVudXNlZCBjYWNoZV9wb29sCj4gICBsdm06IE1hdGNoIGFsbCBsdm0g
c2VnbWVudHMgYmVmb3JlIHZhbGlkYXRpb24KPiAgIGx2bTogQWRkIHN1cHBvcnQgZm9yIGludGVn
cml0eSBsdgo+ICAgbHZtOiBhZGQgaW5mb3JtYXRpb25hbCBtZXNzYWdlcyBpbiBlcnJvciBjYXNl
cyBvZiBpZ25vcmVkIGZlYXR1cmVzCj4gICBsdm06IEFkZCBzdXBwb3J0IGZvciBjYWNoZXZvbCBs
dgoKRm9yIGFsbCBwYXRjaGVzIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPi4uLgoKU29ycnkgaXQgdG9vayBzbyBsb25nIGJ1dCBhcyB5b3UgbWF5IGtu
b3cgSSB3YXMgYnVzeSB3aXRoIHNlY3VyaXR5IGlzc3Vlcy4uLgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
