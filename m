Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4DD2BEDE99A
	for <grub-devel@archiver.kernel.org>; Tue, 10 Sep 2024 16:02:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1so3Jw-0005XX-Ld; Tue, 10 Sep 2024 12:02:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1so3Jm-0005Ka-6h
 for grub-devel@gnu.org; Tue, 10 Sep 2024 12:02:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1so3Jk-0002Vl-LZ
 for grub-devel@gnu.org; Tue, 10 Sep 2024 12:02:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45894 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170351AbkIJQCJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 10 Sep 2024 18:02:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 10 Sep 2024 18:02:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v5 1/5] Import libgcrypt 1.11.0
Message-ID: <20240910160208.rvkw24qice57gjed@tomti.i.net-space.pl>
References: <20240908154316.3811-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240908154316.3811-1-phcoder@gmail.com>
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

T24gU3VuLCBTZXAgMDgsIDIwMjQgYXQgMDY6NDM6MTFQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBXZSBjdXJyZW50bHkgdXNlIGFuIG9sZCB2ZXJzaW9uIG9mIGxpYmNyeXB0
IHdoaWNoCj4gcmVzdWx0cyBpbiB1cyBoYXZpbmcgZmV3ZXIgY2lwaGVycyBhbmQgbWlzc2luZyBv
biBtYW55Cj4gb3RoZXIgaW1wcm92ZW1lbnRzLgo+Cj4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIg
U2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+CgpTYWRseSBpdCBzdGlsbCBoYXMgc29tZSBw
cm9ibGVtcy4uLgoKICAuL2NvbmZpZ3VyZSAtLXRhcmdldD1hcm0tbGludXgtZ251ZWFiaWhmIC0t
d2l0aC1wbGF0Zm9ybT1jb3JlYm9vdCAuLi4KICBtYWtlCgogIGNhdCBzeW1pbmZvLmxzdCB8IHNv
cnQgfCBnYXdrIC1mIC4vZ2VubW9kZGVwLmF3ayA+IG1vZGRlcC5sc3QgfHwgKHJtIC1mIG1vZGRl
cC5sc3Q7IGV4aXQgMSkKICBfX2FlYWJpX3VsZGl2bW9kIGluIG1waSBpcyBub3QgZGVmaW5lZAog
IE1ha2VmaWxlOjQ5ODc4OiByZWNpcGUgZm9yIHRhcmdldCAnbW9kZGVwLmxzdCcgZmFpbGVkCgpB
ZGRpdGlvbmFsbHksIHRoZSBDb3Zlcml0eSByZXBvcnRzIDE4IGRlZmVjdHMuIFByb2JhYmx5IHNv
bWUgb2YgdGhlbSBhcmUKZmFsc2UgcG9zaXRpdmVzIGJ1dCB0aGV5IHJlcXVpcmUgYW5hbHlzaXMu
Li4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
