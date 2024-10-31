Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B96C3D767FB
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:43:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4W-0006Oc-Jo; Thu, 31 Oct 2024 15:43:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4T-0006Ne-LK
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:05 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4R-00036B-RW
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403783;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=ScIPd0bKD8nd80oBKT3fBpM9pZNXccIWsYcIHN/G9h8=;
 b=Ipx00YfzJ+qET6LwBLHrmJS3XaFJ47tMA2uL5hVZYSrwhsNXM4PoHtVlqYXktfKKSJxTSk
 lDKITxzFuNrQ9uEqieewI1X9dgU0u51ZEWG3pv76XvaPVsQw/Hri+0TAdDNb62YY/aX1VA
 ZwmazSV+YCcOISKB+Z7hPkqJ6WTIreI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-655-lJ3RkquIOXWMOf0oTvSDNA-1; Thu,
 31 Oct 2024 15:43:01 -0400
X-MC-Unique: lJ3RkquIOXWMOf0oTvSDNA-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 330E51955D55
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:01 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7FC291956054
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:42:59 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 00/15] Fedora Rawhide (non-network) EFI patches
Date: Thu, 31 Oct 2024 13:42:43 -0600
Message-ID: <20241031194258.246417-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

VGhpcyBzZXJpZXMgY29udGFpbnMgbm9uLW5ldHdvcmsgcmVsYXRlZCBFRkkgcGF0Y2hlcyB0YWtl
biBmcm9tIEZlZG9yYSBSYXdoaWRlIFsxXS4gU29tZQpvZiB0aGVzZSBwYXRjaGVzIGhhdmUgYWxy
ZWFkeSBiZWluZyBzZW50IFsyXVszXSBob3dldmVyLCBhcyBzdWdnZXN0ZWQgYnkgRGFuaWVsIEtp
cGVyLAp0byBtYWtlIHRoZSByZXZpZXcgZWFzaWVyLCBJIHRvb2sgb25seSBFRkkgcmVsYXRlZCBw
YXRjaGVzIChpZ25vcmluZyB0aG9zZQpyZWxhdGVkIHRvIG5ldHdvcmtpbmcpIGZyb20gWzFdWzJd
WzNdIGFuZCBjcmVhdGUgdGhlIHNlcmllcy4gTmV0d29yayBFRkkgcmVsYXRlZCBwYXRjaGVzCndp
bGwgYmUgc2VudCBzZXBhcmF0ZWx5LgoKWzFdIGh0dHBzOi8vc3JjLmZlZG9yYXByb2plY3Qub3Jn
L3JwbXMvZ3J1YjIKWzJdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC8yMDI0LTEwL21zZzAwMTQ1Lmh0bWwKWzNdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNo
aXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTEwL21zZzAwMTkyLmh0bWwKCkphbiBIbGF2YWMgKDEp
OgogIGdydWItaW5zdGFsbDogZGlzYWJsZSBzdXBwb3J0IGZvciBFRkkgcGxhdGZvcm1zCgpMZW8g
U2FuZG92YWwgKDEpOgogIDI1X2JsaS5pbiAzMF91ZWZpX2Zpcm13YXJlLmluOiBsb2FkIEVGSSBj
b21tYW5kcyBpbnNpZGUgdGVzdAogICAgZXhwcmVzc2lvbnMKCk1hcnRhIExld2FuZG93c2thICgx
KToKICBncnViLWluc3RhbGw6IGluc3RhbGwgb24gRUZJIGlmIGZvcmNlZAoKUGV0ZXIgSm9uZXMg
KDExKToKICBtaXNjOiBNYWtlICJleGl0IiB0YWtlIGEgcmV0dXJuIGNvZGUuCiAgZWZpL2luaXQ6
IE1ha2UgZWZpIG1hY2hpbmVzIGxvYWQgYW4gZW52IGJsb2NrIGZyb20gYSB2YXJpYWJsZQogIGVm
aTogQWRkIGdydWJfZWZpX2FsbG9jYXRlX3Bvb2woKSBhbmQgZ3J1Yl9lZmlfZnJlZV9wb29sKCkg
d3JhcHBlcnMuCiAgY2hhaW5sb2FkZXI6IFVzZSBncnViX2VmaV8uLi4oKSBtZW1vcnkgaGVscGVy
cyB3aGVyZSByZWFzb25hYmxlLgogIGVmaS9hcGk6IEFkZCBQUkl4R1JVQl9FRklfU1RBVFVTIGFu
ZCB1c2UgaXQuCiAgZWZpOiBkb24ndCB1c2UgaW50IGZvciBlZmkgc3RhdHVzCiAgZ3J1Yi1pbnN0
YWxsOiBEb24ndCBndWVzcyAvYm9vdC9lZmkvIGFzIEhGUysgb24gcHBjIG1hY2hpbmVzIGluCiAg
ICBncnViLWluc3RhbGwKICBtaXNjOiBhbGlnbiBzdHJ1Y3QgZWZpX3ZhcmlhYmxlIGJldHRlci4u
LgogIGNvbnNvbGU6IFdvcmsgYXJvdW5kIHNvbWUgbWlub3IgaW5jbHVkZSBwYXRoIHdlaXJkbmVz
c2VzCiAgZW52OiBBZGQgZWZpLWV4cG9ydC1lbnYgYW5kIGVmaS1sb2FkLWVudiBjb21tYW5kcwog
IG54OiBzZXQgdGhlIG54IGNvbXBhdGlibGUgZmxhZyBpbiBFRkkgZ3J1YiBpbWFnZXMKClJlbmF1
ZCBNw6l0cmljaCAoMSk6CiAgY29ubmVjdGVmaTogbmV3ICdjb25uZWN0ZWZpJyBjb21tYW5kCgog
TkVXUyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAyICstCiBkb2NzL2dydWIu
dGV4aSAgICAgICAgICAgICAgICAgICAgICAgfCAgIDcgKwogZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmICAgICAgICAgIHwgIDEzICsrCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL2Nvbm5lY3Rl
ZmkuYyAgfCAyMDUgKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2Vudi5jICAgICAgICAgfCAxNzAgKysrKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1j
b3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jICAgICAgIHwgICAxICsKIGdydWItY29yZS9jb21tYW5k
cy9taW5pY21kLmMgICAgICAgICB8ICAyMCArKy0KIGdydWItY29yZS9kaXNrL2VmaS9lZmlkaXNr
LmMgICAgICAgICB8ICAxMyArKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICAg
IHwgIDI1ICsrKy0KIGdydWItY29yZS9rZXJuL2VmaS9pbml0LmMgICAgICAgICAgICB8ICAyOSAr
KysrCiBncnViLWNvcmUva2Vybi9lbXUvbWFpbi5jICAgICAgICAgICAgfCAgIDIgKy0KIGdydWIt
Y29yZS9rZXJuL2VtdS9taXNjLmMgICAgICAgICAgICB8ICAgOSArLQogZ3J1Yi1jb3JlL2tlcm4v
aTM4Ni9jb3JlYm9vdC9pbml0LmMgIHwgICAyICstCiBncnViLWNvcmUva2Vybi9pMzg2L3FlbXUv
aW5pdC5jICAgICAgfCAgIDIgKy0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAg
ICB8ICAgMiArLQogZ3J1Yi1jb3JlL2tlcm4vbWlwcy9hcmMvaW5pdC5jICAgICAgIHwgICAyICst
CiBncnViLWNvcmUva2Vybi9taXBzL2xvb25nc29uL2luaXQuYyAgfCAgIDIgKy0KIGdydWItY29y
ZS9rZXJuL21pcHMvcWVtdV9taXBzL2luaXQuYyB8ICAgMiArLQogZ3J1Yi1jb3JlL2tlcm4vbWlz
Yy5jICAgICAgICAgICAgICAgIHwgIDExICstCiBncnViLWNvcmUva2Vybi91Ym9vdC9pbml0LmMg
ICAgICAgICAgfCAgIDYgKy0KIGdydWItY29yZS9rZXJuL3hlbi9pbml0LmMgICAgICAgICAgICB8
ICAgMiArLQogZ3J1Yi1jb3JlL2xpYi9lbnZibGsuYyAgICAgICAgICAgICAgIHwgIDQzICsrKysr
KwogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyAgIHwgICA0ICstCiBpbmNsdWRl
L2dydWIvYXJtL2VmaS9jb25zb2xlLmggICAgICAgfCAgMjQgKysrKwogaW5jbHVkZS9ncnViL2Fy
bTY0L2VmaS9jb25zb2xlLmggICAgIHwgIDI0ICsrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgg
ICAgICAgICAgICAgICB8ICAgOSArKwogaW5jbHVkZS9ncnViL2VmaS9kaXNrLmggICAgICAgICAg
ICAgIHwgICAyICsKIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAgICAgICAgICAgICB8ICA0NiAr
KysrKy0KIGluY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oICAgICAgICAgICAgICB8ICAgMiArCiBpbmNs
dWRlL2dydWIvZWZpZW11L3J1bnRpbWUuaCAgICAgICAgfCAgIDIgKy0KIGluY2x1ZGUvZ3J1Yi9p
Mzg2L2VmaS9jb25zb2xlLmggICAgICB8ICAyNCArKysrCiBpbmNsdWRlL2dydWIvbGliL2VudmJs
ay5oICAgICAgICAgICAgfCAgIDMgKwogaW5jbHVkZS9ncnViL21pc2MuaCAgICAgICAgICAgICAg
ICAgIHwgICAyICstCiBpbmNsdWRlL2dydWIvdHlwZXMuaCAgICAgICAgICAgICAgICAgfCAgIDEg
KwogaW5jbHVkZS9ncnViL3g4Nl82NC9lZmkvY29uc29sZS5oICAgIHwgIDI0ICsrKysKIHV0aWwv
Z3J1Yi1pbnN0YWxsLmMgICAgICAgICAgICAgICAgICB8ICAzOSArKy0tLQogdXRpbC9ncnViLmQv
MjVfYmxpLmluICAgICAgICAgICAgICAgIHwgICA0ICstCiB1dGlsL2dydWIuZC8zMF91ZWZpLWZp
cm13YXJlLmluICAgICAgfCAgIDMgKy0KIHV0aWwvbWtpbWFnZS5jICAgICAgICAgICAgICAgICAg
ICAgICB8ICAgMSArCiAzOSBmaWxlcyBjaGFuZ2VkLCA3MjQgaW5zZXJ0aW9ucygrKSwgNjAgZGVs
ZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9jb25u
ZWN0ZWZpLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvY29tbWFuZHMvZWZpL2Vudi5j
CiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2FybS9lZmkvY29uc29sZS5oCiBjcmVh
dGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2FybTY0L2VmaS9jb25zb2xlLmgKIGNyZWF0ZSBt
b2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvaTM4Ni9lZmkvY29uc29sZS5oCiBjcmVhdGUgbW9kZSAx
MDA2NDQgaW5jbHVkZS9ncnViL3g4Nl82NC9lZmkvY29uc29sZS5oCgotLSAKMi40Ni4yCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
