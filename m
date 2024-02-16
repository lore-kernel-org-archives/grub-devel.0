Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D5C8C48260
	for <grub-devel@archiver.kernel.org>; Fri, 16 Feb 2024 21:40:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rb5vx-00057n-EK; Fri, 16 Feb 2024 16:39:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1rb5vu-00057O-Tx
 for grub-devel@gnu.org; Fri, 16 Feb 2024 16:39:46 -0500
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1rb5vt-0002vS-Kc
 for grub-devel@gnu.org; Fri, 16 Feb 2024 16:39:46 -0500
Received: from feynman.vault24.org (unknown [76.20.183.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id E029B607B;
 Fri, 16 Feb 2024 16:39:43 -0500 (EST)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id AFC7F302DCA2; Fri, 16 Feb 2024 16:39:42 -0500 (EST)
Date: Fri, 16 Feb 2024 16:39:42 -0500
From: Jon DeVree <nuxi@vault24.org>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
Message-ID: <Zc_WHpsWnBaEZERt@feynman.vault24.org>
Mail-Followup-To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20240211153457.31786-2-nuxi@vault24.org>
 <CAEaD8JMYiXaPMHvpArVszf8+1=-ckDBQGk2ZqUiKJ+NXsULHyQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMYiXaPMHvpArVszf8+1=-ckDBQGk2ZqUiKJ+NXsULHyQ@mail.gmail.com>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

T24gVGh1LCBGZWIgMTUsIDIwMjQgYXQgMjA6MzM6MTMgKzAzMDAsIFZsYWRpbWlyICdwaGNvZGVy
JyBTZXJiaW5lbmtvIHdyb3RlOgo+IElzIHRoZSBwb2ludGVyIGd1YXJhbnRlZWQgdG8gYmUgYWxp
Z25lZD8gSWYgbm90IHlvdSBoYXZlIHRvIHVzZSB1bmFsaWduZWQKPiBhY2Nlc3MuCgpJIGRvbid0
IGtub3cgd2hhdCBhbGlnbm1lbnQgZ3VhcmFudGVlcyBncnViX21hbGxvYygpIG1ha2VzLiBBcyBs
b25nIGFzCnRoZXkgYXJlIGNsb3NlIHRvIHdoYXQgdGhlIHJlZ3VsYXIgQyBtYWxsb2MoKSBndWFy
YW50ZWVzIHRoZW4gaXQgc2hvdWxkCmJlIGZpbmUuCgo+IEFueSByZWFzb24gbm90IHRvIGNoZWNr
IGl0IGFnYWluc3QgY29ycmVjdCBtYWdpYyBhbmQgbm90IGp1c3QKPiB6ZXJvLW91dD8KCkkgZm91
bmQgYXQgbGVhc3QgNCBkaWZmZXJlbnQgbWFnaWMgbnVtYmVycyBpbiB0aGUgWEZTIGRvY3VtZW50
YXRpb24gYW5kCkkgd2Fzbid0IHN1cmUgaWYgdGhlcmUgd2VyZSBhbnkgbW9yZS4KCi0tIApKb24K
RG9nZSBXcmFuZ2xlcgpYKDcpOiBBIHByb2dyYW0gZm9yIG1hbmFnaW5nIHRlcm1pbmFsIHdpbmRv
d3MuIFNlZSBhbHNvIHNjcmVlbigxKSBhbmQgdG11eCgxKS4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
