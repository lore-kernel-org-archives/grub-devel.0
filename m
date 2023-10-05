Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70AFBE93701
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 10:48:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoLts-0007Y1-7r; Thu, 05 Oct 2023 06:48:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLtq-00079P-QY
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:48:10 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLtp-0002jC-7x
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:48:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696502888;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uPSsYm/+Iz8eTWFr0xrhaQfSQ8TcuJwesVPD7Qhztd0=;
 b=cYVaHWItJlPdODsxTI1HzzDs4OMfkUf2tXGWG3wyxTmc2hsfd2mTcGzskHUPnqeXEslevl
 lEaFYjdNrqt47QmzwwH3coT3vG4ybzyQsPyO1bhj2CUCZGgwJPZgliv1Z21W+jgTYF+1NZ
 4VyxOjBbTxcTkt+Pamc4Oxm1RmLcyjI=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-82-0bkdJ5x7M1WsmWaeE7EebA-1; Thu, 05 Oct 2023 06:48:05 -0400
X-MC-Unique: 0bkdJ5x7M1WsmWaeE7EebA-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 9334C101A59B;
 Thu,  5 Oct 2023 10:48:04 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.158])
 by smtp.corp.redhat.com (Postfix) with ESMTP id F030E111CD23;
 Thu,  5 Oct 2023 10:48:02 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Ard Biesheuvel <ardb@kernel.org>, Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 1/4] bli: don't use %pG format specifier
Date: Thu,  5 Oct 2023 12:47:54 +0200
Message-ID: <20231005104757.190226-2-osteffen@redhat.com>
In-Reply-To: <20231005104757.190226-1-osteffen@redhat.com>
References: <20231005104757.190226-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

V2UgYXJlIGFib3V0IHRvIHJldmVydCB0aGUgdW5pZmllZCBHVUlEIHR5cGUgYW5kIGl0J3MgcHJp
bnRmIGZvcm1hdApzcGVjaWZpZXIsIHNvIGRvIHVzZSB0aGUgZXhwbGljaXQgcHJpbnRmIHN0YXRl
bWVudCBmb3IgdGhlIHBhcnRpdGlvbgpVVUlEIGhlcmUgaW5zdHJlYWQuCgpTaWduZWQtb2ZmLWJ5
OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KLS0tCiBncnViLWNvcmUvY29t
bWFuZHMvYmxpLmMgfCA5ICsrKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYyBi
L2dydWItY29yZS9jb21tYW5kcy9ibGkuYwppbmRleCBlMGQ4YTU0ZjcuLjJhMzkzMzkyNSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCisrKyBiL2dydWItY29yZS9jb21tYW5k
cy9ibGkuYwpAQCAtNzAsNyArNzAsMTQgQEAgZ2V0X3BhcnRfdXVpZCAoY29uc3QgY2hhciAqZGV2
aWNlX25hbWUsIGNoYXIgKipwYXJ0X3V1aWQpCiAgICAgICBnb3RvIGZhaWw7CiAgICAgfQogCi0g
ICpwYXJ0X3V1aWQgPSBncnViX3hhc3ByaW50ZiAoIiVwRyIsICZlbnRyeS5ndWlkKTsKKyAgKnBh
cnRfdXVpZCA9IGdydWJfeGFzcHJpbnRmICgKKwkJICIlMDh4LSUwNHgtJTA0eC0lMDJ4JTAyeC0l
MDJ4JTAyeCUwMnglMDJ4JTAyeCUwMngiLAorCQkgZ3J1Yl9sZV90b19jcHUzMiAoZW50cnkuZ3Vp
ZC5kYXRhMSksCisJCSBncnViX2xlX3RvX2NwdTE2IChlbnRyeS5ndWlkLmRhdGEyKSwKKwkJIGdy
dWJfbGVfdG9fY3B1MTYgKGVudHJ5Lmd1aWQuZGF0YTMpLAorCQkgZW50cnkuZ3VpZC5kYXRhNFsw
XSwgZW50cnkuZ3VpZC5kYXRhNFsxXSwgZW50cnkuZ3VpZC5kYXRhNFsyXSwKKwkJIGVudHJ5Lmd1
aWQuZGF0YTRbM10sIGVudHJ5Lmd1aWQuZGF0YTRbNF0sIGVudHJ5Lmd1aWQuZGF0YTRbNV0sCisJ
CSBlbnRyeS5ndWlkLmRhdGE0WzZdLCBlbnRyeS5ndWlkLmRhdGE0WzddKTsKICAgaWYgKCpwYXJ0
X3V1aWQgPT0gTlVMTCkKICAgICBzdGF0dXMgPSBncnViX2Vycm5vOwogCi0tIAoyLjQxLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
