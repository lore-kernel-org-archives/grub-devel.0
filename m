Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCA80CAC5AC
	for <grub-devel@archiver.kernel.org>; Tue, 23 Sep 2025 23:34:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1CW1-0004wh-QE; Tue, 23 Sep 2025 19:33:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v1CVz-0004wM-J9
 for grub-devel@gnu.org; Tue, 23 Sep 2025 19:33:43 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v1CVx-0007zd-5N
 for grub-devel@gnu.org; Tue, 23 Sep 2025 19:33:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758670417;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kQaPlJdN63yQ+7jVJnWOt3/8uji+R4SykCcryUBhYHw=;
 b=CTwuHgX3c4phKoMH7hUT9VWpwELGLu06VkudQtj7tmesTa/sWYcijixk7wbi/gw0tol7WV
 OJIaOo8tzKyKeAvHHv2DKV0nmtCOXxdVAEwyfyoWhpVcyBAsk8qpHkQuEpHEodiFndvQff
 ycRoIZIZISEWAuM+A2/yZIQtDjsHYe4=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-64-XXeJDfqUOHy4texrKvjz_A-1; Tue,
 23 Sep 2025 19:33:36 -0400
X-MC-Unique: XXeJDfqUOHy4texrKvjz_A-1
X-Mimecast-MFC-AGG-ID: XXeJDfqUOHy4texrKvjz_A_1758670415
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BBA2B1956095
 for <grub-devel@gnu.org>; Tue, 23 Sep 2025 23:33:35 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.2])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1239219560B1
 for <grub-devel@gnu.org>; Tue, 23 Sep 2025 23:33:34 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH v2 2/2] Include function name on debug and error print
 functions
Date: Tue, 23 Sep 2025 17:33:32 -0600
Message-ID: <20250923233332.2748851-2-lsandova@redhat.com>
In-Reply-To: <20250923233332.2748851-1-lsandova@redhat.com>
References: <20250923233332.2748851-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pTiAsbKze0dT8uZyDOCz1RmjJL5uO_6CK_E8wgjDOz0_1758670415
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.442,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

V2l0aCB0aGUgZm9sbG93aW5nIGNoYW5nZSwgd2Ugc2VlIHN0YW5kYXJkIChncnViX2RwcmludGYp
IGFuZAplcnJvciAoZ3J1Yl9lcnJvcikgbG9ncyB3aXRoIHRoZSBmdW5jdGlvbiBuYW1lIGVtYmVk
ZGVkIChzZWUgYmVsb3cpCmludG8gdGhlIGxvZyB3aGljaCBpcyBwYXJ0aWN1bGFyIHVzZWZ1bCB3
aGVuIGRlYnVnZ2luZwoKICAgIGNvbW1hbmRzL2VmaS90cG0uYzpncnViX3RwbV9tZWFzdXJlOjI4
MTp0cG06IGxvZ19ldmVudCwgcGNyID0gOCwgc2l6ZSA9IDB4YiwKCkluY2x1ZGluZyBvbmUgbW9y
ZSBmaWVsZCBvbiB0aGUgcHJpbnQgbG9nIGltcGFjdHMgdGhlIGJpbmFyeSBzaXplcwphbmQgaW4g
dHVybiB0aGVpciByZXNwZWN0aXZlIGRpc3RybyBwYWNrYWdlczsgZm9yIEZlZG9yYSBycG0gcGFj
a2FnZXMKdGhlIGluY3JlYXNlIGlzIDIwayBhcHByb3hpbWF0ZWx5LgoKU2lnbmVkLW9mZi1ieTog
TGVvIFNhbmRvdmFsIDxsc2FuZG92YUByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2Vy
ci5jICB8IDQgKystLQogZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgNCArKy0tCiBpbmNsdWRlL2dy
dWIvZXJyLmggICAgfCA2ICsrKy0tLQogaW5jbHVkZS9ncnViL21pc2MuaCAgIHwgNSArKystLQog
NCBmaWxlcyBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL2Vyci5jIGIvZ3J1Yi1jb3JlL2tlcm4vZXJyLmMKaW5kZXgg
YWViZmUwY2Y4My4uYmEwNGI1N2ZiNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZXJyLmMK
KysrIGIvZ3J1Yi1jb3JlL2tlcm4vZXJyLmMKQEAgLTM4LDE0ICszOCwxNCBAQCBzdGF0aWMgaW50
IGdydWJfZXJyb3Jfc3RhY2tfYXNzZXJ0OwogI2VuZGlmCiAKIGdydWJfZXJyX3QKLWdydWJfZXJy
b3IgKGdydWJfZXJyX3QgbiwgY29uc3QgY2hhciAqZmlsZSwgY29uc3QgaW50IGxpbmUsIGNvbnN0
IGNoYXIgKmZtdCwgLi4uKQorZ3J1Yl9lcnJvciAoZ3J1Yl9lcnJfdCBuLCBjb25zdCBjaGFyICpm
aWxlLCBjb25zdCBjaGFyICpmdW5jdGlvbiwgY29uc3QgaW50IGxpbmUsIGNvbnN0IGNoYXIgKmZt
dCwgLi4uKQogewogICB2YV9saXN0IGFwOwogICBpbnQgbTsKIAogICBncnViX2Vycm5vID0gbjsK
IAotICBtID0gZ3J1Yl9zbnByaW50ZiAoZ3J1Yl9lcnJtc2csIHNpemVvZiAoZ3J1Yl9lcnJtc2cp
LCAiJXM6JWQ6IiwgZmlsZSwgbGluZSk7CisgIG0gPSBncnViX3NucHJpbnRmIChncnViX2Vycm1z
Zywgc2l6ZW9mIChncnViX2Vycm1zZyksICIlczolczolZDoiLCBmaWxlLCBmdW5jdGlvbiwgbGlu
ZSk7CiAgIGlmIChtIDwgMCkKICAgICBtID0gMDsKIApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tl
cm4vbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCmluZGV4IDI1OGY5MTg5MzUuLmI5YWM4
NmMxODYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL21pc2MuYworKysgYi9ncnViLWNvcmUv
a2Vybi9taXNjLmMKQEAgLTIzMSwxNCArMjMxLDE0IEBAIGdydWJfZGVidWdfZW5hYmxlZCAoY29u
c3QgY2hhciAqIGNvbmRpdGlvbikKIH0KIAogdm9pZAotZ3J1Yl9yZWFsX2RwcmludGYgKGNvbnN0
IGNoYXIgKmZpbGUsIGNvbnN0IGludCBsaW5lLCBjb25zdCBjaGFyICpjb25kaXRpb24sCitncnVi
X3JlYWxfZHByaW50ZiAoY29uc3QgY2hhciAqZmlsZSwgY29uc3QgY2hhciAqZnVuY3Rpb24sIGNv
bnN0IGludCBsaW5lLCBjb25zdCBjaGFyICpjb25kaXRpb24sCiAJCSAgIGNvbnN0IGNoYXIgKmZt
dCwgLi4uKQogewogICB2YV9saXN0IGFyZ3M7CiAKICAgaWYgKGdydWJfZGVidWdfZW5hYmxlZCAo
Y29uZGl0aW9uKSkKICAgICB7Ci0gICAgICBncnViX3ByaW50ZiAoIiVzOiVkOiVzOiAiLCBmaWxl
LCBsaW5lLCBjb25kaXRpb24pOworICAgICAgZ3J1Yl9wcmludGYgKCIlczolczolZDolczogIiwg
ZmlsZSwgZnVuY3Rpb24sIGxpbmUsIGNvbmRpdGlvbik7CiAgICAgICB2YV9zdGFydCAoYXJncywg
Zm10KTsKICAgICAgIGdydWJfdnByaW50ZiAoZm10LCBhcmdzKTsKICAgICAgIHZhX2VuZCAoYXJn
cyk7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZXJyLmggYi9pbmNsdWRlL2dydWIvZXJyLmgK
aW5kZXggNzUzMGY1OGIyOS4uNjM3OWE2YmFmOCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Vy
ci5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lcnIuaApAQCAtODgsMTAgKzg4LDEwIEBAIHN0cnVjdCBn
cnViX2Vycm9yX3NhdmVkCiBleHRlcm4gZ3J1Yl9lcnJfdCBFWFBPUlRfVkFSKGdydWJfZXJybm8p
OwogZXh0ZXJuIGNoYXIgRVhQT1JUX1ZBUihncnViX2Vycm1zZylbR1JVQl9NQVhfRVJSTVNHXTsK
IAotZ3J1Yl9lcnJfdCBFWFBPUlRfRlVOQyhncnViX2Vycm9yKSAoZ3J1Yl9lcnJfdCBuLCBjb25z
dCBjaGFyICpmaWxlLCBjb25zdCBpbnQgbGluZSwgY29uc3QgY2hhciAqZm10LCAuLi4pCi0JX19h
dHRyaWJ1dGVfXyAoKGZvcm1hdCAoR05VX1BSSU5URiwgNCwgNSkpKTsKK2dydWJfZXJyX3QgRVhQ
T1JUX0ZVTkMoZ3J1Yl9lcnJvcikgKGdydWJfZXJyX3QgbiwgY29uc3QgY2hhciAqZmlsZSwgY29u
c3QgY2hhciAqZnVuY3Rpb24sIGNvbnN0IGludCBsaW5lLCBjb25zdCBjaGFyICpmbXQsIC4uLikK
KwlfX2F0dHJpYnV0ZV9fICgoZm9ybWF0IChHTlVfUFJJTlRGLCA1LCA2KSkpOwogCi0jZGVmaW5l
IGdydWJfZXJyb3IobiwgZm10LCAuLi4pIGdydWJfZXJyb3IgKG4sIF9fRklMRV9fLCBfX0xJTkVf
XywgZm10LCAjI19fVkFfQVJHU19fKQorI2RlZmluZSBncnViX2Vycm9yKG4sIGZtdCwgLi4uKSBn
cnViX2Vycm9yIChuLCBfX0ZJTEVfXywgX19GVU5DVElPTl9fLCBfX0xJTkVfXywgZm10LCAjI19f
VkFfQVJHU19fKQogCiAKIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9mYXRhbCkgKGNvbnN0IGNoYXIg
KmZtdCwgLi4uKSBfX2F0dHJpYnV0ZV9fICgobm9yZXR1cm4pKTsKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9taXNjLmggYi9pbmNsdWRlL2dydWIvbWlzYy5oCmluZGV4IDk1MjJkNzMwNWEuLjBk
MmJhYjdkZDcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9taXNjLmgKKysrIGIvaW5jbHVkZS9n
cnViL21pc2MuaApAQCAtMzUsNyArMzUsNyBAQAogI2RlZmluZSBBUlJBWV9TSVpFKGFycmF5KSAo
c2l6ZW9mIChhcnJheSkgLyBzaXplb2YgKGFycmF5WzBdKSkKICNkZWZpbmUgQ09NUElMRV9USU1F
X0FTU0VSVChjb25kKSBzd2l0Y2ggKDApIHsgY2FzZSAxOiBjYXNlICEoY29uZCk6IDsgfQogCi0j
ZGVmaW5lIGdydWJfZHByaW50Zihjb25kaXRpb24sIC4uLikgZ3J1Yl9yZWFsX2RwcmludGYoR1JV
Ql9GSUxFLCBfX0xJTkVfXywgY29uZGl0aW9uLCBfX1ZBX0FSR1NfXykKKyNkZWZpbmUgZ3J1Yl9k
cHJpbnRmKGNvbmRpdGlvbiwgLi4uKSBncnViX3JlYWxfZHByaW50ZihHUlVCX0ZJTEUsIF9fRlVO
Q1RJT05fXywgX19MSU5FX18sIGNvbmRpdGlvbiwgX19WQV9BUkdTX18pCiAKIHZvaWQgKkVYUE9S
VF9GVU5DKGdydWJfbWVtbW92ZSkgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9z
aXplX3Qgbik7CiBjaGFyICpFWFBPUlRfRlVOQyhncnViX3N0cmNweSkgKGNoYXIgKmRlc3QsIGNv
bnN0IGNoYXIgKnNyYyk7CkBAIC00MTMsOSArNDEzLDEwIEBAIGdydWJfcHV0cyAoY29uc3QgY2hh
ciAqcykKIGludCBFWFBPUlRfRlVOQyhncnViX3B1dHNfKSAoY29uc3QgY2hhciAqcyk7CiBpbnQg
RVhQT1JUX0ZVTkMoZ3J1Yl9kZWJ1Z19lbmFibGVkKSAoY29uc3QgY2hhciAqY29uZGl0aW9uKTsK
IHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9yZWFsX2RwcmludGYpIChjb25zdCBjaGFyICpmaWxlLAor
CQkJCSAgICAgY29uc3QgY2hhciAqZnVuY3Rpb24sCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgY29uc3QgaW50IGxpbmUsCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgY29uc3QgY2hhciAqY29uZGl0aW9uLAotICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIGNvbnN0IGNoYXIgKmZtdCwgLi4uKSBfX2F0dHJpYnV0ZV9fICgoZm9ybWF0
IChHTlVfUFJJTlRGLCA0LCA1KSkpOworICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGNvbnN0IGNoYXIgKmZtdCwgLi4uKSBfX2F0dHJpYnV0ZV9fICgoZm9ybWF0IChHTlVfUFJJ
TlRGLCA1LCA2KSkpOwogaW50IEVYUE9SVF9GVU5DKGdydWJfcHJpbnRmKSAoY29uc3QgY2hhciAq
Zm10LCAuLi4pIF9fYXR0cmlidXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDEsIDIpKSk7CiBp
bnQgRVhQT1JUX0ZVTkMoZ3J1Yl9wcmludGZfKSAoY29uc3QgY2hhciAqZm10LCAuLi4pIF9fYXR0
cmlidXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDEsIDIpKSk7CiBpbnQgRVhQT1JUX0ZVTkMo
Z3J1Yl92cHJpbnRmKSAoY29uc3QgY2hhciAqZm10LCB2YV9saXN0IGFyZ3MpOwotLSAKMi41MC4x
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
