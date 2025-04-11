Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A98D2C369AE
	for <grub-devel@archiver.kernel.org>; Fri, 11 Apr 2025 22:02:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3MSB-00070m-7q; Fri, 11 Apr 2025 18:02:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u3MS9-00070U-19
 for grub-devel@gnu.org; Fri, 11 Apr 2025 18:02:25 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u3MS6-0003iI-Mq
 for grub-devel@gnu.org; Fri, 11 Apr 2025 18:02:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1744408941;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qSe0uw5q2uaqtbssT49q58H+1YlvRs7lL6IOSCZdQKA=;
 b=ATFgRZwgKKgqLa5qJMjpYc8rKuapaTogAUw8HKyavHdQFZvpiEgtT4aZG6BhPttqWcMaj7
 2pCy1R++S5Be83zgb5YB0Zl7hiiKVKPos8DHZJgBT1E8rCi3AU2kqliau7A18cuawsRVt6
 sI1VZrLgWJ/vhY3vKA2qD9sej0cPoSk=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-338-D_xjZ8YLNqWr88jxz5Ceug-1; Fri,
 11 Apr 2025 18:01:10 -0400
X-MC-Unique: D_xjZ8YLNqWr88jxz5Ceug-1
X-Mimecast-MFC-AGG-ID: D_xjZ8YLNqWr88jxz5Ceug_1744408870
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EBDF41956048
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 22:01:09 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.68])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3153B180174E
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 22:01:07 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH 2/2] Prepend debug traces with absolute and relative timestamps
Date: Fri, 11 Apr 2025 16:01:05 -0600
Message-ID: <20250411220105.311277-2-lsandova@redhat.com>
In-Reply-To: <20250411220105.311277-1-lsandova@redhat.com>
References: <20250411220105.311277-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dJlreyLWRekmcyVTXVs83Jg7hHW-7IXtr1jPqEV_iJo_1744408870
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.681,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RnJvbTogUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQuY29tPgoKRGVidWcgdHJhY2Vz
IHdpdGggdGltZXN0YW1wcyBhcmUgdXNlZnVsIHRvIGRldGVjdCBwZXJmb3JtYW5jZQppc3N1ZXMu
IFRvIGVuYWJsZSBpdCwgaW5jbHVkZSAnLS13aXRoLWRlYnVnLXRpbWVzdGFtcHMnIGFyZ3VtZW50
IG9uCnRoZSBjb25maWd1cmUgc3RlcC4KClNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8
cm1ldHJpY2hAcmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2FuZG92
YUByZWRoYXQuY29tPgotLS0KIGNvbmZpZy5oLmluICAgICAgICAgICB8ICAxICsKIGNvbmZpZ3Vy
ZS5hYyAgICAgICAgICB8IDE4ICsrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2tlcm4vbWlz
Yy5jIHwgMjEgKysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5nZWQsIDQwIGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25maWcuaC5pbiBiL2NvbmZpZy5oLmluCmluZGV4IDli
MWQzOTk3MTguLmUwZTI3YThhNmEgMTAwNjQ0Ci0tLSBhL2NvbmZpZy5oLmluCisrKyBiL2NvbmZp
Zy5oLmluCkBAIC0xNiw2ICsxNiw3IEBACiAvKiBEZWZpbmUgdG8gMSB0byBlbmFibGUgZGlzayBj
YWNoZSBzdGF0aXN0aWNzLiAgKi8KICNkZWZpbmUgRElTS19DQUNIRV9TVEFUUyBARElTS19DQUNI
RV9TVEFUU0AKICNkZWZpbmUgQk9PVF9USU1FX1NUQVRTIEBCT09UX1RJTUVfU1RBVFNACisjZGVm
aW5lIERFQlVHX1dJVEhfVElNRVNUQU1QUyBAREVCVUdfV0lUSF9USU1FU1RBTVBTQAogCiAvKiBX
ZSBkb24ndCBuZWVkIHRob3NlLiAgKi8KICNkZWZpbmUgTUlOSUxaT19DRkdfU0tJUF9MWk9fUFRS
IDEKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA4M2UzZGRm
OTA4Li4zNGZiOWEwMWFkIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJl
LmFjCkBAIC0xNjU3LDYgKzE2NTcsMTcgQEAgZWxzZQogZmkKIEFDX1NVQlNUKFtCT09UX1RJTUVf
U1RBVFNdKQogCitBQ19BUkdfV0lUSChbZGVidWctdGltZXN0YW1wc10sCisJICAgQVNfSEVMUF9T
VFJJTkcoWy0td2l0aC1kZWJ1Zy10aW1lc3RhbXBzXSwKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgW3ByZXBlbmQgZGVidWcgdHJhY2VzIHdpdGggYWJzb2x1dGUgYW5kIHJlbGF0aXZlIHRpbWVz
dGFtcHNdKSkKKworaWYgdGVzdCB4JHdpdGhfZGVidWdfdGltZXN0YW1wcyA9IHh5ZXM7IHRoZW4K
KyAgREVCVUdfV0lUSF9USU1FU1RBTVBTPTEKK2Vsc2UKKyAgREVCVUdfV0lUSF9USU1FU1RBTVBT
PTAKK2ZpCitBQ19TVUJTVChbREVCVUdfV0lUSF9USU1FU1RBTVBTXSkKKwogQUNfQVJHX0VOQUJM
RShbZ3J1Yi1lbXUtc2RsMl0sCiAJICAgICAgW0FTX0hFTFBfU1RSSU5HKFstLWVuYWJsZS1ncnVi
LWVtdS1zZGwyXSwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgW2J1aWxkIGFuZCBpbnN0
YWxsIHRoZSBgZ3J1Yi1lbXUnIGRlYnVnZ2luZyB1dGlsaXR5IHdpdGggU0RMMiBzdXBwb3J0IChk
ZWZhdWx0PWd1ZXNzZWQpXSldKQpAQCAtMjI0NSw2ICsyMjU2LDcgQEAgQU1fQ09ORElUSU9OQUwo
W0NPTkRfQVBQTEVfTElOS0VSXSwgW3Rlc3QgeCRUQVJHRVRfQVBQTEVfTElOS0VSID0geDFdKQog
QU1fQ09ORElUSU9OQUwoW0NPTkRfRU5BQkxFX0VGSUVNVV0sIFt0ZXN0IHgkZW5hYmxlX2VmaWVt
dSA9IHh5ZXNdKQogQU1fQ09ORElUSU9OQUwoW0NPTkRfRU5BQkxFX0NBQ0hFX1NUQVRTXSwgW3Rl
c3QgeCRESVNLX0NBQ0hFX1NUQVRTID0geDFdKQogQU1fQ09ORElUSU9OQUwoW0NPTkRfRU5BQkxF
X0JPT1RfVElNRV9TVEFUU10sIFt0ZXN0IHgkQk9PVF9USU1FX1NUQVRTID0geDFdKQorQU1fQ09O
RElUSU9OQUwoW0NPTkRfREVCVUdfV0lUSF9USU1FU1RBTVBTXSwgW3Rlc3QgeCRERUJVR19XSVRI
X1RJTUVTVEFNUFMgPSB4MV0pCiAKIEFNX0NPTkRJVElPTkFMKFtDT05EX0hBVkVfQ1hYXSwgW3Rl
c3QgeCRIQVZFX0NYWCA9IHh5ZXNdKQogCkBAIC0yMzQ2LDYgKzIzNTgsMTIgQEAgZWxzZQogZWNo
byBXaXRoIGJvb3QgdGltZSBzdGF0aXN0aWNzOiBObwogZmkKIAoraWYgWyB4IiR3aXRoX2RlYnVn
X3RpbWVzdGFtcHMiID0geHllcyBdOyB0aGVuCitlY2hvIERlYnVnIHRyYWNlcyB3aXRoIHRpbWVz
dGFtcHM6IFllcworZWxzZQorZWNobyBEZWJ1ZyB0cmFjZXMgd2l0aCB0aW1lc3RhbXBzOiBObwor
ZmkKKwogaWYgWyB4IiRlZmllbXVfZXhjdXNlIiA9IHggXTsgdGhlbgogZWNobyBlZmllbXUgcnVu
dGltZTogWWVzCiBlbHNlCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnVi
LWNvcmUva2Vybi9taXNjLmMKaW5kZXggOTBjNzFkN2NlYS4uOTY3YzAxNTg4ZCAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCisrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAt
MjYsNiArMjYsOSBAQAogI2luY2x1ZGUgPGdydWIvaTE4bi5oPgogI2luY2x1ZGUgPGdydWIvdHlw
ZXMuaD4KICNpbmNsdWRlIDxncnViL2NoYXJzZXQuaD4KKyNpZiBERUJVR19XSVRIX1RJTUVTVEFN
UFMKKyNpbmNsdWRlIDxncnViL3RpbWUuaD4KKyNlbmRpZgogCiB1bmlvbiBwcmludGZfYXJnCiB7
CkBAIC0yMzUsOSArMjM4LDI3IEBAIGdydWJfcmVhbF9kcHJpbnRmIChjb25zdCBjaGFyICpmaWxl
LCBjb25zdCBjaGFyICpmdW5jdGlvbiwgY29uc3QgaW50IGxpbmUsIGNvbnN0CiAJCSAgIGNvbnN0
IGNoYXIgKmZtdCwgLi4uKQogewogICB2YV9saXN0IGFyZ3M7CisjaWYgREVCVUdfV0lUSF9USU1F
U1RBTVBTCisgIHN0YXRpYyBsb25nIHVuc2lnbmVkIGludCBsYXN0X3RpbWUgPSAwOworICBzdGF0
aWMgaW50IGxhc3RfaGFkX2NyID0gMTsKKyNlbmRpZgogCiAgIGlmIChncnViX2RlYnVnX2VuYWJs
ZWQgKGNvbmRpdGlvbikpCiAgICAgeworI2lmIERFQlVHX1dJVEhfVElNRVNUQU1QUworICAgICAg
LyogRG9uJ3QgcHJpbnQgdGltZXN0YW1wIGlmIGxhc3QgcHJpbnRlZCBtZXNzYWdlIGlzbid0IHRl
cm1pbmF0ZWQgeWV0ICovCisgICAgICBpZiAobGFzdF9oYWRfY3IpIHsKKyAgICAgICAgbG9uZyB1
bnNpZ25lZCBpbnQgdG1hYnMgPSAobG9uZyB1bnNpZ25lZCBpbnQpIGdydWJfZ2V0X3RpbWVfbXMo
KTsKKyAgICAgICAgbG9uZyB1bnNpZ25lZCBpbnQgdG1yZWwgPSB0bWFicyAtIGxhc3RfdGltZTsK
KyAgICAgICAgbGFzdF90aW1lID0gdG1hYnM7CisgICAgICAgIGdydWJfcHJpbnRmICgiJTNsdS4l
MDNsdXM6JTJsdS4lMDNsdXM6IiwgdG1hYnMgLyAxMDAwLCB0bWFicyAlIDEwMDAsIHRtcmVsIC8g
MTAwMCwgdG1yZWwgJSAxMDAwKTsKKyAgICAgIH0KKyAgICAgIGlmIChmbXRbZ3J1Yl9zdHJsZW4o
Zm10KS0xXSA9PSAnXG4nKQorICAgICAgICBsYXN0X2hhZF9jciA9IDE7CisgICAgICBlbHNlCisg
ICAgICAgIGxhc3RfaGFkX2NyID0gMDsKKyNlbmRpZgorCiAgICAgICBncnViX3ByaW50ZiAoIiVz
OiVzOiVkOiVzOiAiLCBmaWxlLCBmdW5jdGlvbiwgbGluZSwgY29uZGl0aW9uKTsKICAgICAgIHZh
X3N0YXJ0IChhcmdzLCBmbXQpOwogICAgICAgZ3J1Yl92cHJpbnRmIChmbXQsIGFyZ3MpOwotLSAK
Mi40OC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
