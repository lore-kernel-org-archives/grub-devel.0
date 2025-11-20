Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FABECF8860
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 15:23:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM6VF-0002b8-6a; Thu, 20 Nov 2025 10:23:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vM6VD-0002aH-2L
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:23:19 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vM6VB-0007sQ-Nd
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:23:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40592 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999078AblKTPXP (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Nov 2025 16:23:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Nov 2025 16:23:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH] normal/cmdline: fix hist_lines state loss and grub
 calloc failure check
Message-ID: <20251120152314.ol4rhnoqlbhmrgen@tomti.i.net-space.pl>
References: <20251120081141.12904-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251120081141.12904-1-avnish@linux.ibm.com>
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

T24gVGh1LCBOb3YgMjAsIDIwMjUgYXQgMDE6NDE6NDFQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQWRkaW5nIGEgZml4IGZvciBoaXN0X2xpbmVzIG1lbW9yeSBsZWFrIGFuZCBzdGF0
ZSBsb3NzLiBJbgo+IGN1cnJlbnQgY29kZSwgd2Ugb3ZlcndyaXRlIGhpc3RfbGluZXMgYmVmb3Jl
IGNoZWNraW5nIHRoZQo+IGFsbG9jYXRpb24gcmVzdWx0LiBJZiBncnViX2NhbGxvYyBmYWlscywg
aGlzdF9saW5lcyBiZWNvbWVzIE5VTEwKPiBhbmQgd2UgbG9vc2UgdGhlIHJlZmVyZW5jZSB0byB0
aGUgcHJldmlvdXNseSBhbGxvY2F0ZWQgaGlzdF9saW5lcy4KPiBXaXRoIHRoaXMgbmV3IGNoYW5n
ZS4gT24gZmFpbHVyZSwgaGlzdF9saW5lcyByZW1haW5zIHBvaW50aW5nIHRvCj4gdGhlIG9sZCB2
YWxpZCBtZW1vcnkuIE5vIGxlYWssIG5vIHN0YXRlIGNvcnJ1cHRpb24uCj4KPiBBbG9uZyB3aXRo
IHRoaXMsIGFkZGluZyBhIGZhaWx1cmUgY2hlY2sgaW4gZ3J1Yl9jYWxsb2MoKS4gSWYKPiBncnVi
X2NhbGxvYyBmYWlscywgKGUuZy4sIGR1ZSB0byBtZW1vcnkgYWxsb2NhdGlvbiBmYWlsdXJlKSwK
PiBpdCByZXR1cm5zIE5VTEwuIFRoZW4sIHBhc3NpbmcgaGlzdF9saW5lcyAod2hpY2ggd291bGQg
YmUgTlVMTCkKPiB0byBncnViX21lbW1vdmUoKSB3aWxsIHJlc3VsdCBpbiBhIG51bGwgcG9pbnRl
ciBkZXJlZmVyZW5jZSwKPiBhbmQgY2FuIGNhdXNlIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KPgo+
IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
