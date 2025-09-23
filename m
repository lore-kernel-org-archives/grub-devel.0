Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90679CAC5A5
	for <grub-devel@archiver.kernel.org>; Tue, 23 Sep 2025 23:34:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1CW4-0004xJ-7W; Tue, 23 Sep 2025 19:33:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v1CW2-0004wi-D6
 for grub-devel@gnu.org; Tue, 23 Sep 2025 19:33:46 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v1CVw-0007zT-Gr
 for grub-devel@gnu.org; Tue, 23 Sep 2025 19:33:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758670416;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=UwGbhVqhOvy1HTEFccj27HEsRiJAuWas/2beAyU+srQ=;
 b=jBtMkou5xAiVzTXX7uOjSC6ZcJVgrCt5Oj6f0707hLQWf8OZScuq3PpW3ZAmzOKU2U8JMx
 +gt+B1BKGL4wEnO/+1TAOQbZXs8raX7hqZZXuJq7vAbQ8SkHe3hZyrBZ2q37Mkf5D+r9iA
 nGq8h76s+XwZ6zC5JwS1hjwKBBI//N8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-286-IrSvs2oqPqGbdyvIjse8dQ-1; Tue,
 23 Sep 2025 19:33:35 -0400
X-MC-Unique: IrSvs2oqPqGbdyvIjse8dQ-1
X-Mimecast-MFC-AGG-ID: IrSvs2oqPqGbdyvIjse8dQ_1758670414
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 58D1E1800451
 for <grub-devel@gnu.org>; Tue, 23 Sep 2025 23:33:34 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.2])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A51E319560B1
 for <grub-devel@gnu.org>; Tue, 23 Sep 2025 23:33:33 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH v2 1/2] Make grub_error() more verbose
Date: Tue, 23 Sep 2025 17:33:31 -0600
Message-ID: <20250923233332.2748851-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _cYIw4kHM7niF1Kz6cV21Onbqfygynpln0JbQ1om0Ws_1758670414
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2Vyci5jIHwg
MTMgKysrKysrKysrKystLQogaW5jbHVkZS9ncnViL2Vyci5oICAgfCAgOCArKysrKystLQogMiBm
aWxlcyBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9rZXJuL2Vyci5jIGIvZ3J1Yi1jb3JlL2tlcm4vZXJyLmMKaW5kZXggNTNj
NzM0ZGU3MC4uYWViZmUwY2Y4MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZXJyLmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vZXJyLmMKQEAgLTMzLDE1ICszMywyNCBAQCBzdGF0aWMgc3RydWN0
IGdydWJfZXJyb3Jfc2F2ZWQgZ3J1Yl9lcnJvcl9zdGFja19pdGVtc1tHUlVCX0VSUk9SX1NUQUNL
X1NJWkVdOwogc3RhdGljIGludCBncnViX2Vycm9yX3N0YWNrX3BvczsKIHN0YXRpYyBpbnQgZ3J1
Yl9lcnJvcl9zdGFja19hc3NlcnQ7CiAKKyNpZmRlZiBncnViX2Vycm9yCisjdW5kZWYgZ3J1Yl9l
cnJvcgorI2VuZGlmCisKIGdydWJfZXJyX3QKLWdydWJfZXJyb3IgKGdydWJfZXJyX3QgbiwgY29u
c3QgY2hhciAqZm10LCAuLi4pCitncnViX2Vycm9yIChncnViX2Vycl90IG4sIGNvbnN0IGNoYXIg
KmZpbGUsIGNvbnN0IGludCBsaW5lLCBjb25zdCBjaGFyICpmbXQsIC4uLikKIHsKICAgdmFfbGlz
dCBhcDsKKyAgaW50IG07CiAKICAgZ3J1Yl9lcnJubyA9IG47CiAKKyAgbSA9IGdydWJfc25wcmlu
dGYgKGdydWJfZXJybXNnLCBzaXplb2YgKGdydWJfZXJybXNnKSwgIiVzOiVkOiIsIGZpbGUsIGxp
bmUpOworICBpZiAobSA8IDApCisgICAgbSA9IDA7CisKICAgdmFfc3RhcnQgKGFwLCBmbXQpOwot
ICBncnViX3ZzbnByaW50ZiAoZ3J1Yl9lcnJtc2csIHNpemVvZiAoZ3J1Yl9lcnJtc2cpLCBfKGZt
dCksIGFwKTsKKyAgZ3J1Yl92c25wcmludGYgKGdydWJfZXJybXNnICsgbSwgc2l6ZW9mIChncnVi
X2Vycm1zZykgLSBtLCBfKGZtdCksIGFwKTsKICAgdmFfZW5kIChhcCk7CiAKICAgcmV0dXJuIG47
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZXJyLmggYi9pbmNsdWRlL2dydWIvZXJyLmgKaW5k
ZXggMjAyZmE4YTdhZS4uNzUzMGY1OGIyOSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Vyci5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi9lcnIuaApAQCAtODgsOCArODgsMTIgQEAgc3RydWN0IGdydWJf
ZXJyb3Jfc2F2ZWQKIGV4dGVybiBncnViX2Vycl90IEVYUE9SVF9WQVIoZ3J1Yl9lcnJubyk7CiBl
eHRlcm4gY2hhciBFWFBPUlRfVkFSKGdydWJfZXJybXNnKVtHUlVCX01BWF9FUlJNU0ddOwogCi1n
cnViX2Vycl90IEVYUE9SVF9GVU5DKGdydWJfZXJyb3IpIChncnViX2Vycl90IG4sIGNvbnN0IGNo
YXIgKmZtdCwgLi4uKQotICAgIF9fYXR0cmlidXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDIs
IDMpKSk7CitncnViX2Vycl90IEVYUE9SVF9GVU5DKGdydWJfZXJyb3IpIChncnViX2Vycl90IG4s
IGNvbnN0IGNoYXIgKmZpbGUsIGNvbnN0IGludCBsaW5lLCBjb25zdCBjaGFyICpmbXQsIC4uLikK
KwlfX2F0dHJpYnV0ZV9fICgoZm9ybWF0IChHTlVfUFJJTlRGLCA0LCA1KSkpOworCisjZGVmaW5l
IGdydWJfZXJyb3IobiwgZm10LCAuLi4pIGdydWJfZXJyb3IgKG4sIF9fRklMRV9fLCBfX0xJTkVf
XywgZm10LCAjI19fVkFfQVJHU19fKQorCisKIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9mYXRhbCkg
KGNvbnN0IGNoYXIgKmZtdCwgLi4uKSBfX2F0dHJpYnV0ZV9fICgobm9yZXR1cm4pKTsKIHZvaWQg
RVhQT1JUX0ZVTkMoZ3J1Yl9lcnJvcl9wdXNoKSAodm9pZCk7CiBpbnQgRVhQT1JUX0ZVTkMoZ3J1
Yl9lcnJvcl9wb3ApICh2b2lkKTsKLS0gCjIuNTAuMQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
