Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1B94C369A2
	for <grub-devel@archiver.kernel.org>; Fri, 11 Apr 2025 22:02:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3MSF-00071I-EH; Fri, 11 Apr 2025 18:02:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u3MSC-000714-CN
 for grub-devel@gnu.org; Fri, 11 Apr 2025 18:02:28 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u3MSA-0003ib-T7
 for grub-devel@gnu.org; Fri, 11 Apr 2025 18:02:28 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1744408944;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=NaQBeICbD5Kw+ptkhVb3phlwrqXaYBD9IQgNo7MwuMg=;
 b=YwM+z0AroBsWtf6quq25YLAREMBohxekKHRoiVgWTwOMpfE6liEbMRGWflvCSu5ZJvClw0
 ph6yxrgaXeNnIgnb3CY0gwUxjtb0V6MKQ+6B/hI9xuCnMPAmNny7phYZoVtKZjVhsot1MV
 EWObj7yv09BFyK3RuirEa7e0wO4Jdq4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-101-NqSCs9k6MUGQusS_yP2ksQ-1; Fri,
 11 Apr 2025 18:01:08 -0400
X-MC-Unique: NqSCs9k6MUGQusS_yP2ksQ-1
X-Mimecast-MFC-AGG-ID: NqSCs9k6MUGQusS_yP2ksQ_1744408868
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BB8881954B36
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 22:01:07 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.68])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 07E42180174E
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 22:01:06 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH 1/2] Include function name on debug traces
Date: Fri, 11 Apr 2025 16:01:04 -0600
Message-ID: <20250411220105.311277-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Se4aDbBTZ6zyER56xK56iMgmCwgiWkNyC8N-W00-GWU_1744408868
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.681,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VG9nZXRoZXIgd2l0aCB0aGUgbGluZSBudW1iZXIsIHRoZSBkZWJ1ZyB0cmFjZSB3aXRoIHRoZSBm
dW5jdGlvbiBuYW1lCnByb3ZpZGVzIGEgYml0IG1vcmUgY29udGV4dCBhbmQgY291bGQgYmUgdXNl
ZnVsIHdoZW4gaW5zcGVjdGluZyBsb2cuCgpTaWduZWQtb2ZmLWJ5OiBMZW8gU2FuZG92YWwgPGxz
YW5kb3ZhQHJlZGhhdC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgNCArKy0tCiBp
bmNsdWRlL2dydWIvbWlzYy5oICAgfCA1ICsrKy0tCiAyIGZpbGVzIGNoYW5nZWQsIDUgaW5zZXJ0
aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNj
LmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKaW5kZXggMmI3OTIyMzkzNS4uOTBjNzFkN2NlYSAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCisrKyBiL2dydWItY29yZS9rZXJuL21p
c2MuYwpAQCAtMjMxLDE0ICsyMzEsMTQgQEAgZ3J1Yl9kZWJ1Z19lbmFibGVkIChjb25zdCBjaGFy
ICogY29uZGl0aW9uKQogfQogCiB2b2lkCi1ncnViX3JlYWxfZHByaW50ZiAoY29uc3QgY2hhciAq
ZmlsZSwgY29uc3QgaW50IGxpbmUsIGNvbnN0IGNoYXIgKmNvbmRpdGlvbiwKK2dydWJfcmVhbF9k
cHJpbnRmIChjb25zdCBjaGFyICpmaWxlLCBjb25zdCBjaGFyICpmdW5jdGlvbiwgY29uc3QgaW50
IGxpbmUsIGNvbnN0IGNoYXIgKmNvbmRpdGlvbiwKIAkJICAgY29uc3QgY2hhciAqZm10LCAuLi4p
CiB7CiAgIHZhX2xpc3QgYXJnczsKIAogICBpZiAoZ3J1Yl9kZWJ1Z19lbmFibGVkIChjb25kaXRp
b24pKQogICAgIHsKLSAgICAgIGdydWJfcHJpbnRmICgiJXM6JWQ6JXM6ICIsIGZpbGUsIGxpbmUs
IGNvbmRpdGlvbik7CisgICAgICBncnViX3ByaW50ZiAoIiVzOiVzOiVkOiVzOiAiLCBmaWxlLCBm
dW5jdGlvbiwgbGluZSwgY29uZGl0aW9uKTsKICAgICAgIHZhX3N0YXJ0IChhcmdzLCBmbXQpOwog
ICAgICAgZ3J1Yl92cHJpbnRmIChmbXQsIGFyZ3MpOwogICAgICAgdmFfZW5kIChhcmdzKTsKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9taXNjLmggYi9pbmNsdWRlL2dydWIvbWlzYy5oCmluZGV4
IGUwODdlN2IzZTguLjg4MWFmNWNhOTggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9taXNjLmgK
KysrIGIvaW5jbHVkZS9ncnViL21pc2MuaApAQCAtMzUsNyArMzUsNyBAQAogI2RlZmluZSBBUlJB
WV9TSVpFKGFycmF5KSAoc2l6ZW9mIChhcnJheSkgLyBzaXplb2YgKGFycmF5WzBdKSkKICNkZWZp
bmUgQ09NUElMRV9USU1FX0FTU0VSVChjb25kKSBzd2l0Y2ggKDApIHsgY2FzZSAxOiBjYXNlICEo
Y29uZCk6IDsgfQogCi0jZGVmaW5lIGdydWJfZHByaW50Zihjb25kaXRpb24sIC4uLikgZ3J1Yl9y
ZWFsX2RwcmludGYoR1JVQl9GSUxFLCBfX0xJTkVfXywgY29uZGl0aW9uLCBfX1ZBX0FSR1NfXykK
KyNkZWZpbmUgZ3J1Yl9kcHJpbnRmKGNvbmRpdGlvbiwgLi4uKSBncnViX3JlYWxfZHByaW50ZihH
UlVCX0ZJTEUsIF9fRlVOQ1RJT05fXywgX19MSU5FX18sIGNvbmRpdGlvbiwgX19WQV9BUkdTX18p
CiAKIHZvaWQgKkVYUE9SVF9GVU5DKGdydWJfbWVtbW92ZSkgKHZvaWQgKmRlc3QsIGNvbnN0IHZv
aWQgKnNyYywgZ3J1Yl9zaXplX3Qgbik7CiBjaGFyICpFWFBPUlRfRlVOQyhncnViX3N0cmNweSkg
KGNoYXIgKmRlc3QsIGNvbnN0IGNoYXIgKnNyYyk7CkBAIC00MTAsOSArNDEwLDEwIEBAIGdydWJf
cHV0cyAoY29uc3QgY2hhciAqcykKIGludCBFWFBPUlRfRlVOQyhncnViX3B1dHNfKSAoY29uc3Qg
Y2hhciAqcyk7CiBpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9kZWJ1Z19lbmFibGVkKSAoY29uc3QgY2hh
ciAqY29uZGl0aW9uKTsKIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9yZWFsX2RwcmludGYpIChjb25z
dCBjaGFyICpmaWxlLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnN0
IGludCBmdW5jdGlvbiwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb25z
dCBpbnQgbGluZSwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb25zdCBj
aGFyICpjb25kaXRpb24sCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29u
c3QgY2hhciAqZm10LCAuLi4pIF9fYXR0cmlidXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDQs
IDUpKSk7CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29uc3QgY2hhciAq
Zm10LCAuLi4pIF9fYXR0cmlidXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDUsIDYpKSk7CiBp
bnQgRVhQT1JUX0ZVTkMoZ3J1Yl9wcmludGYpIChjb25zdCBjaGFyICpmbXQsIC4uLikgX19hdHRy
aWJ1dGVfXyAoKGZvcm1hdCAoR05VX1BSSU5URiwgMSwgMikpKTsKIGludCBFWFBPUlRfRlVOQyhn
cnViX3ByaW50Zl8pIChjb25zdCBjaGFyICpmbXQsIC4uLikgX19hdHRyaWJ1dGVfXyAoKGZvcm1h
dCAoR05VX1BSSU5URiwgMSwgMikpKTsKIGludCBFWFBPUlRfRlVOQyhncnViX3ZwcmludGYpIChj
b25zdCBjaGFyICpmbXQsIHZhX2xpc3QgYXJncyk7Ci0tIAoyLjQ4LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
