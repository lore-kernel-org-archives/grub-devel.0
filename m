Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC913C072A2
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 20:09:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3MBW-00038u-IZ; Wed, 15 Nov 2023 15:08:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3MBP-00037d-Kw
 for grub-devel@gnu.org; Wed, 15 Nov 2023 15:08:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3MBJ-0005n4-Ms
 for grub-devel@gnu.org; Wed, 15 Nov 2023 15:08:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700078892;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cmpIgRwOiBagfblHBAlhVJll4qOGdTIg31UlX5MWHd0=;
 b=Y3wfgnMl9wDtZ7ePac04DRczdLap5ZKPSUwiu2vUtSsAxH3Nq2VteUAL8CW1hpTYK3x0bw
 9cJ143fpzOI2b1C4PyFOpoFNiNHgWr9zun6z+s26T5OArnMF+ELZgvzbHA//StXk6aPUfr
 xu0wt73ze/NWFr7JFEmDmbg5IGspOWA=
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-601-zi_CYNg0MFmZgEdcPpi3fA-1; Wed,
 15 Nov 2023 15:08:09 -0500
X-MC-Unique: zi_CYNg0MFmZgEdcPpi3fA-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 14C4038149B7;
 Wed, 15 Nov 2023 20:08:09 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.51])
 by smtp.corp.redhat.com (Postfix) with ESMTP id CCFE2492BE0;
 Wed, 15 Nov 2023 20:08:07 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v2 1/3] Allow explicit module dependencies
Date: Wed, 15 Nov 2023 21:08:00 +0100
Message-ID: <20231115200802.563564-2-osteffen@redhat.com>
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
 SPF_HELO_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

VGhlIGJ1aWxkIHN5c3RlbSBkZWR1Y2VzIGludGVyLW1vZHVsZSBkZXBlbmRlbmNpZXMgZnJvbSB0
aGUgc3ltYm9scwpyZXF1aXJlZCBhbmQgZXhwb3J0ZWQgYnkgdGhlIG1vZHVsZXMuIFRoaXMgd29y
a3Mgd2VsbCwgZXhjZXB0IGZvciBzb21lCnJhcmUgY2FzZXMgd2hlcmUgdGhlIGRlcGVuZGVuY3kg
aXMgaW5kaXJlY3Qgb3IgaGlkZGVuLiBBIG1vZHVsZSBtaWdodApub3QgbWFrZSB1c2Ugb2YgYW55
IGZ1bmN0aW9uIG9mIHNvbWUgb3RoZXIgbW9kdWxlLCBidXQgc3RpbGwgZXhwZWN0IGl0cwpmdW5j
dGlvbmFsaXR5IHRvIGJlIGF2YWlsYWJsZSB0byBHcnViLgoKVG8gc29sdmUgdGhpcywgaW50cm9k
dWNlIGEgbmV3IGZpbGUgKGN1cnJlbnRseSBlbXB0eSkgY2FsbGVkCmV4dHJhX2RlcHMubHN0IHRv
IHRyYWNrIHRoZXNlIGNhc2VzIG1hbnVhbGx5LiBUaGlzIGZpbGUgZ2V0cwpwcm9jZXNzZWQgaW4g
dGhlIHNhbWUgd2F5IGFzIHRoZSAoYXV0b21hdGljYWxseSBnZW5lcmF0ZWQpIHN5bWluZm8ubHN0
LAptYWtpbmcgaXQgcG9zc2libGUgdG8gaW5qZWN0IGRhdGEgaW50byB0aGUgZGVwZW5kZW5jeSBy
ZXNvbHZlci4KCkFkZGl0aW9uYWxseSwgaW50cm9kdWNlIGEgbmV3IGtleXdvcmQgZm9yIHRoZSBz
eW1pbmZvLmxzdCBzeW50YXg6CiJkZXBlbmRzIiBhbGxvd3Mgc3BlY2lmeWluZyBhIG1vZHVsZSBk
ZXBlbmRlbmN5IGRpcmVjdGx5OgoKICAgIGRlcGVuZHMgPG1vZHVsZT4gPGRlcGRlbmRlbmN5Pi4u
LgoKU2lnbmVkLW9mZi1ieTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Ci0t
LQogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAgIHwgNCArKy0tCiBncnViLWNvcmUvZXh0cmFfZGVw
cy5sc3QgfCAwCiBncnViLWNvcmUvZ2VubW9kZGVwLmF3ayAgfCA0ICsrKysKIDMgZmlsZXMgY2hh
bmdlZCwgNiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9leHRyYV9kZXBzLmxzdAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmls
ZS5hbSBiL2dydWItY29yZS9NYWtlZmlsZS5hbQppbmRleCBmMGNiMmYyY2MuLmI4MTczZjRlMSAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCisrKyBiL2dydWItY29yZS9NYWtlZmls
ZS5hbQpAQCAtNDUyLDggKzQ1Miw4IEBAIGNyeXB0by5sc3Q6ICQoc3JjZGlyKS9saWIvbGliZ2Ny
eXB0LWdydWIvY2lwaGVyL2NyeXB0by5sc3QKIHBsYXRmb3JtX0RBVEEgKz0gY3J5cHRvLmxzdAog
Q0xFQU5GSUxFUyArPSBjcnlwdG8ubHN0CiAKLXN5bWluZm8ubHN0OiBnZW5zeW1pbmZvLnNoIGtl
cm5lbF9zeW1zLmxzdCAkKE1PRFVMRV9GSUxFUykKLQljYXQga2VybmVsX3N5bXMubHN0ID4gJEAu
bmV3CitzeW1pbmZvLmxzdDogZ2Vuc3ltaW5mby5zaCBrZXJuZWxfc3ltcy5sc3QgZXh0cmFfZGVw
cy5sc3QgJChNT0RVTEVfRklMRVMpCisJY2F0IGtlcm5lbF9zeW1zLmxzdCBleHRyYV9kZXBzLmxz
dCA+ICRALm5ldwogCWZvciBtIGluICQoTU9EVUxFX0ZJTEVTKTsgZG8gXAogCSAgc2ggJDwgJCRt
ID4+ICRALm5ldyB8fCBleGl0IDE7IFwKIAlkb25lCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZXh0
cmFfZGVwcy5sc3QgYi9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwLi5lNjlkZTI5YmIKZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZW5t
b2RkZXAuYXdrIGIvZ3J1Yi1jb3JlL2dlbm1vZGRlcC5hd2sKaW5kZXggMjQ3NDM2MzkyLi5jYzk4
N2E1M2EgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9nZW5tb2RkZXAuYXdrCisrKyBiL2dydWItY29y
ZS9nZW5tb2RkZXAuYXdrCkBAIC0zMSw2ICszMSwxMCBAQCBCRUdJTiB7CiAgICAgICBwcmludGYg
IiVzIGluICVzIGlzIG5vdCBkZWZpbmVkXG4iLCAkMywgJDIgPiIvZGV2L3N0ZGVyciI7CiAgICAg
ICBlcnJvcisrOwogICAgIH0KKyAgfSBlbHNlIGlmICgkMSA9PSAiZGVwZW5kcyIpIHsKKyAgICBm
b3IgKGkgPSAzOyBpIDw9IE5GOyBpKyspIHsKKyAgICAgIG1vZHRhYlskMl0gPSBtb2R0YWJbJDJd
ICIgIiAkaTsKKyAgICB9CiAgIH0KICAgZWxzZSB7CiAgICAgcHJpbnRmICJlcnJvcjogJXU6IHVu
cmVjb2duaXplZCBpbnB1dCBmb3JtYXRcbiIsIE5SID4iL2Rldi9zdGRlcnIiOwotLSAKMi40MS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
