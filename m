Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84EC2C83F17
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 16:52:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZuUz-0000Dr-5i; Thu, 10 Jul 2025 12:51:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uZuCS-000591-5y
 for grub-devel@gnu.org; Thu, 10 Jul 2025 12:32:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uZuCQ-0003t5-GK
 for grub-devel@gnu.org; Thu, 10 Jul 2025 12:32:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48866 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1943245AblGJQcl (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 10 Jul 2025 18:32:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 10 Jul 2025 18:32:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [RFC PATCH 0/5] Allows the usage of xen_hypervisor and
 xen_module on x86_64
Message-ID: <20250710163240.c2nm2rbxos2xgt3o@tomti.i.net-space.pl>
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250708104340.20020-1-frediano.ziglio@cloud.com>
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

T24gVHVlLCBKdWwgMDgsIDIwMjUgYXQgMTE6NDM6MzJBTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEN1cnJlbnRseSB4ZW5faHlwZXJ2aXNvciBhbmQgeGVu
X21vZHVsZSBjb21tYW5kcyBhcmUgYXZhaWxhYmxlIG9ubHkgZm9yCj4gQVJNNjQgRUZJLgo+IEZv
ciB4ODZfNjQgaWYgdGhlIFhlbiBmb3JtYXQgaXMgcG9ydGFibGUgZXhlY3V0YWJsZSB0aGVyZSdz
IG5vIHdheSB0bwo+IHBhc3MgbXVsdGlwbGUgbW9kdWxlcyAodGhlIGZlYXR1cmUgaXMgYXZhaWxh
YmxlIHVzaW5nIG11bHRpYm9vdDIgYnV0Cj4gb25seSBmb3IgRUxGIGZpbGVzKS4KPiBTbyBpbnN0
ZWFkIG9uIGFkZGluZyBuZXcgR1JVQiBjb21tYW5kcyByZXVzZSB0aGUgYWxyZWFkeSBhdmFpbGFi
bGUKPiBvbmVzLgo+IFRoZSBtb2R1bGVzIGFyZSBwYXNzZWQgdXNpbmcgTG9hZEZpbGUyIGFscmVh
ZHkgdXNlZCB0byBwYXNzIGluaXRyZAo+IHRvIExpbnV4IGtlcm5lbC4KPiBBbiBleHRlbnNpb24g
YWxsb3dzIHRvIHBhc3MgYWxzbyBrZXJuZWwgZmlsZS4KPiBUbyBwYXNzIGNvbW1hbmQgbGluZXMg
dXNlcyBMb2FkT3B0aW9ucywgRUZJIGNvZGUgYWxyZWFkeSBoYW5kbGVzCj4gcGFzc2luZyBYZW4g
YW5kIGtlcm5lbCBjb21tYW5kIGxpbmVzIHVzaW5nIExvYWRPcHRpb25zLgo+Cj4gRnJlZGlhbm8g
WmlnbGlvICg1KToKPiAgIGtlcm4vbGlzdDogQWRkIGEgZ3J1Yl9saXN0X2xlbmd0aCBmdW5jdGlv
bgo+ICAga2Vybi9saXN0OiBBZGQgYSBncnViX2xpc3RfYXBwZW5kIGZ1bmN0aW9uCj4gICBhcm02
NC94ZW46IEFsbG93cyB0byB1c2UgeGVuX2h5cGVydmlzb3IgYW5kIHhlbl9tb2R1bGUgb24geDg2
XzY0LWVmaQo+ICAgYXJtNjQveGVuOiBVc2UgTG9hZEZpbGUyIHByb3RvY29sIGZvciBYZW4gYm9v
dAo+ICAgYXJtNjQveGVuOiBBbGxvd3MgdG8gdXNlIGtlcm5lbCBjb21tYW5kIGxpbmUgZnJvbSBm
aXJzdCBtb2R1bGUKCldoZW4geW91IHNlbmQgWGVuIHBhdGNoZXMgcGxlYXNlIENDIFhlbi1kZXZl
bCBtYWlsaW5nIGxpc3QgYXMgd2VsbC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
