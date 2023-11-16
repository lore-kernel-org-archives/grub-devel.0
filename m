Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DF7A6C54FB9
	for <grub-devel@archiver.kernel.org>; Thu, 16 Nov 2023 15:38:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3eRC-0006xJ-CR; Thu, 16 Nov 2023 10:37:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3eRA-0006wv-Lz
 for grub-devel@gnu.org; Thu, 16 Nov 2023 10:37:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3eR8-00008T-R3
 for grub-devel@gnu.org; Thu, 16 Nov 2023 10:37:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700149065;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=K3RJmbOZeiKw5yWXoNrNrXCIg4e4BSibNWVx37h6eA4=;
 b=UC2T9/VLmp64UYFStMBShPTdmBBmeiTI+YA0jjog43xs6EWiOACnAap1ZLKsYo7w4rTQ3J
 aHpJKl/BXEwq42rbjlqQMYaYgaWPzBI1Coj0DfR0FYAQ0bLjOzCy0ziJx/MK6VR6Thf34p
 rEy3Q/s/FhJZg9MxWsUNo3pwLJMBtv4=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-BH7HfMW-O1S0AU_reh8wuA-1; Thu, 16 Nov 2023 10:37:44 -0500
X-MC-Unique: BH7HfMW-O1S0AU_reh8wuA-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id D885985A5B5;
 Thu, 16 Nov 2023 15:37:43 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.45])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 3D9581121307;
 Thu, 16 Nov 2023 15:37:42 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>, Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v3 0/3] Bli: fix hidden module dependency
Date: Thu, 16 Nov 2023 16:37:37 +0100
Message-ID: <20231116153740.23512-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.117,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
b3QgdXNlIGFueSBmdW5jdGlvbiBvZiBwYXJ0X2dwdC4gSXQganVzdApleHBlY3RzIEdSVUIgdG8g
YmUgYWJsZSB0byBwYXJzZSBHUFQgZm9ybWF0dGVkIGRpc2tzLgoKVGhpcyBzZXJpZXMgaW50cm9k
dWNlcyBhIG1lY2hhbmlzbSB0aGF0IGFsbG93cyBzcGVjaWZ5aW5nIG1vZHVsZQpkZXBlbmRlbmNp
ZXMgZXhwbGljaXRseSBpbiBhIG5ldyBmaWxlIGNhbGxlZCBleHRyYV9kZXBzLmxzdC4KCkFuIGV4
cGxpY2l0IGRlcGVuZGVuY3kgaXMgdGhlbiBhZGRlZCBmb3IgdGhlIGJsaSBtb2R1bGUgb24gdGhl
IHBhcnRfZ3B0Cm1vZHVsZSBhbmQgdGhlIGRvY3VtZW50YXRpb24gaXMgaW1wcm92ZWQuCgpDaGFu
Z2VzIHNpbmNlIHYyIFsyXToKLSBhZGQgZXhjZXB0aW9uIGZvciBleHRyYV9kZXBzLmxzdCB0byBn
aXRpZ25vcmUKLSBmaXggdGhlIHNwZWxsaW5nIG9mIEdSVUIKCkNoYW5nZXMgc2luY2UgdjEgWzFd
OgotIHJlbmFtZSBleHBsaWNpdF9kZXBlbmRlbmNpZXMubHN0IC0+IGV4dHJhX2RlcHMubHN0Ci0g
ZXhwbGFpbiB3aGF0IGJsaSBkb2VzL3doeSBpdCBuZWVkcyBwYXJ0X2dwdCBpbiB0aGUgY29tbWl0
IG1lc3NhZ2UKLSBhbmQgaW4gdGhlIG1vZHVsZSBkb2N1bWVudGF0aW9uIGFzIHdlbGwuCgpbMV0g
aHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0xMS9tc2cw
MDA3Ny5odG1sClsyXSBodHRwczovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZl
bC8yMDIzLTExL21zZzAwMDk2Lmh0bWwKCk9saXZlciBTdGVmZmVuICgzKToKICBBbGxvdyBleHBs
aWNpdCBtb2R1bGUgZGVwZW5kZW5jaWVzCiAgYmxpOiBBZGQgZXhwbGljaXQgZGVwZW5kZW5jeSBv
biB0aGUgcGFydF9ncHQgbW9kdWxlCiAgYmxpOiBJbXByb3ZlIGRvY3VtZW50YXRpb24KCiAuZ2l0
aWdub3JlICAgICAgICAgICAgICAgfCAgMSArCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgfCAx
NyArKysrKysrKysrKysrLS0tLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAgIHwgIDQgKystLQog
Z3J1Yi1jb3JlL2V4dHJhX2RlcHMubHN0IHwgIDEgKwogZ3J1Yi1jb3JlL2dlbm1vZGRlcC5hd2sg
IHwgIDQgKysrKwogNSBmaWxlcyBjaGFuZ2VkLCAyMSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9u
cygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9leHRyYV9kZXBzLmxzdAoKLS0gCjIu
NDEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
