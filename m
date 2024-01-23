Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49953C47DDB
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 14:43:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSHzR-0005FT-Qv; Tue, 23 Jan 2024 09:43:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSHzP-0005Do-JQ
 for grub-devel@gnu.org; Tue, 23 Jan 2024 09:42:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSHzO-0004HB-2J
 for grub-devel@gnu.org; Tue, 23 Jan 2024 09:42:59 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53608 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212198AbkAWOmw (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Jan 2024 15:42:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Jan 2024 15:42:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/3] osdep/unix/getroot.c: Clean up redundant code
Message-ID: <20240123144245.sagyh5gwtmdy6ct7@tomti.i.net-space.pl>
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
 <20240120025251.967183-3-alec.r.brown@oracle.com>
 <CAAfJHtr7XAVWkOkYF0DG+EWm1qEHbdhw8UXzjdmA8Z9Dm1REnA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAfJHtr7XAVWkOkYF0DG+EWm1qEHbdhw8UXzjdmA8Z9Dm1REnA@mail.gmail.com>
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

TWF0ZSwKCk5leHQgdGltZSBwbGVhc2UgcmVzcG9uZCB0byBhbGwgcGVvcGxlL2FkZHJlc3NlcyBp
biB0aGUgb3JpZ2luYWwKZW1haWwuLi4KCk9uIE1vbiwgSmFuIDIyLCAyMDI0IGF0IDAyOjA5OjM4
UE0gKzAwMDAsIE1hdGUgS3Vrcmkgd3JvdGU6Cj4gRGVhciBBbGVjLCBhbmQgZ3J1Yi1kZXZlbCwK
Pgo+IEkgaGF2ZW4ndCBjaGVja2VkIHRoZSBzcGVjaWZpYyBjb2RlIGluIHF1ZXN0aW9uLCBidXQg
ZG8gd2UgcmVhbGx5IHdhbnQKPiB0byBiZSByZW1vdmluZyBzdWNoIG51bGwtYXNzaWdubWVudHM/
IChUaGlua2luZyBhYm91dCBtdWx0aXBsZSBwYXRjaGVzCj4gZXhhY3RseSBsaWtlIHRoaXMpLgo+
Cj4gSW4gY29ycmVjdCBjb2RlLCB0aGV5IGFyZSBvZiBjb3Vyc2UgcmVkdW5kYW50IGJ5IGRlZmlu
aXRpb24sIGhvd2V2ZXIKPiB0aGVpciBpbnRlbmRlZCBwdXJwb3NlIGlzIHRoYXQgaWYgdGhlIGNv
ZGUgaGFwcGVucyB0byBiZSBpbmNvcnJlY3QsCj4gdGhleSB0dXJuIHVzZS1hZnRlci1mcmVlIGJ1
Z3MgaW50byB6ZXJvIHBhZ2UgYWNjZXNzZXMuCj4KPiBTaW5jZSBzdGF0aWMgYW5hbHlzaXMgb2Yg
YSBsYW5ndWFnZSBsaWtlIEMgaXMgaW5oZXJlbnRseSBjb25zZXJ2YXRpdmUsCj4gaXQgaXMgZW50
aXJlbHkgcG9zc2libGUgdGhhdCBpdCBpcyBkZXRlY3RpbmcgdGhlIHJlZHVuZGFudCBhc3NpZ25t
ZW50LAo+IGJ1dCBub3QgdGhlIHVzZSBhZnRlciBmcmVlIGl0IHdvdWxkIGhhdmUgcHJldmVudGVk
LgoKV2Uga25vdyB0aGUgQ292ZXJpdHkgbWFrZXMgbWlzdGFrZXMuIFNvLCB3ZSBjYXJlZnVsbHkg
Y2hlY2sgaXRzIHJlcG9ydHMuClRoZXNlIG9uZXMgYXJlIG5vdCBleGNlcHRpb25zLiBIZXJlIHRo
ZSBDb3Zlcml0eSBpcyBjb3JyZWN0IGFuZCBpdCBpcwpzYWZlIHRvIHJlbW92ZSByZWR1bmRhbnQg
Y29kZS4gSSBleHBlY3Qgc29tZWJvZHkgd2FzIGNoYW5naW5nIHRoZSBjb2RlCmF0IHNvbWUgcG9p
bnQgYW5kIGZvcmdvdCB0byBkcm9wIHN1cnBsdXMgYXNzaWdubWVudHMuCgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
