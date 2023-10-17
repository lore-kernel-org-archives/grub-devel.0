Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DF6CCDB474
	for <grub-devel@archiver.kernel.org>; Tue, 17 Oct 2023 16:43:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qsnAQ-0002Dc-6l; Tue, 17 Oct 2023 12:43:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qsnAM-0002DL-8H
 for grub-devel@gnu.org; Tue, 17 Oct 2023 12:43:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qsnAJ-0005Uf-Qx
 for grub-devel@gnu.org; Tue, 17 Oct 2023 12:43:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39666 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205731AbjJQQn0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 Oct 2023 18:43:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 Oct 2023 18:43:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH 4/4] gpt: Add compile time asserts for guid and
 gpt_partentry sizes
Message-ID: <20231017164325.7pautswol423i6ph@tomti.i.net-space.pl>
References: <CAEaD8JMoLWu1SAYzoL6=hunp2fLhcM1MU1mNFvHKmNZ=OUccwA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMoLWu1SAYzoL6=hunp2fLhcM1MU1mNFvHKmNZ=OUccwA@mail.gmail.com>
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

T24gU2F0LCBPY3QgMDcsIDIwMjMgYXQgMDU6MDg6NDhQTSArMDIwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gRnJvbSBjMzM4YzU0YTEyNzY1NmVmMGY3NTBkNzhiYWQ2
MzcxODc0YTk4Y2E4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IEZyb206IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IERhdGU6IFN1biwgMTMgQXVnIDIwMjMgMDk6
MTg6NTMgKzAyMDAKPiBTdWJqZWN0OiBbUEFUQ0ggNC80XSBncHQ6IEFkZCBjb21waWxlIHRpbWUg
YXNzZXJ0cyBmb3IgZ3VpZCBhbmQgZ3B0X3BhcnRlbnRyeQo+ICBzaXplcwo+CgpDb3VsZCB5b3Ug
YWRkIGEgY29tbWl0IG1lc3NhZ2Ugd2hpY2ggZXhwbGFpbnMgd2h5IHRoaXMgcGF0Y2ggaXMgbmVl
ZGVkPwoKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWls
LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0LmMgfCAzICsrKwo+ICAxIGZpbGUg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3BhcnRt
YXAvZ3B0LmMgYi9ncnViLWNvcmUvcGFydG1hcC9ncHQuYwo+IGluZGV4IDg3N2NlZWZjMy4uNDI2
ZjYxNmFlIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jCj4gKysrIGIvZ3J1
Yi1jb3JlL3BhcnRtYXAvZ3B0LmMKPiBAQCAtMjI5LDYgKzIyOSw5IEBAIHN0YXRpYyBzdHJ1Y3Qg
Z3J1Yl9wYXJ0aXRpb25fbWFwIGdydWJfZ3B0X3BhcnRpdGlvbl9tYXAgPQo+Cj4gIEdSVUJfTU9E
X0lOSVQocGFydF9ncHQpCj4gIHsKPiArICBDT01QSUxFX1RJTUVfQVNTRVJUKHNpemVvZihncnVi
X2d1aWRfdCkgPT0gMTYpOwo+ICsgIENPTVBJTEVfVElNRV9BU1NFUlQoc2l6ZW9mKGdydWJfcGFj
a2VkX2d1aWRfdCkgPT0gMTYpOwo+ICsgIENPTVBJTEVfVElNRV9BU1NFUlQoc2l6ZW9mKHN0cnVj
dCBncnViX2dwdF9wYXJ0ZW50cnkpID09IDEyOCk7Cj4gICAgZ3J1Yl9wYXJ0aXRpb25fbWFwX3Jl
Z2lzdGVyICgmZ3J1Yl9ncHRfcGFydGl0aW9uX21hcCk7Cj4gIH0KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
