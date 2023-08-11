Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA975C0015E
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 16:14:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUUmK-0006G9-MR; Fri, 11 Aug 2023 12:14:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUm5-000630-Av
 for grub-devel@gnu.org; Fri, 11 Aug 2023 12:14:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUm0-00029N-VC
 for grub-devel@gnu.org; Fri, 11 Aug 2023 12:14:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44360 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2197656AbjHKQN6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Aug 2023 18:13:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Aug 2023 18:13:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>, osteffen@redhat.com
Cc: grub-devel@gnu.org
Subject: Re: bli module inclusion gives me just black screen on real hardware
Message-ID: <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGksCgpTb3JyeSBmb3IgbGF0ZSByZXBseSBidXQgSSB3YXMgb24gdmFjYXRpb24uLi4KCk9uIFR1
ZSwgSnVsIDE4LCAyMDIzIGF0IDAyOjM0OjA4UE0gKzAyMDAsIFRvYmlhcyBQb3dhbG93c2tpIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IEhpLAo+Cj4gSSB0cmllZCB0byBhZGQgdGhlIGJsaSBtb2R1
bGUgdG8gbXkgc3RhbmRhbG9uZSBncnViIGZvciBteSBwcm9qZWN0LiBJbiBxZW11Cj4gdGVzdGlu
ZyBhbGwgaXMgZmluZSwgaWYgdHJ5aW5nIHRvIGJvb3QgaXQgb24gcmVhbCBoYXJkd2FyZSBnaXZl
cyBtZSBqdXN0IGEKPiBibGFuayBzY3JlZW4gYW5kIGdhbWUgb3Zlci4KPgo+IFVzZWQgZ3J1YiB2
ZXJzaW9uIGlzIDIuMTJyYzEuCj4KPiBBbnkgaWRlYXM/CgpBZGRpbmcgT2xpdmVyIHdobyBpcyBv
cmlnaW5hbCBhdXRob3Igb2YgdGhpcyBtb2R1bGUuIFBsZWFzZSBhbHdheXMgQ0MKb3JpZ2luYWwg
YXV0aG9ycyBvZiB0aGUgcGF0Y2hlcyB3aGljaCBtYWtlIHJlZ3Jlc3Npb25zLgoKT2xpdmVyLCBj
b3VsZCB5b3UgaGVscCB3aXRoIHRoYXQ/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
