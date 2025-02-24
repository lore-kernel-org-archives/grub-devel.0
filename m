Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D07FC021BB
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 14:43:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmZfc-0007bj-Fb; Mon, 24 Feb 2025 09:42:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmZfa-0007bA-30
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:42:54 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmZfY-0007Cl-Om
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:42:53 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57802 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2243416AblBXOmu (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 15:42:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 15:42:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Christian Hesse <list@eworm.de>, Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] fs/ext2: Rework out-of-bounds read for inline and
 external extents
Message-ID: <20250224144249.hjzi2yo6hzal6jcm@tomti.i.net-space.pl>
References: <20250221010613.1179224-1-mchang@suse.com>
 <20250221100254.03f2e337@leda.eworm.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250221100254.03f2e337@leda.eworm.net>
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

T24gRnJpLCBGZWIgMjEsIDIwMjUgYXQgMTA6MDI6NTRBTSArMDEwMCwgQ2hyaXN0aWFuIEhlc3Nl
IHdyb3RlOgo+IE1pY2hhZWwgQ2hhbmcgdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9y
Zz4gb24gRnJpLCAyMDI1LzAyLzIxIDA5OjA2Ogo+ID4gUHJldmlvdXNseSwgdGhlIG51bWJlciBv
ZiBleHRlbnQgZW50cmllcyB3YXMgbm90IHByb3Blcmx5IGNhcHBlZCBiYXNlZAo+ID4gb24gdGhl
IGFjdHVhbCBhdmFpbGFibGUgc3BhY2UuIFRoaXMgY291bGQgbGVhZCB0byBpbnN1ZmZpY2llbnQg
cmVhZHMgZm9yCj4gPiBleHRlcm5hbCBleHRlbnRzLCBzaW5jZSB0aGUgY29tcHV0YXRpb24gd2Fz
IGJhc2VkIHNvbGVseSBvbiB0aGUgaW5saW5lCj4gPiBleHRlbnQgbGF5b3V0Lgo+ID4KPiA+IElu
IHRoaXMgcGF0Y2gsIHdoZW4gcHJvY2Vzc2luZyB0aGUgZXh0ZW50IGhlYWRlciwgd2UgZGV0ZXJt
aW5lIHdoZXRoZXIKPiA+IHRoZSBoZWFkZXIgaXMgc3RvcmVkIGlubGluZSAoaS5lLiwgYXQgaW5v
ZGUtPmJsb2Nrcy5kaXJfYmxvY2tzKSBvciBpbiBhbgo+ID4gZXh0ZXJuYWwgZXh0ZW50IGJsb2Nr
LiBXZSB0aGVuIGNsYW1wIHRoZSBudW1iZXIgb2YgZW50cmllcyBhY2NvcmRpbmdseQo+ID4gKHVz
aW5nIG1heF9pbmxpbmVfZXh0IGZvciBpbmxpbmUgZXh0ZW50cyBhbmQgbWF4X2V4dGVybmFsX2V4
dCBmb3IKPiA+IGV4dGVybmFsIGV4dGVudCBibG9ja3MpLgo+ID4KPiA+IFRoaXMgY2hhbmdlIGVu
c3VyZXMgdGhhdCBvbmx5IHRoZSB2YWxpZCBudW1iZXIgb2YgZXh0ZW50IGVudHJpZXMgaXMKPiA+
IHByb2Nlc3NlZCwgcHJldmVudGluZyBvdXQtb2YtYm91bmQgcmVhZHMgYW5kIHBvdGVudGlhbCBm
aWxlc3lzdGVtCj4gPiBjb3JydXB0aW9uLgo+ID4KPiA+IEZpeGVzOiA3ZTJmNzUwZjBhIChmcy9l
eHQyOiBGaXggb3V0LW9mLWJvdW5kcyByZWFkIGZvciBpbmxpbmUgZXh0ZW50cykKPiA+Cj4gPiBT
aWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4KPiBUZXN0ZWQg
YW5kIGl0IGZpeGVzIHJlYWRpbmcgZnJvbSBsb29wYmFjayBkaXNrIG9uIGV4dDQgZm9yIG1lLiBU
aGFua3MhCj4KPiBUZXN0ZWQtYnk6IENocmlzdGlhbiBIZXNzZSA8bWFpbEBld29ybS5kZT4KClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
