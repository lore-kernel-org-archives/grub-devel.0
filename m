Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3CCB5C52D7C
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 14:57:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdsx2-0002Rk-He; Tue, 13 Aug 2024 10:56:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sdsx0-0002RR-Ja
 for grub-devel@gnu.org; Tue, 13 Aug 2024 10:56:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sdswz-0001Cu-0r
 for grub-devel@gnu.org; Tue, 13 Aug 2024 10:56:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57482 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2238569AbkHMO4h (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Aug 2024 16:56:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Aug 2024 16:56:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>,
	Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] bli: Fix crash in get_part_uuid
Message-ID: <20240813145636.sb6bxytyxdnnozf5@tomti.i.net-space.pl>
References: <20240717064646.12849-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240717064646.12849-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBKdWwgMTcsIDIwMjQgYXQgMDI6NDY6NDZQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgZ2V0X3BhcnRfdXVpZCgpIGZ1bmN0aW9uIG1hZGUg
YW4gYXNzdW1wdGlvbiB0aGF0IHRoZSB0YXJnZXQgZ3J1Ygo+IGRldmljZSBpcyBhIHBhcnRpdGlv
biBkZXZpY2UgYW5kIGFjY2Vzc2VkIGRldmljZS0+ZGlzay0+cGFydGl0aW9uCj4gd2l0aG91dCBj
aGVja2luZyBmb3IgTlVMTC4gVGhlcmUgYXJlIGZvdXIgc2l0dWF0aW9ucyB3aGVyZSB0aGlzCj4g
YXNzdW1wdGlvbiBpcyBwcm9ibGVtYXRpYzoKPgo+IDEuIFRoZSBkZXZpY2UgaXMgYSBuZXQgZGV2
aWNlIGluc3RlYWQgb2YgYSBkaXNrLgo+IDIuIFRoZSBkZXZpY2UgaXMgYW4gYWJzdHJhY3Rpb24g
ZGV2aWNlLCBsaWtlIExWTSwgUkFJRCwgb3IgQ1JZUFRPLCB3aGljaAo+ICAgIGlzIG1vc3RseSBs
b2dpY2FsICJkaXNrIiAoKGx2bWlkLzxVVUlEPikgYW5kIHNvIG9uKS4KPiAzLiBGaXJtd2FyZSBS
QUlEIG1heSBwcmVzZW50IHRoZSBFU1AgdG8gZ3J1YiBhcyBhbiBFRkkgZGlzayAoaGQwKSBkZXZp
Y2UKPiAgICBpZiBpdCBpcyBjb250YWluZWQgd2l0aGluIGEgTGludXggc29mdHdhcmUgUkFJRC4K
PiA0LiBXaGVuIGJvb3RpbmcgZnJvbSBhIGNkcm9tLCB0aGUgRVNQIGlzIGEgdmZhdCBpbWFnZSBp
bmRleGVkIGJ5IHRoZSBFbAo+ICAgIFRvcml0byBib290IGNhdGFsb2cuIFRoZSBib290IGRldmlj
ZSBpcyBzZXQgdG8gKGNkMCksIGNvcnJlc3BvbmRpbmcKPiAgICB0byB0aGUgY2Ryb20gaW1hZ2Ug
bW91bnRlZCBhcyBhbiBpc285NjYwIGZpbGVzeXN0ZW0uCj4KPiBBcyBhIHJlc3VsdCwgZ2V0X3Bh
cnRfdXVpZCgpIGNvdWxkIGxlYWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UKPiBhbmQg
dHJpZ2dlciBhIHN5bmNocm9ub3VzIGV4Y2VwdGlvbiBkdXJpbmcgYm9vdCBpZiB0aGUgRVNQIGZh
bGxzIGludG8KPiBvbmUgb2YgdGhlc2UgY2F0ZWdvcmllcy4gVGhpcyBwYXRjaCBmaXhlcyB0aGUg
cHJvYmxlbSBieSBhZGRpbmcgdGhlCj4gbmVjZXNzYXJ5IGNoZWNrcyB0byBoYW5kbGUgY2FzZXMg
d2hlcmUgdGhlIEVTUCBpcyBub3QgYSBwYXJ0aXRpb24KPiBkZXZpY2UuCj4KPiBBZGRpdGlvbmFs
bHksIHRvIGF2b2lkIGRpc3J1cHRpbmcgdGhlIGJvb3QgcHJvY2VzcywgdGhpcyBwYXRjaCByZWxh
eGVzCj4gdGhlIHNldmVyaXR5IG9mIHRoZSBlcnJvcnMgaW4gdGhpcyBjb250ZXh0IHRvIG5vbi1j
cml0aWNhbC4gRXJyb3JzIHdpbGwKPiBiZSBsb2dnZWQsIGJ1dCB0aGV5IHdpbGwgbm90IHByZXZl
bnQgdGhlIGJvb3QgcHJvY2VzcyBmcm9tIGNvbnRpbnVpbmcuCj4KPiBGaXhlczogZTBmYTdkYzg0
IChibGk6IEFkZCBhIG1vZHVsZSBmb3IgdGhlIEJvb3QgTG9hZGVyIEludGVyZmFjZSkKPiBTaWdu
ZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gUmV2aWV3ZWQtQnk6
IE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
