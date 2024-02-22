Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7733BC54788
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 13:33:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rd9C2-0005Lo-Vl; Thu, 22 Feb 2024 08:32:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rd9C1-0005LP-Ku
 for grub-devel@gnu.org; Thu, 22 Feb 2024 08:32:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rd9Bx-0004a9-QE
 for grub-devel@gnu.org; Thu, 22 Feb 2024 08:32:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1708608769;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/Cyx06aavqau3xbT4L8gu5DNLUdf9WWjnXhGG76rH/c=;
 b=MFpY3KQcourZhsX7bbetT+Y2NxIdNuWMJIOMLLLZ0sijf/Ch1pKpt1iekOhzaLzaO7nyfP
 xPfpLhusL6fIbp+Y61ilgn414ERN/ZlIUoQca9qRodmJBIrhF9G71M2OXW25Sr6lfjKoK5
 S3lM6XQ2SubYG13UY1LvqoNrP5jd8N8=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-61-IzrK5fiJOeigiv3O8LQ8Kw-1; Thu, 22 Feb 2024 08:32:45 -0500
X-MC-Unique: IzrK5fiJOeigiv3O8LQ8Kw-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.rdu2.redhat.com
 [10.11.54.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 5B210870823;
 Thu, 22 Feb 2024 13:32:45 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.194.225])
 by smtp.corp.redhat.com (Postfix) with ESMTP id B97D240C94A7;
 Thu, 22 Feb 2024 13:32:43 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Oliver Steffen <osteffen@redhat.com>, Olaf Hering <olaf@aepfle.de>,
 mate.kukri@canonical.com, Daniel Kiper <dkiper@net-space.pl>,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Subject: [RFC PATCH] Track explicit module dependencies in Makefile.core.def
Date: Thu, 22 Feb 2024 14:32:31 +0100
Message-ID: <20240222133231.145786-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.2
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.002,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
LWJ5OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KLS0tCiAuZ2l0aWdub3Jl
ICAgICAgICAgICAgICAgICAgfCAxIC0KIGNvbmYvTWFrZWZpbGUuY29tbW9uICAgICAgICB8IDEg
KwogZ2VudHBsLnB5ICAgICAgICAgICAgICAgICAgIHwgNyArKysrKysrCiBncnViLWNvcmUvTWFr
ZWZpbGUuYW0gICAgICAgfCA3ICsrKysrLS0KIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8
IDEgKwogZ3J1Yi1jb3JlL2V4dHJhX2RlcHMubHN0ICAgIHwgMSAtCiBncnViLWNvcmUvZ2VubW9k
ZGVwLmF3ayAgICAgfCAyICstCiA3IGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDUg
ZGVsZXRpb25zKC0pCiBkZWxldGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2V4dHJhX2RlcHMubHN0
CgpkaWZmIC0tZ2l0IGEvLmdpdGlnbm9yZSBiLy5naXRpZ25vcmUKaW5kZXggNGQwZGZiNzAwLi4x
MWZjZWNmNWMgMTAwNjQ0Ci0tLSBhLy5naXRpZ25vcmUKKysrIGIvLmdpdGlnbm9yZQpAQCAtMTEs
NyArMTEsNiBAQAogKi5pbWcKICoubG9nCiAqLmxzdAotIS9ncnViLWNvcmUvZXh0cmFfZGVwcy5s
c3QKICoubWFya2VyCiAqLm1vZAogKi5vCmRpZmYgLS1naXQgYS9jb25mL01ha2VmaWxlLmNvbW1v
biBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCmluZGV4IGI4ZjIxNmY2Yy4uYzYwZjU1Mzg2IDEwMDY0
NAotLS0gYS9jb25mL01ha2VmaWxlLmNvbW1vbgorKysgYi9jb25mL01ha2VmaWxlLmNvbW1vbgpA
QCAtMTExLDYgKzExMSw3IEBAIE1PRF9GSUxFUyA9CiBNT0RVTEVfRklMRVMgPQogTUFSS0VSX0ZJ
TEVTID0KIEtFUk5FTF9IRUFERVJfRklMRVMgPQorRVhUUkFfREVQUyA9CiAKIGJpbl9TQ1JJUFRT
ID0KIGJpbl9QUk9HUkFNUyA9CmRpZmYgLS1naXQgYS9nZW50cGwucHkgYi9nZW50cGwucHkKaW5k
ZXggYmZhYjIxMTNhLi4zYjEyZWNhNmMgMTAwNjQ0Ci0tLSBhL2dlbnRwbC5weQorKysgYi9nZW50
cGwucHkKQEAgLTYzMSw2ICs2MzEsOSBAQCBkZWYgcGxhdGZvcm1fdmFsdWVzKGRlZm4sIHBsYXRm
b3JtLCBzdWZmaXgpOgogZGVmIGV4dHJhX2Rpc3QoZGVmbik6CiAgICAgcmV0dXJuIGZvcmVhY2hf
dmFsdWUoZGVmbiwgImV4dHJhX2Rpc3QiLCBsYW1iZGEgdmFsdWU6IHZhbHVlICsgIiAiKQogCitk
ZWYgZXh0cmFfZGVwKGRlZm4pOgorICAgIHJldHVybiBmb3JlYWNoX3ZhbHVlKGRlZm4sICJkZXBl
bmRzIiwgbGFtYmRhIHZhbHVlOiB2YWx1ZSArICIgIikKKwogZGVmIHBsYXRmb3JtX3NvdXJjZXMo
ZGVmbiwgcCk6IHJldHVybiBwbGF0Zm9ybV92YWx1ZXMoZGVmbiwgcCwgIiIpCiBkZWYgcGxhdGZv
cm1fbm9kaXN0X3NvdXJjZXMoZGVmbiwgcCk6IHJldHVybiBwbGF0Zm9ybV92YWx1ZXMoZGVmbiwg
cCwgIl9ub2Rpc3QiKQogCkBAIC02OTksNiArNzAyLDEwIEBAIGRlZiBtb2R1bGUoZGVmbiwgcGxh
dGZvcm0pOgogICAgIGd2YXJfYWRkKCJNT0RfRklMRVMiLCBuYW1lICsgIi5tb2QiKQogICAgIGd2
YXJfYWRkKCJNQVJLRVJfRklMRVMiLCBuYW1lICsgIi5tYXJrZXIiKQogICAgIGd2YXJfYWRkKCJD
TEVBTkZJTEVTIiwgbmFtZSArICIubWFya2VyIikKKworICAgIGZvciBkZXAgaW4gZGVmbi5maW5k
X2FsbCgiZGVwZW5kcyIpOgorICAgICAgICBndmFyX2FkZCgiRVhUUkFfREVQUyIsICJkZXBlbmRz
ICIgKyBuYW1lICsgIiAiICsgZGVwICsgIjoiKQorCiAgICAgb3V0cHV0KCIiIgogIiIiICsgbmFt
ZSArICIiIi5tYXJrZXI6ICQoIiIiICsgY25hbWUoZGVmbikgKyAiIiJfU09VUkNFUykgJChub2Rp
c3RfIiIiICsgY25hbWUoZGVmbikgKyAiIiJfU09VUkNFUykKIAkkKFRBUkdFVF9DUFApIC1ER1JV
Ql9MU1RfR0VORVJBVE9SICQoQ1BQRkxBR1NfTUFSS0VSKSAkKERFRlMpICQoREVGQVVMVF9JTkNM
VURFUykgJChJTkNMVURFUykgJCgiIiIgKyBjbmFtZShkZWZuKSArICIiIl9DUFBGTEFHUykgJChD
UFBGTEFHUykgJF4gPiAkQC5uZXcgfHwgKHJtIC1mICRAOyBleGl0IDEpCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvTWFrZWZpbGUuYW0gYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0KaW5kZXggZjE4NTUw
YzFjLi41ZGYzNjc0NGUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5hbQorKysgYi9n
cnViLWNvcmUvTWFrZWZpbGUuYW0KQEAgLTQ1NCw3ICs0NTQsMTAgQEAgY3J5cHRvLmxzdDogJChz
cmNkaXIpL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvY3J5cHRvLmxzdAogcGxhdGZvcm1fREFU
QSArPSBjcnlwdG8ubHN0CiBDTEVBTkZJTEVTICs9IGNyeXB0by5sc3QKIAotc3ltaW5mby5sc3Q6
IGdlbnN5bWluZm8uc2gga2VybmVsX3N5bXMubHN0ICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2V4
dHJhX2RlcHMubHN0ICQoTU9EVUxFX0ZJTEVTKQorZXh0cmFfZGVwcy5sc3Q6CisJQGVjaG8gJChF
WFRSQV9ERVBTKSB8IHNlZCAicy9ccyo6XHMqL1xuL2ciID4gJEAKKworc3ltaW5mby5sc3Q6IGdl
bnN5bWluZm8uc2gga2VybmVsX3N5bXMubHN0IGV4dHJhX2RlcHMubHN0ICQoTU9EVUxFX0ZJTEVT
KQogCWNhdCBrZXJuZWxfc3ltcy5sc3QgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvZXh0cmFfZGVw
cy5sc3QgPiAkQC5uZXcKIAlmb3IgbSBpbiAkKE1PRFVMRV9GSUxFUyk7IGRvIFwKIAkgIHNoICQ8
ICQkbSA+PiAkQC5uZXcgfHwgZXhpdCAxOyBcCkBAIC00NjUsNyArNDY4LDcgQEAgc3ltaW5mby5s
c3Q6IGdlbnN5bWluZm8uc2gga2VybmVsX3N5bXMubHN0ICQodG9wX3NyY2RpcikvZ3J1Yi1jb3Jl
L2V4dHJhX2RlcHMubHMKIG1vZGRlcC5sc3Q6IHN5bWluZm8ubHN0IGdlbm1vZGRlcC5hd2sgdmlk
ZW8ubHN0CiAJY2F0ICQ8IHwgc29ydCB8ICQoQVdLKSAtZiAkKHNyY2RpcikvZ2VubW9kZGVwLmF3
ayA+ICRAIHx8IChybSAtZiAkQDsgZXhpdCAxKQogcGxhdGZvcm1fREFUQSArPSBtb2RkZXAubHN0
Ci1DTEVBTkZJTEVTICs9IGNvbmZpZy5sb2cgc3ltaW5mby5sc3QgbW9kZGVwLmxzdAorQ0xFQU5G
SUxFUyArPSBjb25maWcubG9nIHN5bWluZm8ubHN0IG1vZGRlcC5sc3QgZXh0cmFfZGVwcy5sc3QK
IAogJChNT0RfRklMRVMpOiAlLm1vZCA6IGdlbm1vZC5zaCBtb2RkZXAubHN0ICUubW9kdWxlJChF
WEVFWFQpIGJ1aWxkLWdydWItbW9kdWxlLXZlcmlmaWVyJChCVUlMRF9FWEVFWFQpCiAJVEFSR0VU
X09CSjJFTEY9QFRBUkdFVF9PQkoyRUxGQCBzaCAkXiAkQApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDE1
NzE0MjFkNy4uMTQyZmFlZmYwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yNTk0LDQgKzI1OTQsNSBA
QCBtb2R1bGUgPSB7CiAgIG5hbWUgPSBibGk7CiAgIGVmaSA9IGNvbW1hbmRzL2JsaS5jOwogICBl
bmFibGUgPSBlZmk7CisgIGRlcGVuZHMgPSBwYXJ0X2dwdDsKIH07CmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvZXh0cmFfZGVwcy5sc3QgYi9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKZGVsZXRlZCBm
aWxlIG1vZGUgMTAwNjQ0CmluZGV4IGY0NGFkNmEwYy4uMDAwMDAwMDAwCi0tLSBhL2dydWItY29y
ZS9leHRyYV9kZXBzLmxzdAorKysgL2Rldi9udWxsCkBAIC0xICswLDAgQEAKLWRlcGVuZHMgYmxp
IHBhcnRfZ3B0CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZ2VubW9kZGVwLmF3ayBiL2dydWItY29y
ZS9nZW5tb2RkZXAuYXdrCmluZGV4IGNjOTg3YTUzYS4uYWI0NTdjYjJiIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvZ2VubW9kZGVwLmF3aworKysgYi9ncnViLWNvcmUvZ2VubW9kZGVwLmF3awpAQCAt
MzUsNyArMzUsNyBAQCBCRUdJTiB7CiAgICAgZm9yIChpID0gMzsgaSA8PSBORjsgaSsrKSB7CiAg
ICAgICBtb2R0YWJbJDJdID0gbW9kdGFiWyQyXSAiICIgJGk7CiAgICAgfQotICB9CisgIH0gZWxz
ZSBpZiAoJDEgPT0gIiIpIHt9ICNTa2lwIGVtcHR5IGxpbmVzCiAgIGVsc2UgewogICAgIHByaW50
ZiAiZXJyb3I6ICV1OiB1bnJlY29nbml6ZWQgaW5wdXQgZm9ybWF0XG4iLCBOUiA+Ii9kZXYvc3Rk
ZXJyIjsKICAgICBlcnJvcisrOwotLSAKMi40My4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
