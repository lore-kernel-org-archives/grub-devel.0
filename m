Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76D99C2BB3F
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 20:09:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3MBO-000374-9Q; Wed, 15 Nov 2023 15:08:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3MBK-00036f-Un
 for grub-devel@gnu.org; Wed, 15 Nov 2023 15:08:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3MBJ-0005lU-9t
 for grub-devel@gnu.org; Wed, 15 Nov 2023 15:08:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700078890;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=9byMiW3i8NxkG7q8qsM2PoGDOVieVUNmgVQR73uAY6E=;
 b=LAkviBr+Hq82aaeCz4HjmF0fDnDI+uuFOwudGi+tkzOwut4qLX/ElAYH8V1TvuFPm/Yz7y
 svZhqTSslFXyCdBiNKSvpYVG3CD9/jv0hiyElbK0YtANdTfPrsywmHUNnI80FZ+2a/LZvV
 QITF2SM2+Gn5Qm9PC066AA4QCbJGx5E=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-mMIPOJirOq6ap3-25-9rrw-1; Wed, 15 Nov 2023 15:08:07 -0500
X-MC-Unique: mMIPOJirOq6ap3-25-9rrw-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 6CC6680F82F;
 Wed, 15 Nov 2023 20:08:07 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.51])
 by smtp.corp.redhat.com (Postfix) with ESMTP id DA58E492BE0;
 Wed, 15 Nov 2023 20:08:05 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v2 0/3] Bli: fix hidden module dependency
Date: Wed, 15 Nov 2023 21:07:59 +0100
Message-ID: <20231115200802.563564-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.9
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.099,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIGJsaSBtb2R1bGUgaGFzIGEgaGlkZGVuL2ltcGxpY2l0IGRlcGVuZGVuY3kgb24gdGhlIHBh
cnRfZ3B0IG1vZHVsZS4KVGhlIHBhcnRfZ3B0IG1vZHVsZSBoYXMgdG8gYmUgbG9hZGVkIGJlZm9y
ZSB0aGUgYmxpIG1vZHVsZS4KVGhpcyBkZXBlbmRlbmN5IGlzIG5vdCBwaWNrZWQgdXAgYXV0b21h
dGljYWxseSBieSB0aGUgYnVpbGQgc3lzdGVtCmJlY2F1c2UgdGhlIGJsaSBtb2R1bGUgZG9lcyBu
b3QgdXNlIGFueSBmdW5jdGlvbiBvZiBwYXJ0X2dwdC4gSXQganVzdApleHBlY3RzIEdydWIgdG8g
YmUgYWJsZSB0byBwYXJzZSBHUFQgZm9ybWF0dGVkIGRpc2tzLgoKVGhpcyBzZXJpZXMgaW50cm9k
dWNlcyBhIG1lY2hhbmlzbSB0aGF0IGFsbG93cyBzcGVjaWZ5aW5nIG1vZHVsZQpkZXBlbmRlbmNp
ZXMgZXhwbGljaXRseSBpbiBhIG5ldyBmaWxlIGNhbGxlZCBleHRyYV9kZXBzLmxzdC4KCkFuIGV4
cGxpY2l0IGRlcGVuZGVuY3kgaXMgdGhlbiBhZGRlZCBmb3IgdGhlIGJsaSBtb2R1bGUgb24gdGhl
IHBhcnRfZ3B0Cm1vZHVsZSBhbmQgdGhlIGRvY3VtZW50YXRpb24gaXMgaW1wcm92ZWQuCgpDaGFu
Z2VzIHNpbmNlIHYxIFsxXToKLSByZW5hbWUgZXhwbGljaXRfZGVwZW5kZW5jaWVzLmxzdCAtPiBl
eHRyYV9kZXBzLmxzdAotIGV4cGxhaW4gd2hhdCBibGkgZG9lcy93aHkgaXQgbmVlZHMgcGFydF9n
cHQgaW4gdGhlIGNvbW1pdCBtZXNzYWdlCi0gYW5kIGluIHRoZSBtb2R1bGUgZG9jdW1lbnRhdGlv
biBhcyB3ZWxsLgoKWzFdIGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjMtMTEvbXNnMDAwNzcuaHRtbAoKT2xpdmVyIFN0ZWZmZW4gKDMpOgogIEFsbG93IGV4
cGxpY2l0IG1vZHVsZSBkZXBlbmRlbmNpZXMKICBibGk6IEFkZCBleHBsaWNpdCBkZXBlbmRlbmN5
IG9uIHRoZSBwYXJ0X2dwdCBtb2R1bGUKICBibGk6IEltcHJvdmUgZG9jdW1lbnRhdGlvbgoKIGRv
Y3MvZ3J1Yi50ZXhpICAgICAgICAgICB8IDE3ICsrKysrKysrKysrKystLS0tCiBncnViLWNvcmUv
TWFrZWZpbGUuYW0gICAgfCAgNCArKy0tCiBncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QgfCAgMSAr
CiBncnViLWNvcmUvZ2VubW9kZGVwLmF3ayAgfCAgNCArKysrCiA0IGZpbGVzIGNoYW5nZWQsIDIw
IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1j
b3JlL2V4dHJhX2RlcHMubHN0CgotLSAKMi40MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
