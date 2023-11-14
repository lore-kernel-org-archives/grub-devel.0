Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 443E2C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 14 Nov 2023 16:45:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2wXE-00017i-V2; Tue, 14 Nov 2023 11:45:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r2wXD-00015b-FO
 for grub-devel@gnu.org; Tue, 14 Nov 2023 11:45:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r2wXB-0001Ke-Tq
 for grub-devel@gnu.org; Tue, 14 Nov 2023 11:45:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1699980303;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XkWDn5WRz9gcO7F50gOI8nHINyGYKhshJlF2ZsCxfZQ=;
 b=WH0gjd4VTxIkfnC6tTV0fjw5ufu5Mu+KjQ26vd8ebE5b58u3oJe2tDu+HKoX+C/2xUw9mu
 o7fhvUwma71kbAwplHmHPGbhYL5NmNRKoT+z12ALvNfrxStrTmtlqgza6mZwOuNKvPFWzb
 Q0ZOHPoKJWgno0JzpBSt2hXW42awNaM=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-252-SmmmZpeaPA27IuRB5CfRaw-1; Tue, 14 Nov 2023 11:45:00 -0500
X-MC-Unique: SmmmZpeaPA27IuRB5CfRaw-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 211C6811E7B;
 Tue, 14 Nov 2023 16:45:00 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.148])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 2E6911121306;
 Tue, 14 Nov 2023 16:44:59 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 2/2] bli: Add explicit dependency on the part_gpt module
Date: Tue, 14 Nov 2023 17:44:53 +0100
Message-ID: <20231114164453.374438-3-osteffen@redhat.com>
In-Reply-To: <20231114164453.374438-1-osteffen@redhat.com>
References: <20231114164453.374438-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.3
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
bW9kdWxlLAp3aGljaCBpcyBub3QgcGlja2VkIHVwIGF1dG9tYXRpY2FsbHkgYnkgdGhlIGJ1aWxk
IHN5c3RlbS4KV2l0aG91dCB0aGUgcGFydF9ncHQgbW9kdWxlLCBibGkgZG9lcyBub3QgZnVuY3Rp
b24gY29ycmVjdGx5LgpTaW5jZSBibGkgZG9lcyBpdHMgd29yayBpbiB0aGUgbW9kdWxlIGluaXRp
YWxpemF0aW9uIGZ1bmN0aW9uLAp0aGUgb3JkZXIgaW4gd2hpY2ggdGhlIG1vZHVsZXMgYXJlIGxv
YWRlZCBpcyBhbHNvIGltcG9ydGFudDoKcGFydF9ncHQgbmVlZHMgdG8gYmUgbG9hZGVkIGJlZm9y
ZSB0aGUgYmxpIG1vZHVsZS4KClRvIHNvbHZlIHRoaXMsIHRyYWNrIHRoaXMgZGVwZW5kZW5jeSBl
eHBsaWNpdGx5LgoKU2lnbmVkLW9mZi1ieTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhh
dC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2V4cGxpY2l0X2RlcGVuZGVuY2llcy5sc3QgfCAxICsKIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9leHBs
aWNpdF9kZXBlbmRlbmNpZXMubHN0IGIvZ3J1Yi1jb3JlL2V4cGxpY2l0X2RlcGVuZGVuY2llcy5s
c3QKaW5kZXggZTY5ZGUyOWJiLi5mNDRhZDZhMGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9leHBs
aWNpdF9kZXBlbmRlbmNpZXMubHN0CisrKyBiL2dydWItY29yZS9leHBsaWNpdF9kZXBlbmRlbmNp
ZXMubHN0CkBAIC0wLDAgKzEgQEAKK2RlcGVuZHMgYmxpIHBhcnRfZ3B0Ci0tIAoyLjQxLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
