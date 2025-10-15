Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B9DACCD194
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 15:08:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9361-0000ge-DJ; Wed, 15 Oct 2025 11:07:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v935y-0000aj-0K
 for grub-devel@gnu.org; Wed, 15 Oct 2025 11:07:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v935q-00029i-CQ
 for grub-devel@gnu.org; Wed, 15 Oct 2025 11:07:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46102 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1042154AblJOPHC (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Oct 2025 17:07:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Oct 2025 17:07:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v8] efi: new 'connectefi' command
Message-ID: <20251015150701.tonzum6ud3nicvjf@tomti.i.net-space.pl>
References: <20250902115650.416186-1-rmetrich@redhat.com>
 <20250904170943.gvgc4dkpum6sz5cq@tomti.i.net-space.pl>
 <b0a9d406-3d44-4d5f-85b5-13b64cc27f82@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b0a9d406-3d44-4d5f-85b5-13b64cc27f82@redhat.com>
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

T24gVHVlLCBTZXAgMDksIDIwMjUgYXQgMDE6MTI6NTRQTSArMDIwMCwgUmVuYXVkIE3DqXRyaWNo
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEhpIERhbmllbCwKPgo+IFRoYW5rIHlvdSBmb3IgdGhl
IGV4dGVuc2l2ZSByZXZpZXcuCj4KPiBJIGFja25vd2xlZGdlIGFsbCB5b3VyIHBvaW50cy4KPgo+
IFRoZSBvbmx5IHJlbWFpbmluZyBpc3N1ZSBJwqAgaGF2ZSBpcyB3aXRoIGdydWJfZWZpZGlza19y
ZWVudW1lcmF0ZV9kaXNrcygpCj4gZm9yIHdoaWNoIHlvdSBzdGF0ZSBpdCdzIG5vdCBuZWVkZWQg
dG8gZXhwb3J0IHRoZSBzeW1ib2wuCj4KPiBJZiBJIHJlbW92ZSB0aGUgZXhwb3J0LCB0aGVuIGNv
bXBpbGF0aW9uIGZhaWxzLCBidXQgSSBkb24ndCB1bmRlcnN0YW5kCj4gZXhhY3RseSB3aHksIEkg
YmVsaWV2ZSBpdCdzIGR1ZSB0byBoYXZpbmcgImNvbm5lY3RlZmkiIGNvbW1hbmQgYmUgYSBtb2R1
bGUsCj4gd2hpY2ggdGVuZHMgdG8gY29uZmlybSBleHBvcnRpbmcgdGhlIHN5bWJvbCBpcyByZXF1
aXJlZC4KPgo+IGdydWJfZWZpZGlza19yZWVudW1lcmF0ZV9kaXNrcygpIGlzIGRlZmluZWQgaW4g
Z3J1Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2suYzoKPgo+IDM5OSB2b2lkCj4gNDAwIGdydWJfZWZp
ZGlza19yZWVudW1lcmF0ZV9kaXNrcyAodm9pZCkKPiA0MDEgewo+IDQwMsKgwqAgZnJlZV9kZXZp
Y2VzIChmZF9kZXZpY2VzKTsKPiA0MDPCoMKgIGZyZWVfZGV2aWNlcyAoaGRfZGV2aWNlcyk7Cj4g
NDA0wqDCoCBmcmVlX2RldmljZXMgKGNkX2RldmljZXMpOwo+IDQwNcKgwqAgZmRfZGV2aWNlcyA9
IE5VTEw7Cj4gNDA2wqDCoCBoZF9kZXZpY2VzID0gTlVMTDsKPiA0MDfCoMKgIGNkX2RldmljZXMg
PSBOVUxMOwo+IDQwOAo+IDQwOcKgwqAgZW51bWVyYXRlX2Rpc2tzICgpOwo+IDQxMCB9Cj4KPiBJ
dCdzIGRlY2xhcmVkIGluIGluY2x1ZGUvZ3J1Yi9lZmkvZGlzay5oOgo+Cj4gwqAzMyB2b2lkIGdy
dWJfZWZpZGlza19yZWVudW1lcmF0ZV9kaXNrcyAodm9pZCk7Cj4KPiBXaXRoIHRoaXMgKGhlbmNl
IHdpdGhvdXQgRVhQT1JUX0ZVTkMpLCBJIGdldCB0aGUgZm9sbG93aW5nIGNvbXBpbGF0aW9uCj4g
ZXJyb3I6Cj4KPiBjYXQgc3ltaW5mby5sc3QgfCBzb3J0IHwgZ2F3ayAtZiAuL2dlbm1vZGRlcC5h
d2sgPiBtb2RkZXAubHN0IHx8IChybSAtZgo+IG1vZGRlcC5sc3Q7IGV4aXQgMSkKPiBncnViX2Vm
aWRpc2tfcmVlbnVtZXJhdGVfZGlza3MgaW4gY29ubmVjdGVmaSBpcyBub3QgZGVmaW5lZAo+IG1h
a2VbM106ICoqKiBbTWFrZWZpbGU6NTM3MzU6IG1vZGRlcC5sc3RdIEVycm9yIDEKCkkgaGF2ZSBq
dXN0IHJlYWxpemVkIHRoZSBncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jIGlzIGJ1aWxkIGlu
dG8gdGhlIGtlcm5lbC4KU28sIHRoZSBFWFBPUlRfRlVOQygpIGlzIHJlcXVpcmVkLiBTb3JyeSBm
b3IgY29uZnVzaW9uLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
