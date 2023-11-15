Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C4B8C2BB3F
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 20:08:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3MBS-00037j-Sl; Wed, 15 Nov 2023 15:08:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3MBO-00037A-GL
 for grub-devel@gnu.org; Wed, 15 Nov 2023 15:08:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3MBM-0005nx-OF
 for grub-devel@gnu.org; Wed, 15 Nov 2023 15:08:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700078895;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dBfFOvtLs20yIiKHMHRyUqn5gJgJ4V/fK64c/c7qxSM=;
 b=eeyiyMVf+PodQi/8G4QNBlYJBFBLn9hC8LOZsWNbYcyt4VrFAGA1GpN6SuecEKvDGcHYv1
 44nPzVvgy8uMlQvGnCI6QDg6crVxqpJ7MVHHUvxdUeU+QE/v5ghvwTdpbTzj8TMOxjo6/v
 cpzDgv8wqcBoeyuvNRM7NcpU3vOn1gw=
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-329-MrDxTRwEPHC0xP5LSnXm8w-1; Wed,
 15 Nov 2023 15:08:11 -0500
X-MC-Unique: MrDxTRwEPHC0xP5LSnXm8w-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id E32A91C05AFA;
 Wed, 15 Nov 2023 20:08:10 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.51])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 74FD3492BE0;
 Wed, 15 Nov 2023 20:08:09 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v2 2/3] bli: Add explicit dependency on the part_gpt module
Date: Wed, 15 Nov 2023 21:08:01 +0100
Message-ID: <20231115200802.563564-3-osteffen@redhat.com>
In-Reply-To: <20231115200802.563564-1-osteffen@redhat.com>
References: <20231115200802.563564-1-osteffen@redhat.com>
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

VGhlIGJsaSBtb2R1bGUgaGFzIGEgImhpZGRlbiIgZGVwZW5kZW5jeSBvbiB0aGUgcGFydF9ncHQg
bW9kdWxlLCB3aGljaAppcyBub3QgcGlja2VkIHVwIGF1dG9tYXRpY2FsbHkgYnkgdGhlIGJ1aWxk
IHN5c3RlbS4gT25lIHB1cnBvc2Ugb2YgdGhlCmJsaSBtb2R1bGUgaXMgdG8gY29tbXVuaWNhdGUg
dGhlIEdQVCBVVUlEIG9mIHRoZSBwYXJ0aXRpb24gR3J1YiB3YXMKbGF1bmNoZWQgZnJvbSB0byBM
aW51eCB1c2VyLXNwYWNlIChzeXN0ZW1kLWdwdC1hdXRvLWdlbmVyYXRvcikuCldpdGhvdXQgdGhl
IHBhcnRfZ3B0IG1vZHVsZSwgYmxpIGlzIG5vdCBhYmxlIHRvIG9idGFpbiB0aGUgVVVJRC4gU2lu
Y2UKYmxpIGRvZXMgaXRzIHdvcmsgaW4gdGhlIG1vZHVsZSBpbml0aWFsaXphdGlvbiBmdW5jdGlv
biwgdGhlIG9yZGVyIGluCndoaWNoIHRoZSBtb2R1bGVzIGFyZSBsb2FkZWQgaXMgYWxzbyBpbXBv
cnRhbnQ6IHBhcnRfZ3B0IG5lZWRzIHRvIGJlCmxvYWRlZCBiZWZvcmUgdGhlIGJsaSBtb2R1bGUu
CgpUbyBzb2x2ZSB0aGlzLCB0cmFjayB0aGlzIGRlcGVuZGVuY3kgZXhwbGljaXRseS4KCk5vdGUg
dGhhdCB0aGUgQm9vdCBMb2FkZXIgSW50ZXJmYWNlIHNwZWNpZmljYXRpb24sIHdoaWNoIGJsaSBh
aW1zIHRvCmltcGxlbWVudCwgcmVxdWlyZXMgR1BUIGZvcm1hdHRlZCBkcml2ZXMuIFRoZSBibGkg
bW9kdWxlIGlnbm9yZXMgYWxsCm90aGVyIHBhcnRpdGlvbiBmb3JtYXRzLgoKU2lnbmVkLW9mZi1i
eTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2V4
dHJhX2RlcHMubHN0IHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QgYi9ncnViLWNvcmUvZXh0cmFfZGVwcy5s
c3QKaW5kZXggZTY5ZGUyOWJiLi5mNDRhZDZhMGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9leHRy
YV9kZXBzLmxzdAorKysgYi9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKQEAgLTAsMCArMSBAQAor
ZGVwZW5kcyBibGkgcGFydF9ncHQKLS0gCjIuNDEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
