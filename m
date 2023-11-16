Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B13BC54FB9
	for <grub-devel@archiver.kernel.org>; Thu, 16 Nov 2023 15:38:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3eRE-0006xk-Tz; Thu, 16 Nov 2023 10:37:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3eRD-0006xN-6Z
 for grub-devel@gnu.org; Thu, 16 Nov 2023 10:37:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3eRB-00009D-Lj
 for grub-devel@gnu.org; Thu, 16 Nov 2023 10:37:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700149069;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZeTu1KQT4DC7G6NrAZI9wYcO/NUgQepV6cPMXbHx/go=;
 b=TY6UD99pI7fNdfqNv0HtS5RpdjVn8ZZ9ypXVCZ8Ep6qxRAp8YlP1S4fnbs7gQEtfLctQLg
 B17/PhPWS3YkcGcweVAA2bIvbaoJEgB2TQRukhkQuhy5xA/aPMygPXM00VWnKRzZhHJ8O8
 sdjeXPFT/hr3mIUe3pkMeKYpgvbS4vE=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-E3buhkFsOMKkOte4hVZbhg-1; Thu, 16 Nov 2023 10:37:46 -0500
X-MC-Unique: E3buhkFsOMKkOte4hVZbhg-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 638B8185A780;
 Thu, 16 Nov 2023 15:37:45 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.45])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 1BD1B1121308;
 Thu, 16 Nov 2023 15:37:43 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>, Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v3 1/3] Allow explicit module dependencies
Date: Thu, 16 Nov 2023 16:37:38 +0100
Message-ID: <20231116153740.23512-2-osteffen@redhat.com>
In-Reply-To: <20231116153740.23512-1-osteffen@redhat.com>
References: <20231116153740.23512-1-osteffen@redhat.com>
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

VGhlIGJ1aWxkIHN5c3RlbSBkZWR1Y2VzIGludGVyLW1vZHVsZSBkZXBlbmRlbmNpZXMgZnJvbSB0
aGUgc3ltYm9scwpyZXF1aXJlZCBhbmQgZXhwb3J0ZWQgYnkgdGhlIG1vZHVsZXMuIFRoaXMgd29y
a3Mgd2VsbCwgZXhjZXB0IGZvciBzb21lCnJhcmUgY2FzZXMgd2hlcmUgdGhlIGRlcGVuZGVuY3kg
aXMgaW5kaXJlY3Qgb3IgaGlkZGVuLiBBIG1vZHVsZSBtaWdodApub3QgbWFrZSB1c2Ugb2YgYW55
IGZ1bmN0aW9uIG9mIHNvbWUgb3RoZXIgbW9kdWxlLCBidXQgc3RpbGwgZXhwZWN0IGl0cwpmdW5j
dGlvbmFsaXR5IHRvIGJlIGF2YWlsYWJsZSB0byBHUlVCLgoKVG8gc29sdmUgdGhpcywgaW50cm9k
dWNlIGEgbmV3IGZpbGUgKGN1cnJlbnRseSBlbXB0eSkgY2FsbGVkCmV4dHJhX2RlcHMubHN0IHRv
IHRyYWNrIHRoZXNlIGNhc2VzIG1hbnVhbGx5LiBUaGlzIGZpbGUgZ2V0cwpwcm9jZXNzZWQgaW4g
dGhlIHNhbWUgd2F5IGFzIHRoZSAoYXV0b21hdGljYWxseSBnZW5lcmF0ZWQpIHN5bWluZm8ubHN0
LAptYWtpbmcgaXQgcG9zc2libGUgdG8gaW5qZWN0IGRhdGEgaW50byB0aGUgZGVwZW5kZW5jeSBy
ZXNvbHZlci4KClNpbmNlICoubHN0IGZpbGVzIGFyZSBzZXQgdG8gYmUgaWdub3JlZCBieSBnaXQs
IGFkZCBhbiBleGNlcHRpb24gZm9yCmV4dHJhX2RlcHMubHN0LgoKQWRkaXRpb25hbGx5LCBpbnRy
b2R1Y2UgYSBuZXcga2V5d29yZCBmb3IgdGhlIHN5bWluZm8ubHN0IHN5bnRheDoKImRlcGVuZHMi
IGFsbG93cyBzcGVjaWZ5aW5nIGEgbW9kdWxlIGRlcGVuZGVuY3kgZGlyZWN0bHk6CgogICAgZGVw
ZW5kcyA8bW9kdWxlPiA8ZGVwZGVuZGVuY3k+Li4uCgpTaWduZWQtb2ZmLWJ5OiBPbGl2ZXIgU3Rl
ZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KLS0tCiAuZ2l0aWdub3JlICAgICAgICAgICAgICAg
fCAxICsKIGdydWItY29yZS9NYWtlZmlsZS5hbSAgICB8IDQgKystLQogZ3J1Yi1jb3JlL2V4dHJh
X2RlcHMubHN0IHwgMAogZ3J1Yi1jb3JlL2dlbm1vZGRlcC5hd2sgIHwgNCArKysrCiA0IGZpbGVz
IGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKCmRpZmYgLS1naXQgYS8uZ2l0aWdub3JlIGIv
LmdpdGlnbm9yZQppbmRleCAxMWZjZWNmNWMuLjRkMGRmYjcwMCAxMDA2NDQKLS0tIGEvLmdpdGln
bm9yZQorKysgYi8uZ2l0aWdub3JlCkBAIC0xMSw2ICsxMSw3IEBACiAqLmltZwogKi5sb2cKICou
bHN0CishL2dydWItY29yZS9leHRyYV9kZXBzLmxzdAogKi5tYXJrZXIKICoubW9kCiAqLm8KZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5hbSBiL2dydWItY29yZS9NYWtlZmlsZS5hbQpp
bmRleCBmMGNiMmYyY2MuLmI4MTczZjRlMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxl
LmFtCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5hbQpAQCAtNDUyLDggKzQ1Miw4IEBAIGNyeXB0
by5sc3Q6ICQoc3JjZGlyKS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2NyeXB0by5sc3QKIHBs
YXRmb3JtX0RBVEEgKz0gY3J5cHRvLmxzdAogQ0xFQU5GSUxFUyArPSBjcnlwdG8ubHN0CiAKLXN5
bWluZm8ubHN0OiBnZW5zeW1pbmZvLnNoIGtlcm5lbF9zeW1zLmxzdCAkKE1PRFVMRV9GSUxFUykK
LQljYXQga2VybmVsX3N5bXMubHN0ID4gJEAubmV3CitzeW1pbmZvLmxzdDogZ2Vuc3ltaW5mby5z
aCBrZXJuZWxfc3ltcy5sc3QgZXh0cmFfZGVwcy5sc3QgJChNT0RVTEVfRklMRVMpCisJY2F0IGtl
cm5lbF9zeW1zLmxzdCBleHRyYV9kZXBzLmxzdCA+ICRALm5ldwogCWZvciBtIGluICQoTU9EVUxF
X0ZJTEVTKTsgZG8gXAogCSAgc2ggJDwgJCRtID4+ICRALm5ldyB8fCBleGl0IDE7IFwKIAlkb25l
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QgYi9ncnViLWNvcmUvZXh0cmFf
ZGVwcy5sc3QKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5lNjlkZTI5YmIK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZW5tb2RkZXAuYXdrIGIvZ3J1Yi1jb3JlL2dlbm1vZGRl
cC5hd2sKaW5kZXggMjQ3NDM2MzkyLi5jYzk4N2E1M2EgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9n
ZW5tb2RkZXAuYXdrCisrKyBiL2dydWItY29yZS9nZW5tb2RkZXAuYXdrCkBAIC0zMSw2ICszMSwx
MCBAQCBCRUdJTiB7CiAgICAgICBwcmludGYgIiVzIGluICVzIGlzIG5vdCBkZWZpbmVkXG4iLCAk
MywgJDIgPiIvZGV2L3N0ZGVyciI7CiAgICAgICBlcnJvcisrOwogICAgIH0KKyAgfSBlbHNlIGlm
ICgkMSA9PSAiZGVwZW5kcyIpIHsKKyAgICBmb3IgKGkgPSAzOyBpIDw9IE5GOyBpKyspIHsKKyAg
ICAgIG1vZHRhYlskMl0gPSBtb2R0YWJbJDJdICIgIiAkaTsKKyAgICB9CiAgIH0KICAgZWxzZSB7
CiAgICAgcHJpbnRmICJlcnJvcjogJXU6IHVucmVjb2duaXplZCBpbnB1dCBmb3JtYXRcbiIsIE5S
ID4iL2Rldi9zdGRlcnIiOwotLSAKMi40MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
