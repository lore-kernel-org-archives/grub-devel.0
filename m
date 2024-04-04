Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C25B1CD1292
	for <grub-devel@archiver.kernel.org>; Thu,  4 Apr 2024 20:57:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rsU8i-0007u4-3q; Thu, 04 Apr 2024 16:56:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rsU8g-0007tg-G6
 for grub-devel@gnu.org; Thu, 04 Apr 2024 16:56:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rsU8e-00034O-Ua
 for grub-devel@gnu.org; Thu, 04 Apr 2024 16:56:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40680 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S79130AbkDDU4q (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 4 Apr 2024 22:56:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 4 Apr 2024 22:56:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: development@efficientek.com
Cc: grub-devel@gnu.org, Yifan Zhao <zhaoyifan@sjtu.edu.cn>,
 Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: Re: [PATCH v5 1/2] fs/erofs: Add support for EROFS
Message-ID: <20240404205645.sc6du5hdzlwep2xq@tomti.i.net-space.pl>
References: <20240303171558.800691-1-zhaoyifan@sjtu.edu.cn>
 <20240303171558.800691-2-zhaoyifan@sjtu.edu.cn>
 <b6203ca9-1aa2-4bb1-8770-c5b2be0d5e76@linux.alibaba.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b6203ca9-1aa2-4bb1-8770-c5b2be0d5e76@linux.alibaba.com>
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

T24gV2VkLCBNYXIgMDYsIDIwMjQgYXQgMTA6MTg6MjFBTSArMDgwMCwgR2FvIFhpYW5nIHdyb3Rl
Ogo+IE9uIDIwMjQvMy80IDAxOjE1LCBZaWZhbiBaaGFvIHdyb3RlOgo+ID4gRVJPRlMgWzFdIGlz
IGEgbGlnaHR3ZWlnaHQgcmVhZC1vbmx5IGZpbGVzeXN0ZW0gZGVzaWduZWQgZm9yIHBlcmZvcm1h
bmNlCj4gPiB3aGljaCBoYXMgYWxyZWFkeSBiZWVuIHNoaXBwZWQgaW4gbW9zdCBMaW51eCBkaXN0
cmlidXRpb25zIGFzIHdlbGwgYXMgd2lkZWx5Cj4gPiB1c2VkIGluIHNldmVyYWwgc2NlbmFyaW9z
LCBzdWNoIGFzIEFuZHJvaWQgc3lzdGVtIHBhcnRpdGlvbnMsIGNvbnRhaW5lcgo+ID4gaW1hZ2Vz
LCBhbmQgcm9vdGZzIGZvciBlbWJlZGRlZCBkZXZpY2VzLgo+ID4KPiA+IFRoaXMgcGF0Y2ggYnJp
bmdzIEVST0ZTIHVuY29tcHJlc3NlZCBzdXBwb3J0LiBOb3csIGl0J3MgcG9zc2libGUgdG8gYm9v
dAo+ID4gZGlyZWN0bHkgdGhyb3VnaCBHUlVCIHdpdGggYW4gRVJPRlMgcm9vdGZzLgo+ID4KPiA+
IEVST0ZTIGNvbXByZXNzZWQgZmlsZXMgd2lsbCBiZSBzdXBwb3J0ZWQgbGF0ZXIgc2luY2UgaXQg
aGFzIG1vcmUgd29yayB0bwo+ID4gcG9saXNoLgo+ID4KPiA+IFsxXSBodHRwczovL2Vyb2ZzLmRv
Y3Mua2VybmVsLm9yZwo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IFlpZmFuIFpoYW8gPHpoYW95aWZh
bkBzanR1LmVkdS5jbj4KPgo+IEFmdGVyIGNoZWNraW5nIHRoZSB2NC0+djUgZGlmZiwgaXQgc3Rp
bGwgbG9va3MgZ29vZCB0byBtZSwKPiBSZXZpZXdlZC1ieTogR2FvIFhpYW5nIDxoc2lhbmdrYW9A
bGludXguYWxpYmFiYS5jb20+Cj4KPiBCVFcsIEdsZW5uLCB3b3VsZCB5b3UgbWluZCB0YWtpbmcg
c29tZSB0aW1lIGNoZWNraW5nIGlmCj4gdGhpcyB2ZXJzaW9uIGxvb2tzIGdvb2QgdG8geW91PyBU
aGFua3MgYSBsb3QhCgpHbGVubiwgRG8geW91IGhhdmUgYW55IGNvbW1lbnRzIG9uIHRoaXMgdmVy
c2lvbiBvZiBFUk9GUyBwYXRjaCBzZXQ/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
