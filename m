Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B12FBC47DD9
	for <grub-devel@archiver.kernel.org>; Wed, 28 Feb 2024 12:36:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfJAX-00057z-Gk; Wed, 28 Feb 2024 07:36:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rfJAU-00053J-5S
 for grub-devel@gnu.org; Wed, 28 Feb 2024 07:36:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rfJAR-0000sy-UL
 for grub-devel@gnu.org; Wed, 28 Feb 2024 07:36:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1709123770;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=8s2TAxu1b2OVHgMmZVXSbMH8DksFBuhxG98/rB73z9g=;
 b=czsWk7dMvOYQjS4V8QiCv78Q/35Oen9EYmIItCDrx21VPdq+m/cz3bL1BycQWNmpPVnDKk
 JbGhkgzHQwO2y95nJxNs1xEofEonTjROlpogvrJRc+yZ9FeWqpqQswTx5upq+s0RTNPGa1
 uc/V5xQRHhiZSarHgNlenllm7Q6UoCE=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-656-5CprfKN8NxiuYsTWXNnEUw-1; Wed, 28 Feb 2024 07:36:07 -0500
X-MC-Unique: 5CprfKN8NxiuYsTWXNnEUw-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com
 [10.11.54.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 6A2A31020200;
 Wed, 28 Feb 2024 12:36:06 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.106])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 292381807;
 Wed, 28 Feb 2024 12:36:03 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Oliver Steffen <osteffen@redhat.com>, Olaf Hering <olaf@aepfle.de>,
 mate.kukri@canonical.com, Daniel Kiper <dkiper@net-space.pl>,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2] Track explicit module dependencies in Makefile.core.def
Date: Wed, 28 Feb 2024 13:36:00 +0100
Message-ID: <20240228123600.93727-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.1
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.102,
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

QWRkIGEgbmV3IGtleXdvcmQsICJkZXBlbmRzIiwgdG8gdGhlIG1vZHVsZSBkZWZpbml0aW9uIHN5
bnRheAp1c2VkIGluIE1ha2VmaWxlLmNvcmUuZGVmLiBUaGlzIGFsbG93cyBzcGVjaWZ5aW5nIGV4
cGxpY2l0IG1vZHVsZQpkZXBlbmRlbmNpZXMgdG9nZXRoZXIgd2l0aCB0aGUgbW9kdWxlIGRlZmlu
aXRpb24uCgpEbyBub3QgdHJhY2sgdGhlICJleHRyYV9kZXBzLmxzdCIgZmlsZSBpbiB0aGUgcmVw
b3NpdG9yeSBhbnltb3JlLAppdCBpcyBub3cgYXV0by1nZW5lcmF0ZWQuCgpNYWtlIHVzZSBvZiB0
aGlzIG5ldyBrZXl3b3JkIGluIHRoZSBibGkgbW9kdWxlIGRlZmluaXRpb24uCgpTaWduZWQtb2Zm
LWJ5OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQp2MjoKLSBmaXggb3V0LW9m
LXNvdXJjZSBidWlsZHMKCiAuZ2l0aWdub3JlICAgICAgICAgICAgICAgICAgfCAxIC0KIGNvbmYv
TWFrZWZpbGUuY29tbW9uICAgICAgICB8IDEgKwogZ2VudHBsLnB5ICAgICAgICAgICAgICAgICAg
IHwgNyArKysrKysrCiBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgfCA5ICsrKysrKy0tLQog
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIHwgMSArCiBncnViLWNvcmUvZXh0cmFfZGVwcy5s
c3QgICAgfCAxIC0KIGdydWItY29yZS9nZW5tb2RkZXAuYXdrICAgICB8IDIgKy0KIDcgZmlsZXMg
Y2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKIGRlbGV0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKCmRpZmYgLS1naXQgYS8uZ2l0aWdub3JlIGIv
LmdpdGlnbm9yZQppbmRleCA0ZDBkZmI3MDAuLjExZmNlY2Y1YyAxMDA2NDQKLS0tIGEvLmdpdGln
bm9yZQorKysgYi8uZ2l0aWdub3JlCkBAIC0xMSw3ICsxMSw2IEBACiAqLmltZwogKi5sb2cKICou
bHN0Ci0hL2dydWItY29yZS9leHRyYV9kZXBzLmxzdAogKi5tYXJrZXIKICoubW9kCiAqLm8KZGlm
ZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuY29tbW9uIGIvY29uZi9NYWtlZmlsZS5jb21tb24KaW5k
ZXggYjhmMjE2ZjZjLi5jNjBmNTUzODYgMTAwNjQ0Ci0tLSBhL2NvbmYvTWFrZWZpbGUuY29tbW9u
CisrKyBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCkBAIC0xMTEsNiArMTExLDcgQEAgTU9EX0ZJTEVT
ID0KIE1PRFVMRV9GSUxFUyA9CiBNQVJLRVJfRklMRVMgPQogS0VSTkVMX0hFQURFUl9GSUxFUyA9
CitFWFRSQV9ERVBTID0KIAogYmluX1NDUklQVFMgPQogYmluX1BST0dSQU1TID0KZGlmZiAtLWdp
dCBhL2dlbnRwbC5weSBiL2dlbnRwbC5weQppbmRleCBiZmFiMjExM2EuLjNiMTJlY2E2YyAxMDA2
NDQKLS0tIGEvZ2VudHBsLnB5CisrKyBiL2dlbnRwbC5weQpAQCAtNjMxLDYgKzYzMSw5IEBAIGRl
ZiBwbGF0Zm9ybV92YWx1ZXMoZGVmbiwgcGxhdGZvcm0sIHN1ZmZpeCk6CiBkZWYgZXh0cmFfZGlz
dChkZWZuKToKICAgICByZXR1cm4gZm9yZWFjaF92YWx1ZShkZWZuLCAiZXh0cmFfZGlzdCIsIGxh
bWJkYSB2YWx1ZTogdmFsdWUgKyAiICIpCiAKK2RlZiBleHRyYV9kZXAoZGVmbik6CisgICAgcmV0
dXJuIGZvcmVhY2hfdmFsdWUoZGVmbiwgImRlcGVuZHMiLCBsYW1iZGEgdmFsdWU6IHZhbHVlICsg
IiAiKQorCiBkZWYgcGxhdGZvcm1fc291cmNlcyhkZWZuLCBwKTogcmV0dXJuIHBsYXRmb3JtX3Zh
bHVlcyhkZWZuLCBwLCAiIikKIGRlZiBwbGF0Zm9ybV9ub2Rpc3Rfc291cmNlcyhkZWZuLCBwKTog
cmV0dXJuIHBsYXRmb3JtX3ZhbHVlcyhkZWZuLCBwLCAiX25vZGlzdCIpCiAKQEAgLTY5OSw2ICs3
MDIsMTAgQEAgZGVmIG1vZHVsZShkZWZuLCBwbGF0Zm9ybSk6CiAgICAgZ3Zhcl9hZGQoIk1PRF9G
SUxFUyIsIG5hbWUgKyAiLm1vZCIpCiAgICAgZ3Zhcl9hZGQoIk1BUktFUl9GSUxFUyIsIG5hbWUg
KyAiLm1hcmtlciIpCiAgICAgZ3Zhcl9hZGQoIkNMRUFORklMRVMiLCBuYW1lICsgIi5tYXJrZXIi
KQorCisgICAgZm9yIGRlcCBpbiBkZWZuLmZpbmRfYWxsKCJkZXBlbmRzIik6CisgICAgICAgIGd2
YXJfYWRkKCJFWFRSQV9ERVBTIiwgImRlcGVuZHMgIiArIG5hbWUgKyAiICIgKyBkZXAgKyAiOiIp
CisKICAgICBvdXRwdXQoIiIiCiAiIiIgKyBuYW1lICsgIiIiLm1hcmtlcjogJCgiIiIgKyBjbmFt
ZShkZWZuKSArICIiIl9TT1VSQ0VTKSAkKG5vZGlzdF8iIiIgKyBjbmFtZShkZWZuKSArICIiIl9T
T1VSQ0VTKQogCSQoVEFSR0VUX0NQUCkgLURHUlVCX0xTVF9HRU5FUkFUT1IgJChDUFBGTEFHU19N
QVJLRVIpICQoREVGUykgJChERUZBVUxUX0lOQ0xVREVTKSAkKElOQ0xVREVTKSAkKCIiIiArIGNu
YW1lKGRlZm4pICsgIiIiX0NQUEZMQUdTKSAkKENQUEZMQUdTKSAkXiA+ICRALm5ldyB8fCAocm0g
LWYgJEA7IGV4aXQgMSkKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5hbSBiL2dydWIt
Y29yZS9NYWtlZmlsZS5hbQppbmRleCBmMTg1NTBjMWMuLjFlZGE0NjdlMCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL01ha2VmaWxlLmFtCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5hbQpAQCAtNDU0
LDggKzQ1NCwxMSBAQCBjcnlwdG8ubHN0OiAkKHNyY2RpcikvbGliL2xpYmdjcnlwdC1ncnViL2Np
cGhlci9jcnlwdG8ubHN0CiBwbGF0Zm9ybV9EQVRBICs9IGNyeXB0by5sc3QKIENMRUFORklMRVMg
Kz0gY3J5cHRvLmxzdAogCi1zeW1pbmZvLmxzdDogZ2Vuc3ltaW5mby5zaCBrZXJuZWxfc3ltcy5s
c3QgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QgJChNT0RVTEVfRklMRVMp
Ci0JY2F0IGtlcm5lbF9zeW1zLmxzdCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS9leHRyYV9kZXBz
LmxzdCA+ICRALm5ldworZXh0cmFfZGVwcy5sc3Q6CisJQGVjaG8gJChFWFRSQV9ERVBTKSB8IHNl
ZCAicy9ccyo6XHMqL1xuL2ciID4gJEAKKworc3ltaW5mby5sc3Q6IGdlbnN5bWluZm8uc2gga2Vy
bmVsX3N5bXMubHN0IGV4dHJhX2RlcHMubHN0ICQoTU9EVUxFX0ZJTEVTKQorCWNhdCBrZXJuZWxf
c3ltcy5sc3QgZXh0cmFfZGVwcy5sc3QgPiAkQC5uZXcKIAlmb3IgbSBpbiAkKE1PRFVMRV9GSUxF
Uyk7IGRvIFwKIAkgIHNoICQ8ICQkbSA+PiAkQC5uZXcgfHwgZXhpdCAxOyBcCiAJZG9uZQpAQCAt
NDY1LDcgKzQ2OCw3IEBAIHN5bWluZm8ubHN0OiBnZW5zeW1pbmZvLnNoIGtlcm5lbF9zeW1zLmxz
dCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS9leHRyYV9kZXBzLmxzCiBtb2RkZXAubHN0OiBzeW1p
bmZvLmxzdCBnZW5tb2RkZXAuYXdrIHZpZGVvLmxzdAogCWNhdCAkPCB8IHNvcnQgfCAkKEFXSykg
LWYgJChzcmNkaXIpL2dlbm1vZGRlcC5hd2sgPiAkQCB8fCAocm0gLWYgJEA7IGV4aXQgMSkKIHBs
YXRmb3JtX0RBVEEgKz0gbW9kZGVwLmxzdAotQ0xFQU5GSUxFUyArPSBjb25maWcubG9nIHN5bWlu
Zm8ubHN0IG1vZGRlcC5sc3QKK0NMRUFORklMRVMgKz0gY29uZmlnLmxvZyBzeW1pbmZvLmxzdCBt
b2RkZXAubHN0IGV4dHJhX2RlcHMubHN0CiAKICQoTU9EX0ZJTEVTKTogJS5tb2QgOiBnZW5tb2Qu
c2ggbW9kZGVwLmxzdCAlLm1vZHVsZSQoRVhFRVhUKSBidWlsZC1ncnViLW1vZHVsZS12ZXJpZmll
ciQoQlVJTERfRVhFRVhUKQogCVRBUkdFVF9PQkoyRUxGPUBUQVJHRVRfT0JKMkVMRkAgc2ggJF4g
JEAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9N
YWtlZmlsZS5jb3JlLmRlZgppbmRleCAxNTcxNDIxZDcuLjE0MmZhZWZmMCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgpAQCAtMjU5NCw0ICsyNTk0LDUgQEAgbW9kdWxlID0gewogICBuYW1lID0gYmxpOwogICBl
ZmkgPSBjb21tYW5kcy9ibGkuYzsKICAgZW5hYmxlID0gZWZpOworICBkZXBlbmRzID0gcGFydF9n
cHQ7CiB9OwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2V4dHJhX2RlcHMubHN0IGIvZ3J1Yi1jb3Jl
L2V4dHJhX2RlcHMubHN0CmRlbGV0ZWQgZmlsZSBtb2RlIDEwMDY0NAppbmRleCBmNDRhZDZhMGMu
LjAwMDAwMDAwMAotLS0gYS9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKKysrIC9kZXYvbnVsbApA
QCAtMSArMCwwIEBACi1kZXBlbmRzIGJsaSBwYXJ0X2dwdApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2dlbm1vZGRlcC5hd2sgYi9ncnViLWNvcmUvZ2VubW9kZGVwLmF3awppbmRleCBjYzk4N2E1M2Eu
LmFiNDU3Y2IyYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2dlbm1vZGRlcC5hd2sKKysrIGIvZ3J1
Yi1jb3JlL2dlbm1vZGRlcC5hd2sKQEAgLTM1LDcgKzM1LDcgQEAgQkVHSU4gewogICAgIGZvciAo
aSA9IDM7IGkgPD0gTkY7IGkrKykgewogICAgICAgbW9kdGFiWyQyXSA9IG1vZHRhYlskMl0gIiAi
ICRpOwogICAgIH0KLSAgfQorICB9IGVsc2UgaWYgKCQxID09ICIiKSB7fSAjU2tpcCBlbXB0eSBs
aW5lcwogICBlbHNlIHsKICAgICBwcmludGYgImVycm9yOiAldTogdW5yZWNvZ25pemVkIGlucHV0
IGZvcm1hdFxuIiwgTlIgPiIvZGV2L3N0ZGVyciI7CiAgICAgZXJyb3IrKzsKLS0gCjIuNDQuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
