Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE049CFB450
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:22:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsMT-0002jA-Bv; Mon, 07 Oct 2024 14:21:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMO-0002eU-3R
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:32 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsML-0004HZ-TB
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325289;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mMPZF2YRMytuYz5xKamtk5+xxLZASTmo537kc2Kat80=;
 b=PMVkcdlOeA44r4rGqiljg+oLwNhVlEooSl1v3oJ1CcX6RjqkrHmKZZBQYTApm05l23N3F3
 jOgfN7pmmF2hxHN0byrkqi3n/ai6rVAHDebg8LMIU8plof/FJvsX00KRwc1cnmhlSN8vn/
 5LBboH8rg2Kfd0+kuQ59r48yjYqjPmg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-523-rFegztNLP4Kb-olh9fFcrQ-1; Mon,
 07 Oct 2024 14:21:27 -0400
X-MC-Unique: rFegztNLP4Kb-olh9fFcrQ-1
Received: from mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BB6F11944A94
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:26 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 297B91955F42
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:25 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 24/37] backtrace: Make grub_fatal() also backtrace
Date: Mon,  7 Oct 2024 12:20:57 -0600
Message-ID: <20241007182110.1408064-8-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-1-lsandova@redhat.com>
References: <20241007182110.1408064-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.15
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.153,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKLS0tCiBncnViLWNvcmUvTWFr
ZWZpbGUuY29yZS5kZWYgICAgIHwgIDMgKysKIGdydWItY29yZS9rZXJuL21pc2MuYyAgICAgICAg
ICAgfCAgNiArKysrCiBncnViLWNvcmUvbGliL2FybTY0L2JhY2t0cmFjZS5jIHwgNjIgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvbGliL2JhY2t0cmFjZS5jICAg
ICAgIHwgIDIgKysKIGdydWItY29yZS9saWIvaTM4Ni9iYWNrdHJhY2UuYyAgfCAxNCArKysrKysr
LQogNSBmaWxlcyBjaGFuZ2VkLCA4NiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBjcmVh
dGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9hcm02NC9iYWNrdHJhY2UuYwoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgppbmRleCAwYmZmYmZlYTkuLjE3YjU4MTIyMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMTk5
LDYgKzE5OSw5IEBAIGtlcm5lbCA9IHsKIAogICBzb2Z0ZGl2ID0gbGliL2RpdmlzaW9uLmM7CiAK
KyAgeDg2ID0gbGliL2kzODYvYmFja3RyYWNlLmM7CisgIHg4NiA9IGxpYi9iYWNrdHJhY2UuYzsK
KwogICBpMzg2ID0ga2Vybi9pMzg2L2RsLmM7CiAgIGkzODZfeGVuID0ga2Vybi9pMzg2L2RsLmM7
CiAgIGkzODZfeGVuX3B2aCA9IGtlcm4vaTM4Ni9kbC5jOwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCmluZGV4IDExMDM3ZGMwMi4uNDY1
YThlNzRlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9taXNjLmMKKysrIGIvZ3J1Yi1jb3Jl
L2tlcm4vbWlzYy5jCkBAIC0yNiw2ICsyNiw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+CiAj
aW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgogI2luY2x1ZGUgPGdydWIvY2hhcnNldC5oPgorI2luY2x1
ZGUgPGdydWIvYmFja3RyYWNlLmg+CiAKIHVuaW9uIHByaW50Zl9hcmcKIHsKQEAgLTEzMDEsNiAr
MTMwMiwxMSBAQCBncnViX3ByaW50Zl9mbXRfY2hlY2sgKGNvbnN0IGNoYXIgKmZtdCwgY29uc3Qg
Y2hhciAqZm10X2V4cGVjdGVkKQogdm9pZCBfX2F0dHJpYnV0ZV9fICgobm9yZXR1cm4pKQogZ3J1
Yl9hYm9ydCAodm9pZCkKIHsKKyNpZm5kZWYgR1JVQl9VVElMCisjaWYgZGVmaW5lZChfX2kzODZf
XykgfHwgZGVmaW5lZChfX3g4Nl82NF9fKQorICBncnViX2JhY2t0cmFjZSgpOworI2VuZGlmCisj
ZW5kaWYKICAgZ3J1Yl9wcmludGYgKCJcbkFib3J0ZWQuIik7CiAKICNpZm5kZWYgR1JVQl9VVElM
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2FybTY0L2JhY2t0cmFjZS5jIGIvZ3J1Yi1jb3Jl
L2xpYi9hcm02NC9iYWNrdHJhY2UuYwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAw
MDAuLjEwNzliNTM4MAotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvYXJtNjQvYmFj
a3RyYWNlLmMKQEAgLTAsMCArMSw2MiBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgor
ICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMg
ZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQg
V0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBv
ZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9T
RS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRh
aWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2Vl
IDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9t
aXNjLmg+CisjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+CisjaW5jbHVkZSA8Z3J1Yi9lcnIuaD4K
KyNpbmNsdWRlIDxncnViL2RsLmg+CisjaW5jbHVkZSA8Z3J1Yi9tbS5oPgorI2luY2x1ZGUgPGdy
dWIvdGVybS5oPgorI2luY2x1ZGUgPGdydWIvYmFja3RyYWNlLmg+CisKKyNkZWZpbmUgTUFYX1NU
QUNLX0ZSQU1FIDEwMjQwMAorCit2b2lkCitncnViX2JhY2t0cmFjZV9wb2ludGVyIChpbnQgZnJh
bWUpCit7CisgIHdoaWxlICgxKQorICAgIHsKKyAgICAgIHZvaWQgKmxwID0gX19idWlsdGluX3Jl
dHVybl9hZGRyZXNzIChmcmFtZSk7CisgICAgICBpZiAoIWxwKQorCWJyZWFrOworCisgICAgICBs
cCA9IF9fYnVpbHRpbl9leHRyYWN0X3JldHVybl9hZGRyIChscCk7CisKKyAgICAgIGdydWJfcHJp
bnRmICgiJXA6ICIsIGxwKTsKKyAgICAgIGdydWJfYmFja3RyYWNlX3ByaW50X2FkZHJlc3MgKGxw
KTsKKyAgICAgIGdydWJfcHJpbnRmICgiICgiKTsKKyAgICAgIGZvciAoaSA9IDA7IGkgPCAyOyBp
KyspCisJZ3J1Yl9wcmludGYgKCIlcCwiLCAoKHZvaWQgKiopcHRyKSBbaSArIDJdKTsKKyAgICAg
IGdydWJfcHJpbnRmICgiJXApXG4iLCAoKHZvaWQgKiopcHRyKSBbaSArIDJdKTsKKyAgICAgIG5w
dHIgPSAqKHZvaWQgKiopcHRyOworICAgICAgaWYgKG5wdHIgPCBwdHIgfHwgKHZvaWQgKiopIG5w
dHIgLSAodm9pZCAqKikgcHRyID4gTUFYX1NUQUNLX0ZSQU1FCisJICB8fCBucHRyID09IHB0cikK
Kwl7CisJICBncnViX3ByaW50ZiAoIkludmFsaWQgc3RhY2sgZnJhbWUgYXQgJXAgKCVwKVxuIiwg
cHRyLCBucHRyKTsKKwkgIGJyZWFrOworCX0KKyAgICAgIHB0ciA9IG5wdHI7CisgICAgfQorfQor
Cit2b2lkCitncnViX2JhY2t0cmFjZSAodm9pZCkKK3sKKyAgZ3J1Yl9iYWNrdHJhY2VfcG9pbnRl
ciAoMSk7Cit9CisKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvYmFja3RyYWNlLmMgYi9ncnVi
LWNvcmUvbGliL2JhY2t0cmFjZS5jCmluZGV4IDgyNWE4ODAwZS4uYzBhZDZhYjhiIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvbGliL2JhY2t0cmFjZS5jCisrKyBiL2dydWItY29yZS9saWIvYmFja3Ry
YWNlLmMKQEAgLTI5LDYgKzI5LDcgQEAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwogdm9p
ZAogZ3J1Yl9iYWNrdHJhY2VfcHJpbnRfYWRkcmVzcyAodm9pZCAqYWRkcikKIHsKKyNpZm5kZWYg
R1JVQl9VVElMCiAgIGdydWJfZGxfdCBtb2Q7CiAKICAgRk9SX0RMX01PRFVMRVMgKG1vZCkKQEAg
LTQ0LDYgKzQ1LDcgQEAgZ3J1Yl9iYWNrdHJhY2VfcHJpbnRfYWRkcmVzcyAodm9pZCAqYWRkcikK
IAl9CiAgIH0KIAorI2VuZGlmCiAgIGdydWJfcHJpbnRmICgiJXAiLCBhZGRyKTsKIH0KIApkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9pMzg2L2JhY2t0cmFjZS5jIGIvZ3J1Yi1jb3JlL2xpYi9p
Mzg2L2JhY2t0cmFjZS5jCmluZGV4IGMzZTAzYzcyNy4uYzY3MjczZGIzIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbGliL2kzODYvYmFja3RyYWNlLmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9pMzg2L2Jh
Y2t0cmFjZS5jCkBAIC0xNSwxMSArMTUsMjMgQEAKICAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2
ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQogICogIGFsb25nIHdp
dGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KICAq
LworI2luY2x1ZGUgPGNvbmZpZy5oPgorI2lmZGVmIEdSVUJfVVRJTAorI2RlZmluZSBSRUFMTFlf
R1JVQl9VVElMIEdSVUJfVVRJTAorI3VuZGVmIEdSVUJfVVRJTAorI2VuZGlmCisKKyNpbmNsdWRl
IDxncnViL3N5bWJvbC5oPgorI2luY2x1ZGUgPGdydWIvZGwuaD4KKworI2lmZGVmIFJFQUxMWV9H
UlVCX1VUSUwKKyNkZWZpbmUgR1JVQl9VVElMIFJFQUxMWV9HUlVCX1VUSUwKKyN1bmRlZiBSRUFM
TFlfR1JVQl9VVElMCisjZW5kaWYKIAogI2luY2x1ZGUgPGdydWIvbWlzYy5oPgogI2luY2x1ZGUg
PGdydWIvY29tbWFuZC5oPgogI2luY2x1ZGUgPGdydWIvZXJyLmg+Ci0jaW5jbHVkZSA8Z3J1Yi9k
bC5oPgogI2luY2x1ZGUgPGdydWIvbW0uaD4KICNpbmNsdWRlIDxncnViL3Rlcm0uaD4KICNpbmNs
dWRlIDxncnViL2JhY2t0cmFjZS5oPgotLSAKMi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
