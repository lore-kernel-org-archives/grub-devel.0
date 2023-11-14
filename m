Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71DADC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 14 Nov 2023 16:45:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2wXC-00015M-6g; Tue, 14 Nov 2023 11:45:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r2wXA-00014r-KT
 for grub-devel@gnu.org; Tue, 14 Nov 2023 11:45:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r2wX7-0001F6-Hl
 for grub-devel@gnu.org; Tue, 14 Nov 2023 11:45:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1699980299;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=pYalBiT4NzWYDBCiK1jPBgoBPkuUJn6aH6vbE6kTNSI=;
 b=auopsZn9lrGJJzKNMb0pBqrYT85sr9BzMunbMeopXRnRHkDbP3gYT5WnsEaCVlflffArCV
 nOmktZVWjHuX5Wa+rr+KNfvqrUXAqbbmMoCrhD38Ts9HmG31dGfAyqITmauAOGpkS3X8Fq
 O0D4ykdEQhd9lAx6mFuz8ZkTP3rXO7A=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-p5CkgpUkO42yPlyIiZAolA-1; Tue, 14 Nov 2023 11:44:58 -0500
X-MC-Unique: p5CkgpUkO42yPlyIiZAolA-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id C2D0A851846;
 Tue, 14 Nov 2023 16:44:57 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.148])
 by smtp.corp.redhat.com (Postfix) with ESMTP id C78991121306;
 Tue, 14 Nov 2023 16:44:56 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 0/2] Bli: fix hidden module dependency
Date: Tue, 14 Nov 2023 17:44:51 +0100
Message-ID: <20231114164453.374438-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
ZXMgZXhwbGljaXRseSBpbiBhIG5ldyBmaWxlIGNhbGxlZCBleHBsaWNpdF9kZXBlbmRlbmNpZXMu
bHN0LgoKQW4gZXhwbGljaXQgZGVwZW5kZW5jeSBpcyB0aGVuIGFkZGVkIGZvciB0aGUgYmxpIG1v
ZHVsZSBvbiB0aGUgcGFydF9ncHQKbW9kdWxlLgoKT2xpdmVyIFN0ZWZmZW4gKDIpOgogIEFsbG93
IGV4cGxpY2l0IG1vZHVsZSBkZXBlbmRlbmNpZXMKICBibGk6IEFkZCBleHBsaWNpdCBkZXBlbmRl
bmN5IG9uIHRoZSBwYXJ0X2dwdCBtb2R1bGUKCiBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAg
ICAgICAgICB8IDQgKystLQogZ3J1Yi1jb3JlL2V4cGxpY2l0X2RlcGVuZGVuY2llcy5sc3QgfCAx
ICsKIGdydWItY29yZS9nZW5tb2RkZXAuYXdrICAgICAgICAgICAgIHwgNCArKysrCiAzIGZpbGVz
IGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvZXhwbGljaXRfZGVwZW5kZW5jaWVzLmxzdAoKLS0gCjIuNDEuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
