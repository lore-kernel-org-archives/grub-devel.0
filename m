Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EA33CE79AB
	for <grub-devel@archiver.kernel.org>; Wed, 20 Sep 2023 09:18:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qitKN-0005Jj-7q; Wed, 20 Sep 2023 05:16:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1qitKL-0005JB-UE
 for grub-devel@gnu.org; Wed, 20 Sep 2023 05:16:57 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1qitKK-0000Rq-3f
 for grub-devel@gnu.org; Wed, 20 Sep 2023 05:16:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1695201412; x=1695806212; i=scdbackup@gmx.net;
 bh=n6rf6VkPjix3VnZ4KKY2UR3VLDGQ1nkdCmUsDtfpTPQ=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=sm7TytClFDUz7p6Fm/q02tXEDQBTQjYWMbkVSpq7f0H4C1XJlmGAAdis3JO93IcLbyJbuD8dDp7
 393F4GGr2yFpTUtYUG4YV7FFIjWHZ8vO2PgpgRPGvZDyx60WqU+DP9CABvasXWek/EJf/XcwDpgvA
 2VYn/GpeLguzKEnFGyeRl0pBcFyah18QP2r5s43qsCEp8O2Pfro3tEQ8jZvbtjrzRuO20nw27kNnc
 weMReLlaEPFSc7oFNX+VJKyd1azHPOp38CW8HjWgtlhVWvdD1MfMQ35bmIiFU4NPIYr3nLkXDormf
 AaVSW021RBY/Jv/6V0ZNSolgpGzJvdT3wcMw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([79.222.45.128]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MnakR-1rS6343rrJ-00jZ0a; Wed, 20 Sep 2023 11:16:52 +0200
Date: Wed, 20 Sep 2023 11:16:08 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-mkrescue: specify -iso-level 3 in xorriso
 options
Cc: jeffbai@aosc.io
References: <k3m2lmm245xmgyrk7pshwvspky3m7lg3nrpdbhqtv4uuqiwsrw@heylnuooh34x>
In-Reply-To: <k3m2lmm245xmgyrk7pshwvspky3m7lg3nrpdbhqtv4uuqiwsrw@heylnuooh34x>
Message-Id: <21604296719204436647@scdbackup.webframe.org>
X-Provags-ID: V03:K1:BmAkglRUmzeGbHdgf0Ge7LAEuK2pwBX0B+e5RHcjTd2igZb1tFi
 kElDudKFl4Nd0bsmkyv7Ejj6qIxDUkNXyZF90ZEFJw5gD3ayMY5wxxlDxT0NuEmkjsiR8i+
 cSVsfOFh3jBzXzDqcDz82ECkk1ndQfLuyac+c8j6gK7wgaLNr38d/agMdxTgbVu2zryLpsO
 g04Az0GBeD9CI1VL2Fo8g==
UI-OutboundReport: notjunk:1;M01:P0:6OF++TBcEZQ=;jKtgKB4Xjs0Cj3UowMKWBB06dc+
 ThjJc6G+eIOqwxd0PDskFgGrstnwmpqeLcNnZ6uVwu9CvLYgoghSZam5zafmQl7S+uDknX7VA
 5GGEvhMHNGLitFd9AD6Bom15z0+4BKcuUpE4kE6DlouoBfSyNEHZk+2lErMIQR4l6MosiCZYs
 cu5s+WhqXk76yara9rLGsl4cnvzfpXpWpEaQsh6/BAu385MnD7eV5OcmAXkXcCw3UYNYFAI7b
 sBhZLJMtyVwh0cSGyowsOMlyZiVTWMvpZ2sTyQHKjhsRM2qVycgZVUwuukNLm8tkZZBrk+B2H
 /SWemEXXdUoltK9UmcXLDvizCsDn1c5UVKTlTk4dxpgXS7vhzEI51ubByduj6/sClOKiEEQAg
 FrADE4fsktT8rOm21WaBimxQYFOB2lYShbLV4Tar9FcivzNmetS0xhq17AjC/Jj75xMwQsAV4
 KqYVOukfHOWX5FU5bJh9LT+lBexXt0k0GFI+fqwleWb8E+9rk/KvFdKQUs8KKblqZ5mapbXjC
 WJEWJThUvKKZddFRIx6uiL5pKISjkywdMXJISDFWS5rkk9sRgrrFy+HbvSiz8JQN76pPXfkDz
 GTqSgrOJ1mjtS7GJzvnpKKOpkbm89TOrEfGfRcootlZ3ilSBGy8B/dFTPVZDq32SjfriMBUMa
 ezgSVwItvH9QtLskGvRkSm+r1KJHsrlZcmWzijRie+91EVw0wXkPsMHDYF1NZbt8z5QxrsvSh
 il7E99iaSmBYQPkB5yJtCCljr6db46nByMwhbuRw/kej0bmV+Ytmc+lkMlwwxRlG3w8xHdRI/
 v9Es8IcXW4/Z0u0NuEeKYW+393vTUH43SDz8RM7YgOmiQIzbo6h3zbaqQ0kv/ODeL7I+TPw6d
 k5STtFX4yYKARfX6w0loZvUMIKQrpUoKVlVZ5CS2F8zVKlCR9w8kMOUyoLyzEtvLMkvL+QwmQ
 W2vvPlRCc6VKsD/ve6jm6GJpqjU=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpHZXJkIEhvZmZtYW5uIDxrcmF4ZWxAcmVkaGF0LmNvbT4gd3JvdGU6Cj4gSSBkb3VidCB0
aGUgdmZhdCBkcml2ZXIgb2YgdGhlIHVlZmkgZmlybXdhcmUgc3VwcG9ydHMgcm9jayByaWRlLAo+
IGFuZCB0aGF0IGlzIHRoZSBkcml2ZXIgdXNlZCB0byBsb2FkIGVmaS9ib290L2Jvb3Rsb29uZ2Fy
Y2g2NC5lZmkKPiBiZWNhdXNlIGdydWIgaXMgbm90IHlldCBsb2FkZWQgLi4uCgp4b3JyaXNvZnMg
b3B0aW9uIC1pc28tbGV2ZWwgMyBoYXMgbm8gZWZmZWN0IG9uIHRoZSBGQVQgZmlsZXN5c3RlbSBp
bgp0aGUgRUZJIGJvb3QgaW1hZ2UgKC9lZmkuaW1nIGluIHRoZSBncnViLW1rcmVzY3VlIElTTyku
IHhvcnJpc28gdGFrZXMgdGhpcwpmaWxlIGFzIG9wYXF1ZSBpbnB1dCBhbmQganVzdCBhZHZlcnRp
c2VzIGl0IHRvIHRoZSBmaXJtd2FyZS4KV2hldGhlciBncnViLW1rcmVzY3VlIGNhbiByZXByZXNl
bnQgImJvb3Rsb29uZ2FyY2g2NC5lZmkiIGluIEZBVCBpcyBhCm1hdHRlciBvZiB0aGUgaGVscGVy
IHByb2dyYW1zICJtZm9ybWF0IiBhbmQgIm1jb3B5Ii4gU2VlIGxpbmUgODQ1IGZmLiBvZgp1dGls
L2dydWItbWtyZXNjdWUuYyAuIExpbmUgODEzIGZmLiBzaG93cyB0aGF0IGl0IGFscmVhZHkgdXNl
cyBsb25nIG5hbWVzCiJib290cmlzY3YzMi5lZmkiIGFuZCAiYm9vdHJpc2N2NjQuZWZpCgpUaGUg
ZWZmZWN0IG9mIHhvcnJpc29mcyBvcHRpb24gLWlzby1sZXZlbCBpcyBkZXNjaWJlZCBpbiB0aGUg
bWFuIHBhZ2Ugb2YKeG9ycmlzb2ZzOgoKIC1pc28tbGV2ZWwgbnVtYmVyCiAgICAgU3BlY2lmeSB0
aGUgSVNPIDk2NjAgdmVyc2lvbiB3aGljaCBkZWZpbmVzICB0aGUgIGxpbWl0YXRpb25zICBvZgog
ICAgIGZpbGUgIG5hbWluZyAgYW5kIGRhdGEgZmlsZSBzaXplLiBUaGUgbmFtaW5nIHJlc3RyaWN0
aW9ucyBkbyBub3QKICAgICBhcHBseSB0byB0aGUgUm9jayBSaWRnZSBuYW1lcyBidXQgb25seSB0
byB0aGUgbG93LWxldmVsIElTTyA5NjYwCiAgICAgbmFtZXMuICBUaGVyZSBhcmUgdGhyZWUgY29u
Zm9ybWFuY2UgbGV2ZWxzOgogICAgIExldmVsICAxICBhbGxvd3MgSVNPIG5hbWVzIG9mIHRoZSBm
b3JtIDguMyBhbmQgZmlsZSBzaXplIHVwIHRvIDQKICAgICBHaUIgLSAxLgogICAgIExldmVsIDIg
YWxsb3dzIElTTyBuYW1lcyB3aXRoIHVwIHRvIDMyIGNoYXJhY3RlcnMgYW5kIGZpbGUgIHNpemUK
ICAgICB1cCB0byA0IEdpQiAtIDEuCiAgICAgTGV2ZWwgMyAgYWxsb3dzIElTTyBuYW1lcyB3aXRo
IHVwIHRvIDMyIGNoYXJhY3RlcnMgYW5kIGZpbGUgc2l6ZQogICAgIG9mIHVwIHRvIDQwMCBHaUIg
LSAyMDAgS2lCLiAoVGhpcyBzaXplIGxpbWl0YXRpb24gaXMgc2V0IGJ5ICB0aGUKICAgICB4b3Jy
aXNvICBpbXBsZW1lbnRhdGlvbiAgYW5kICBub3QgIGJ5IElTTyA5NjYwIHdoaWNoIHdvdWxkIGFs
bG93CiAgICAgbmVhcmx5IDggVGlCLikKICAgICBQc2V1ZG8tbGV2ZWwgNCBlbmFibGVzIHByb2R1
Y3Rpb24gb2YgYW4gYWRkaXRpb25hbCBJU08gOTY2MDoxOTk5CiAgICAgZGlyZWN0b3J5IHRyZWUu
CgpMZXZlbHMgMSB0byAzIGFyZSBzcGVjaWZpZWQgaW4gRUNNQS0xMTksIDEwICJMZXZlbHMgb2Yg
aW50ZXJjaGFuZ2UiLgpQc2V1ZG8tbGV2ZWwgNCBpcyBhbiBpbnZlbnRpb24gb2YgbWtpc29mcywg
YWx0aG91Z2ggaXQgd291bGQgaGF2ZSBiZWVuCmJldHRlciB0byBnaXZlIHRoZSBJU08gOTY2MDox
OTk5IHRyZWUgYW4gb3duIG9wdGlvbiwgbGlrZSBmb3IgSm9saWV0LgoKCkhhdmUgYSBuaWNlIGRh
eSA6KQoKVGhvbWFzCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
