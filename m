Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76BC6C28B28
	for <grub-devel@archiver.kernel.org>; Sat, 15 Mar 2025 10:45:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ttP0Q-00005p-6k; Sat, 15 Mar 2025 06:44:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fzielcke@z-51.de>) id 1ttP0O-000058-Jt
 for grub-devel@gnu.org; Sat, 15 Mar 2025 06:44:36 -0400
Received: from daedalus.z-51.de ([2a01:4f9:c010:fcd::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fzielcke@z-51.de>) id 1ttP0M-0002bG-Q5
 for grub-devel@gnu.org; Sat, 15 Mar 2025 06:44:36 -0400
DKIM-Signature: v=1; a=ed25519-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de
 ; s=20250308ed;
 h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:To
 :From:Subject:Message-ID:Subject:Reply-To:Date;
 bh=9eUPFVf8APE+IxI437PkZPRvgculFyMIHynCFYqxNko=; t=1742035473; x=1743245073; 
 b=E9JMhD4TFzky9C4csszfKS8ZtqY5eVsHNgK1GrPqrk5oDuQkT2l5JfAgh/fHYcRMfNv0yoE9r96
 f2lSNx8NjBQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de;
 s=20250308; h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:To:
 From:Subject:Message-ID:Subject:Reply-To:Date;
 bh=9eUPFVf8APE+IxI437PkZPRvgculFyMIHynCFYqxNko=; t=1742035473; x=1743245073; 
 b=R1miwzjx7W3yz8iCCiUJzC9t+TydvfiODxjl/L0webiuP2rcXFx3jydB45cMaANEwO6k3oKCLJX
 0eVaPxM0SQ7A3bC9WFxFPtjhyzd10QYqroqNCbR/VlD7M+tAwybAXD/YiD6Wc+W+OPKCECVqfZcZa
 8Q8fZ+7+muJn1H26GFinyDn8tmeYYdYdrBHKixQpwYLD7dVinUIjU5N3zqCnLrM6Nj6cH+UEIYLzL
 swGHKLvWb1kecick30Rud9KKY8KJPkGvaJh4FutjIxrbsBk4hFu9vhWDHPrKaNCULSL6OoqPcZn9w
 SgDcw0Eaaj5MdbyXGWZsdydrq105ZbbkGXtQ==;
Received: from p4ff089a3.dip0.t-ipconnect.de ([79.240.137.163]
 helo=fz.fritz.box) by daedalus.z-51.de with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98)
 (envelope-from <fzielcke@z-51.de>) id 1ttP0I-00000002CCu-3Zc2;
 Sat, 15 Mar 2025 11:44:30 +0100
Message-ID: <492305358deb613b892d7ac848f320795c2f40e7.camel@z-51.de>
Subject: Re: Segfault with NTFS CVE fixes
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: 1100486@bugs.debian.org, 1100486-forwarded@bugs.debian.org, KeyofBlueS
 <KeyofBlueS@gmail.com>, Christian Lamparter <chunkeey@gmail.com>
Date: Sat, 15 Mar 2025 11:44:29 +0100
In-Reply-To: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
References: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
User-Agent: Evolution 3.56.0-1 
MIME-Version: 1.0
Received-SPF: pass client-ip=2a01:4f9:c010:fcd::2;
 envelope-from=fzielcke@z-51.de; helo=daedalus.z-51.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

QW0gU2Ftc3RhZywgZGVtIDE1LjAzLjIwMjUgdW0gMDg6NTQgKzAxMDAgc2NocmllYiBGZWxpeCBa
aWVsY2tlOgo+IEhpLAo+IAo+IG9uIERlYmlhbiB3ZSBnb3QgYSBidWcgcmVwb3J0IHdpdGggYSBz
ZWdmYXVsdCBpbiBncnViLW1vdW50IHdoZW4gd2UKPiBhZGRlZCB0aGUgQ1ZFIGZpeGVzIHRvIGl0
Ogo+IAo+IGh0dHBzOi8vYnVncy5kZWJpYW4ub3JnL2NnaS1iaW4vYnVncmVwb3J0LmNnaT9idWc9
MTEwMDQ3MAo+IAo+IEl0IGNyYXNoZXMgb24gYWxsIDMgV2luZG93cyBOVEZTIFBhcnRpdGlvbnMg
d2l0aCB0aGlzOgo+IApIaSwKCml0IGxvb2tzIGxpa2Ugd2UgZ290IGFub3RoZXIgMiBwZW9wbGUg
Zm9yIHdoaWNoIGdydWIyIGJyZWFrcyBub3cgZHVlIHRvCk5URlM6CgpodHRwczovL2J1Z3MuZGVi
aWFuLm9yZy8xMTAwNDg2CgpMYXN0IGxpbmUgb2Ygc2V0IGRlYnVnPWFsbCBvdXRwdXQgaXM6Cgpr
ZXJuL2ZzLmM6Nzk6ZnM6IGVycm9yOiBub3QgYSBYRlMgZmlsZXN5c3RlbS4Ka2Vybi9mcy5jOjgw
OmZzOiB4ZnMgZGV0ZWN0aW9uIGZhaWxlZC4Ka2Vybi9mcy5jOjU2OmZzOiBEZXRlY3Rpbmcgc3F1
YXNoNC4uLgprZXJuL2ZzLmM6Nzk6ZnM6IGVycm9yOiBub3QgYSBzcXVhc2g0LgprZXJuL2ZzLmM6
ODA6ZnM6IHNxdWFzaDQgZGV0ZWN0aW9uIGZhaWxlZC4Ka2Vybi9mcy5jOjU2OmZzOiBEZXRlY3Rp
bmcgbnRmcy4uLgpkaXNrL2VmaS9lZmlkaXNrLmM6NjAzOmVmaWRpc2s6IHJlYWRpbmcgMHg0MCBz
ZWN0b3JzIGF0IHRoZSBzZWN0b3IKMHgzZDBkOTU0MApmcm9tIGhkNAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
