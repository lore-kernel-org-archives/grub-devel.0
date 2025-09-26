Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C0BECAC5B8
	for <grub-devel@archiver.kernel.org>; Fri, 26 Sep 2025 23:06:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2HVA-0001na-8w; Fri, 26 Sep 2025 19:05:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v2HV8-0001mk-TP
 for grub-devel@gnu.org; Fri, 26 Sep 2025 19:05:18 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v2HUq-0007nJ-Pr
 for grub-devel@gnu.org; Fri, 26 Sep 2025 19:05:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758927894;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Kesv+B9wzs2d4Pg+feddwUaeLYOHWuIyE/eiB5OwRn8=;
 b=PosMWfTAOuZo7HTrsHN9ZKzXXv0ji6AEsR279oeGRSmmygV/MACD65K2GrZWhr23c3o6Ua
 UOfg8mwGksksBJOiWPP0rUuBeGwxuImaz4pFupssM74cLlqpo7MYPV/zMyBqbmychOwWgm
 PNifyCOpIj8gsi1H8zsHnoISij/mUlY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-130-8jtCj_0mO6yGB-8WQtITQw-1; Fri,
 26 Sep 2025 19:04:52 -0400
X-MC-Unique: 8jtCj_0mO6yGB-8WQtITQw-1
X-Mimecast-MFC-AGG-ID: 8jtCj_0mO6yGB-8WQtITQw_1758927891
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 246B41800452
 for <grub-devel@gnu.org>; Fri, 26 Sep 2025 23:04:51 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.56])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4B41419560A2
 for <grub-devel@gnu.org>; Fri, 26 Sep 2025 23:04:49 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH] memtools: add lsmemregions command
Date: Fri, 26 Sep 2025 17:04:48 -0600
Message-ID: <20250926230448.572629-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rDGwgPGYZUYAtP_R6QKkzIrx1jIpOvUYQRh0dTxNG9c_1758927891
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UHJpbnRzIG1lbW9yeSByZWdpb25zIGdlbmVyYWwgaW5mb3JtYXRpb24gaW5jbHVkaW5nIHNpemUs
IG51bWJlciBvZgpibG9ja3MsIHRvdGFsIGZyZWUgYW5kIHRvdGFsIGFsbG9jYXRlZCBtZW1vcnkg
cGVyIHJlZ2lvbi4gVGhlIHJlYXNvbgpiZWhpbmQgaXMgdG8gaGF2ZSBhIHRvb2wgdGhhdCBzaG93
cyBnZW5lcmFsIGluZm9ybWF0aW9uIGFib3V0IHJlZ2lvbnMKYW5kIGhvdyBmcmFnbWVudGVkIHRo
ZSBtZW1vcnkgaXMgYXQgc29tZSBwYXJ0aWN1bGFyIHRpbWUuCgpCZWxvdyBpcyBhbiBleGFtcGxl
IHNob3dpbmcgaG93IHRoaXMgdG9vbCBiZWZvcmUgYW5kIGFmdGVyIG1lbW9yeQpzdHJlc3MuCgog
ICAgZ3J1Yj4gbHNtZW1yZWdpb25zCgogICAgUmVnaW9uIDB4NzhmNmUwMDAgKHNpemUgMzM1NTQz
NjggYmxvY2tzIDEwNDg1NzQgZnJlZSAyNzMyNTQ3MiBhbGxvYyA2MjMyNzY4KQoKICAgID4gc3Ry
ZXNzX2JpZ19hbGxvY2F0aW9ucwogICAgLi4uCgogICAgZ3J1Yj4gbHNtZW1yZWdpb25zCgogICAg
UmVnaW9uIDB4N2FmOGUwMDAgKHNpemUgNDAzMiBibG9ja3MgMTI2IGZyZWUgMjcyMCBhbGxvYyAx
MzEyKQogICAgUmVnaW9uIDB4ODBjMDAwIChzaXplIDgxODU2IGJsb2NrcyAyNTU4IGZyZWUgODE4
NTYgYWxsb2MgMCkKICAgIFJlZ2lvbiAweDdkMTY1MDAwIChzaXplIDE2Nzg3MiBibG9ja3MgNTI0
NiBmcmVlIDE2Nzg3MiBhbGxvYyAwKQogICAgUmVnaW9uIDB4N2QwYmYwMDAgKHNpemUgNjU1Mjk2
IGJsb2NrcyAyMDQ3OCBmcmVlIDY1NTI5NiBhbGxvYyAwKQogICAgUmVnaW9uIDB4N2VlMDAwMDAg
KHNpemUgMTMzMTEzNiBibG9ja3MgNDE1OTggZnJlZSAxMzMxMTM2IGFsbG9jIDApCiAgICBSZWdp
b24gMHgxMDAwMDAgKHNpemUgNzM4NTAyNCBibG9ja3MgMjMwNzgyIGZyZWUgNzM4NTAyNCBhbGxv
YyAwKQogICAgUmVnaW9uIDB4N2FmOTUwMDAgKHNpemUgMjUzODI4NDggYmxvY2tzIDc5MzIxNCBm
cmVlIDI1MzgyODQ4IGFsbG9jIDApCiAgICBSZWdpb24gMHgxNzgwMDAwIChzaXplIDIwMzgzNTc5
NTIgYmxvY2tzIDYzNjk4Njg2IGZyZWUgMjA3NzUxNzUzNiBhbGxvYyA1NDQ1NTY4KQoKU2lnbmVk
LW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2FuZG92YUByZWRoYXQuY29tPgotLS0KIGdydWItY29y
ZS9jb21tYW5kcy9tZW10b29scy5jIHwgMTcgKysrKysrKysrKysrKysrLQogZ3J1Yi1jb3JlL2tl
cm4vbW0uYyAgICAgICAgICAgfCAzNyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KwogaW5jbHVkZS9ncnViL21tLmggICAgICAgICAgICAgfCAgMSArCiAzIGZpbGVzIGNoYW5nZWQs
IDU0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
Y29tbWFuZHMvbWVtdG9vbHMuYyBiL2dydWItY29yZS9jb21tYW5kcy9tZW10b29scy5jCmluZGV4
IGFlMGE5YmVjMzUuLjA4Mjk5NDlkYmMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9t
ZW10b29scy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9tZW10b29scy5jCkBAIC01Myw2ICs1
MywxOCBAQCBncnViX2NtZF9sc2ZyZWVtZW0gKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0
ZV9fICgodW51c2VkKSksCiAgIHJldHVybiAwOwogfQogCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1
Yl9jbWRfbHNtZW1yZWdpb25zIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVu
dXNlZCkpLAorCQkgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAorCQkgY2hhciAq
KmFyZ3MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQorCit7CisjaWZuZGVmIEdSVUJfTUFDSElO
RV9FTVUKKyAgZ3J1Yl9tbV9kdW1wX3JlZ2lvbnMgKCk7CisjZW5kaWYKKworICByZXR1cm4gMDsK
K30KIAogc3RhdGljIGdydWJfZXJyX3QKIGdydWJfY21kX3N0cmVzc19iaWdfYWxsb2NzIChncnVi
X2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLApAQCAtMTMyLDcgKzE0NCw3
IEBAIGdydWJfY21kX3N0cmVzc19iaWdfYWxsb2NzIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRy
aWJ1dGVfXyAoKHVudXNlZCkpLAogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KIAotc3RhdGlj
IGdydWJfY29tbWFuZF90IGNtZF9sc21lbSwgY21kX2xzZnJlZW1lbSwgY21kX3NiYTsKK3N0YXRp
YyBncnViX2NvbW1hbmRfdCBjbWRfbHNtZW0sIGNtZF9sc2ZyZWVtZW0sIGNtZF9sc21lbXJlZ2lv
bnMsIGNtZF9zYmE7CiAKIEdSVUJfTU9EX0lOSVQgKG1lbXRvb2xzKQogewpAQCAtMTQwLDYgKzE1
Miw4IEBAIEdSVUJfTU9EX0lOSVQgKG1lbXRvb2xzKQogCQkJCSAgICAgMCwgTl8oIkxpc3QgZnJl
ZSBhbmQgYWxsb2NhdGVkIG1lbW9yeSBibG9ja3MuIikpOwogICBjbWRfbHNmcmVlbWVtID0gZ3J1
Yl9yZWdpc3Rlcl9jb21tYW5kICgibHNmcmVlbWVtIiwgZ3J1Yl9jbWRfbHNmcmVlbWVtLAogCQkJ
CQkgMCwgTl8oIkxpc3QgZnJlZSBtZW1vcnkgYmxvY2tzLiIpKTsKKyAgY21kX2xzbWVtcmVnaW9u
cyA9IGdydWJfcmVnaXN0ZXJfY29tbWFuZCAoImxzbWVtcmVnaW9ucyIsIGdydWJfY21kX2xzbWVt
cmVnaW9ucywKKwkJCQkJIDAsIE5fKCJMaXN0IG1lbW9yeSByZWdpb25zLiIpKTsKICAgY21kX3Ni
YSA9IGdydWJfcmVnaXN0ZXJfY29tbWFuZCAoInN0cmVzc19iaWdfYWxsb2NzIiwgZ3J1Yl9jbWRf
c3RyZXNzX2JpZ19hbGxvY3MsCiAJCQkJICAgMCwgTl8oIlN0cmVzcyB0ZXN0IGxhcmdlIGFsbG9j
YXRpb25zLiIpKTsKIH0KQEAgLTE0OCw1ICsxNjIsNiBAQCBHUlVCX01PRF9GSU5JIChtZW10b29s
cykKIHsKICAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF9sc21lbSk7CiAgIGdydWJfdW5y
ZWdpc3Rlcl9jb21tYW5kIChjbWRfbHNmcmVlbWVtKTsKKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1h
bmQgKGNtZF9sc21lbXJlZ2lvbnMpOwogICBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAoY21kX3Ni
YSk7CiB9CmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9tbS5jIGIvZ3J1Yi1jb3JlL2tlcm4v
bW0uYwppbmRleCAwMjdhMjVjZDFmLi44MTEyYWY1YTY5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
a2Vybi9tbS5jCisrKyBiL2dydWItY29yZS9rZXJuL21tLmMKQEAgLTc4Niw2ICs3ODYsNDMgQEAg
Z3J1Yl9tbV9kdW1wICh1bnNpZ25lZCBsaW5lbm8pCiAgIGdydWJfcHJpbnRmICgiXG4iKTsKIH0K
IAordm9pZAorZ3J1Yl9tbV9kdW1wX3JlZ2lvbnMgKHZvaWQpCit7CisgIGdydWJfbW1fcmVnaW9u
X3QgcjsKKyAgZ3J1Yl9tbV9oZWFkZXJfdCBwOworICBncnViX3NpemVfdCBudW1fYmxvY2tzLCBz
dW1fZnJlZSwgc3VtX2FsbG9jOworCisgIGZvciAociA9IGdydWJfbW1fYmFzZTsgcjsgciA9IHIt
Pm5leHQpCisgICAgeworICAgICAgbnVtX2Jsb2NrcyA9IDA7CisgICAgICBzdW1fZnJlZSA9IDA7
CisgICAgICBzdW1fYWxsb2MgPSAwOworCisgICAgICBmb3IgKHAgPSAoZ3J1Yl9tbV9oZWFkZXJf
dCkgQUxJR05fVVAgKChncnViX2FkZHJfdCkgKHIgKyAxKSwKKwkJCQkJICAgIEdSVUJfTU1fQUxJ
R04pOworCSAgIChncnViX2FkZHJfdCkgcCA8IChncnViX2FkZHJfdCkgKHIrMSkgKyByLT5zaXpl
OworCSAgIHArKywgbnVtX2Jsb2NrcysrKQorCXsKKwkgIHN3aXRjaCAocC0+bWFnaWMpCisJICAg
IHsKKwkgICAgY2FzZSBHUlVCX01NX0ZSRUVfTUFHSUM6CisJICAgICAgc3VtX2ZyZWUgKz0gcC0+
c2l6ZTsKKwkgICAgICBicmVhazsKKwkgICAgY2FzZSBHUlVCX01NX0FMTE9DX01BR0lDOgorCSAg
ICAgIHN1bV9hbGxvYyArPSBwLT5zaXplOworCSAgICAgIGJyZWFrOworCSAgICB9CisJfQorCisg
ICAgICBncnViX3ByaW50ZiAoIlJlZ2lvbiAlcCAoc2l6ZSAlIiBQUkl1R1JVQl9TSVpFICIgYmxv
Y2tzICUiIFBSSXVHUlVCX1NJWkUgIiBmcmVlICUiIFBSSXVHUlVCX1NJWkUgIiBhbGxvYyAlIiBQ
Ukl1R1JVQl9TSVpFICIpXG5cbiIsCisJCSAgIHIsIHItPnNpemUsIG51bV9ibG9ja3MsIHN1bV9m
cmVlIDw8IEdSVUJfTU1fQUxJR05fTE9HMiwgc3VtX2FsbG9jIDw8IEdSVUJfTU1fQUxJR05fTE9H
Mik7CisKKyAgICB9CisKKyAgZ3J1Yl9wcmludGYgKCJcbiIpOworfQorCiB2b2lkICoKIGdydWJf
ZGVidWdfY2FsbG9jIChjb25zdCBjaGFyICpmaWxlLCBpbnQgbGluZSwgZ3J1Yl9zaXplX3Qgbm1l
bWIsIGdydWJfc2l6ZV90IHNpemUpCiB7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbW0uaCBi
L2luY2x1ZGUvZ3J1Yi9tbS5oCmluZGV4IDUxZWMwYjhmOWIuLjA2OTU2NDg0YzYgMTAwNjQ0Ci0t
LSBhL2luY2x1ZGUvZ3J1Yi9tbS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9tbS5oCkBAIC0xMDAsNiAr
MTAwLDcgQEAgZXh0ZXJuIGludCBFWFBPUlRfVkFSKGdydWJfbW1fZGVidWcpOwogCiB2b2lkIEVY
UE9SVF9GVU5DKGdydWJfbW1fZHVtcF9mcmVlKSAodm9pZCk7CiB2b2lkIEVYUE9SVF9GVU5DKGdy
dWJfbW1fZHVtcCkgKHVuc2lnbmVkIGxpbmVubyk7Cit2b2lkIEVYUE9SVF9GVU5DKGdydWJfbW1f
ZHVtcF9yZWdpb25zKSAodm9pZCk7CiAKICNkZWZpbmUgZ3J1Yl9jYWxsb2Mobm1lbWIsIHNpemUp
CVwKICAgZ3J1Yl9kZWJ1Z19jYWxsb2MgKEdSVUJfRklMRSwgX19MSU5FX18sIG5tZW1iLCBzaXpl
KQotLSAKMi41MC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
