Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 833AACCD199
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 18:41:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9SuU-0000X5-HZ; Thu, 16 Oct 2025 14:41:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v9SuS-0000Ws-UU
 for grub-devel@gnu.org; Thu, 16 Oct 2025 14:41:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v9SuQ-0001eH-DW
 for grub-devel@gnu.org; Thu, 16 Oct 2025 14:41:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48662 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2223213AblJPSlB (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Oct 2025 20:41:01 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Oct 2025 20:40:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leo Sandoval <lsandova@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] memtools: add lsmemregions command
Message-ID: <20251016184057.c4r27dzd7odwnbd3@tomti.i.net-space.pl>
References: <20250926230448.572629-1-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250926230448.572629-1-lsandova@redhat.com>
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

T24gRnJpLCBTZXAgMjYsIDIwMjUgYXQgMDU6MDQ6NDhQTSAtMDYwMCwgTGVvIFNhbmRvdmFsIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IFByaW50cyBtZW1vcnkgcmVnaW9ucyBnZW5lcmFsIGluZm9y
bWF0aW9uIGluY2x1ZGluZyBzaXplLCBudW1iZXIgb2YKPiBibG9ja3MsIHRvdGFsIGZyZWUgYW5k
IHRvdGFsIGFsbG9jYXRlZCBtZW1vcnkgcGVyIHJlZ2lvbi4gVGhlIHJlYXNvbgo+IGJlaGluZCBp
cyB0byBoYXZlIGEgdG9vbCB0aGF0IHNob3dzIGdlbmVyYWwgaW5mb3JtYXRpb24gYWJvdXQgcmVn
aW9ucwo+IGFuZCBob3cgZnJhZ21lbnRlZCB0aGUgbWVtb3J5IGlzIGF0IHNvbWUgcGFydGljdWxh
ciB0aW1lLgo+Cj4gQmVsb3cgaXMgYW4gZXhhbXBsZSBzaG93aW5nIGhvdyB0aGlzIHRvb2wgYmVm
b3JlIGFuZCBhZnRlciBtZW1vcnkKPiBzdHJlc3MuCj4KPiAgICAgZ3J1Yj4gbHNtZW1yZWdpb25z
Cj4KPiAgICAgUmVnaW9uIDB4NzhmNmUwMDAgKHNpemUgMzM1NTQzNjggYmxvY2tzIDEwNDg1NzQg
ZnJlZSAyNzMyNTQ3MiBhbGxvYyA2MjMyNzY4KQo+Cj4gICAgID4gc3RyZXNzX2JpZ19hbGxvY2F0
aW9ucwo+ICAgICAuLi4KPgo+ICAgICBncnViPiBsc21lbXJlZ2lvbnMKPgo+ICAgICBSZWdpb24g
MHg3YWY4ZTAwMCAoc2l6ZSA0MDMyIGJsb2NrcyAxMjYgZnJlZSAyNzIwIGFsbG9jIDEzMTIpCj4g
ICAgIFJlZ2lvbiAweDgwYzAwMCAoc2l6ZSA4MTg1NiBibG9ja3MgMjU1OCBmcmVlIDgxODU2IGFs
bG9jIDApCj4gICAgIFJlZ2lvbiAweDdkMTY1MDAwIChzaXplIDE2Nzg3MiBibG9ja3MgNTI0NiBm
cmVlIDE2Nzg3MiBhbGxvYyAwKQo+ICAgICBSZWdpb24gMHg3ZDBiZjAwMCAoc2l6ZSA2NTUyOTYg
YmxvY2tzIDIwNDc4IGZyZWUgNjU1Mjk2IGFsbG9jIDApCj4gICAgIFJlZ2lvbiAweDdlZTAwMDAw
IChzaXplIDEzMzExMzYgYmxvY2tzIDQxNTk4IGZyZWUgMTMzMTEzNiBhbGxvYyAwKQo+ICAgICBS
ZWdpb24gMHgxMDAwMDAgKHNpemUgNzM4NTAyNCBibG9ja3MgMjMwNzgyIGZyZWUgNzM4NTAyNCBh
bGxvYyAwKQo+ICAgICBSZWdpb24gMHg3YWY5NTAwMCAoc2l6ZSAyNTM4Mjg0OCBibG9ja3MgNzkz
MjE0IGZyZWUgMjUzODI4NDggYWxsb2MgMCkKPiAgICAgUmVnaW9uIDB4MTc4MDAwMCAoc2l6ZSAy
MDM4MzU3OTUyIGJsb2NrcyA2MzY5ODY4NiBmcmVlIDIwNzc1MTc1MzYgYWxsb2MgNTQ0NTU2OCkK
Pgo+IFNpZ25lZC1vZmYtYnk6IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
