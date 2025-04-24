Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2EC5C369AB
	for <grub-devel@archiver.kernel.org>; Thu, 24 Apr 2025 09:45:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7t8l-0006E5-LE; Thu, 24 Apr 2025 05:45:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1u7t8j-0006Df-FT
 for grub-devel@gnu.org; Thu, 24 Apr 2025 05:45:05 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1u7t8h-0002Ga-Cg
 for grub-devel@gnu.org; Thu, 24 Apr 2025 05:45:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1745487901;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=XjDh35PfgkeayE4ADSemSyBeWFjsP4Gd+hGN3UYnnbs=;
 b=LZXPnz+5dqDao30qQRog+xfpjTTlyYECiBZVlDyR0J0/iEQp6zZA0jJSa/vqVUMLjYMV/p
 zbblJzRHE6NsJeEk7Rna4GwwEODykzKz4M5qEhERo8KkPo/Jw/R2QkoUoyALlAvVpXBr52
 SKY6ssG/8JaWkDYBrPzbiEtI9EmHq7w=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-CnPyhXH-MiS-HIDDmpeBaw-1; Thu, 24 Apr 2025 05:43:37 -0400
X-MC-Unique: CnPyhXH-MiS-HIDDmpeBaw-1
X-Mimecast-MFC-AGG-ID: CnPyhXH-MiS-HIDDmpeBaw_1745487816
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-43d4d15058dso5525165e9.0
 for <grub-devel@gnu.org>; Thu, 24 Apr 2025 02:43:36 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745487815; x=1746092615;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XjDh35PfgkeayE4ADSemSyBeWFjsP4Gd+hGN3UYnnbs=;
 b=wCNQLnSGlXALduYUZkwo02y8Rdl54xaj9e5sROQw+ZL06EkEUKQMElAF4dVCcIpNfT
 QQDNYTAdeydjv3hnWRh0o/xO+QTgXdmsbgpcwCUiS0c3pd20LrtpFaoUECSixglkGFZw
 R4qOYg8ETo6Mqv7K98HLWB6o/+NySQ7PcizcgHw5E4mJtAgE0ec/bBf+MQKV6fwv0tQw
 xYC2kxTX29562XcTSAVV6muztFVkXXdJlkGmu1WVkWQsUOGZecC4M+eshUl8VqaSJhDE
 XQfwaRTM+WF2xX8IuVE+09EHXVZFEK7Qq/f9fj1Ttnxf6MsZgJEm0xGLJbJkn0OhYyDp
 xywA==
X-Gm-Message-State: AOJu0YxTf74fYKIhmeKV7RGQTfSi4+QyfUKZYe81KiSxuiIs8hpxjdp5
 0laD4YcfL/N7blb20rP7oyghmwm9gd/+JzVi3VY+sK3X/6xTgjkvMWzVCMQ/mBR6m+CawHZSsNE
 9nBnd4TL37ny08euM3o+zuFpZxWOl5aAO9Gd4DC/jNxCq9tfzhMcpBac3PI6gR5nlSi1Py5NF8B
 +RXDeqXS9C76N06pH9JhWE/+YIs5rBZEOoqpw=
X-Gm-Gg: ASbGncsGp1DnvwcMtacW2fKJLrY2BR438+IqcLW+1n8nKtNiYRDNJD+/LQt/6XtQZez
 Gbwjov3tIYbxQrrSZIb8cQlEZSDULmAgHe5rdjhgg0lSpgRdjbE9//XeiHUGdWYtjtngb0/+PIU
 YFPkqpptnFlpp811qx8HQHlIZrQdctrs2KZmxdz9QlFK7CuWCR9ogDXl77wbL/7OPgWpy+3uliS
 65E2obPoqPmBCvw922DteiYl/oEXwvfM6pN7WVx4cx8V2T8WBq4nphLjUoCArPPpkWUy0ENKFNT
 zoZ17w==
X-Received: by 2002:a05:600c:4ed0:b0:43d:b51:46fb with SMTP id
 5b1f17b1804b1-4409bcfc76cmr16964725e9.2.1745487815498; 
 Thu, 24 Apr 2025 02:43:35 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHXO0dpAt6qipaSoDIWL9cUeokOEu77cmPCdlwN4hAGdBm/2A6YolV33/sIt+8GCy3wyflQlA==
X-Received: by 2002:a05:600c:4ed0:b0:43d:b51:46fb with SMTP id
 5b1f17b1804b1-4409bcfc76cmr16964445e9.2.1745487815096; 
 Thu, 24 Apr 2025 02:43:35 -0700 (PDT)
Received: from p1.libvirt ([87.89.125.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4409d2d868asm13493315e9.26.2025.04.24.02.43.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Apr 2025 02:43:34 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2] grub-probe: detect DDF container similar to IMSM
Date: Thu, 24 Apr 2025 11:43:28 +0200
Message-ID: <20250424094328.243639-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Byo0E2vcO4-8LHTY8Crgm4keg9GxMGH9WObJs1gH8_w_1745487816
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.294,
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
From: =?utf-8?q?Renaud_M=C3=A9trich_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2ltaWxhcmx5IHRvIEludGVsIElNU00sIHRoZXJlIGFyZSBCSU9TIGFuZCBVRUZJIGltcGxlbWVu
dGF0aW9ucyB0aGF0CnN1cHBvcnQgRERGIGNvbnRhaW5lcnMgbmF0aXZlbHkuCgpEREYgYW5kIElN
U00gYXJlIHZlcnkgc2ltaWxhciBpbiBoYW5kbGluZywgZXNwZWNpYWxseSB0aGVzZSBzaG91bGQg
bm90CmJlIGNvbnNpZGVyZWQgYXMgUkFJRCBhYnN0cmFjdGlvbi4KVGhpcyBmaXhlcyB0aGUgcmVx
dWlyZW1lbnQgb2YgaGF2aW5nIGEgZGV2aWNlIG1hcCB3aGVuIHByb2JpbmcgRERGCmNvbnRhaW5l
cnMuCgpGaXhlcyBodHRwczovL2lzc3Vlcy5yZWRoYXQuY29tL2Jyb3dzZS9SSEVMLTQ0MzM2CgpT
aWduZWQtb2ZmLWJ5OiBSZW5hdWQgTcOpdHJpY2ggPHJtZXRyaWNoQHJlZGhhdC5jb20+Ci0tLQog
Z3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYyB8IDE5ICsrKysrKysrKysrKystLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMgYi9ncnViLWNvcmUvb3NkZXAv
bGludXgvZ2V0cm9vdC5jCmluZGV4IDdkZDc3NWQyYS4uMGM2YzEyOTQ1IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9saW51
eC9nZXRyb290LmMKQEAgLTExOSw3ICsxMTksNyBAQCBzdHJ1Y3QgYnRyZnNfaW9jdGxfc2VhcmNo
X2FyZ3MgewogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBidHJmc19pb2N0
bF9mc19pbmZvX2FyZ3MpCiAKIHN0YXRpYyBpbnQKLWdydWJfdXRpbF9pc19pbXNtIChjb25zdCBj
aGFyICpvc19kZXYpOworZ3J1Yl91dGlsX2lzX2ltc21fb3JfZGRmIChjb25zdCBjaGFyICpvc19k
ZXYpOwogCiAKICNkZWZpbmUgRVNDQVBFRF9QQVRIX01BWCAoNCAqIFBBVEhfTUFYKQpAQCAtNjM1
LDEwICs2MzUsMTAgQEAgb3V0OgogfQogCiBzdGF0aWMgaW50Ci1ncnViX3V0aWxfaXNfaW1zbSAo
Y29uc3QgY2hhciAqb3NfZGV2KQorZ3J1Yl91dGlsX2lzX2ltc21fb3JfZGRmIChjb25zdCBjaGFy
ICpvc19kZXYpCiB7CiAgIGludCByZXRyeTsKLSAgaW50IGlzX2ltc20gPSAwOworICBpbnQgaXNf
aW1zbV9vcl9kZGYgPSAwOwogICBpbnQgY29udGFpbmVyX3NlZW4gPSAwOwogICBjb25zdCBjaGFy
ICpkZXYgPSBvc19kZXY7CiAKQEAgLTY5OSwxMCArNjk5LDE3IEBAIGdydWJfdXRpbF9pc19pbXNt
IChjb25zdCBjaGFyICpvc19kZXYpCiAJICBpZiAoc3RybmNtcCAoYnVmLCAiTURfTUVUQURBVEE9
aW1zbSIsCiAJCSAgICAgICBzaXplb2YgKCJNRF9NRVRBREFUQT1pbXNtIikgLSAxKSA9PSAwKQog
CSAgICB7Ci0JICAgICAgaXNfaW1zbSA9IDE7CisJICAgICAgaXNfaW1zbV9vcl9kZGYgPSAxOwog
CSAgICAgIGdydWJfdXRpbF9pbmZvICgiJXMgaXMgaW1zbSIsIGRldik7CiAJICAgICAgYnJlYWs7
CiAJICAgIH0KKwkgIGlmIChzdHJuY21wIChidWYsICJNRF9NRVRBREFUQT1kZGYiLAorCQkgICAg
ICAgc2l6ZW9mICgiTURfTUVUQURBVEE9ZGRmIikgLSAxKSA9PSAwKQorCSAgICB7CisJICAgICAg
aXNfaW1zbV9vcl9kZGYgPSAxOworCSAgICAgIGdydWJfdXRpbF9pbmZvICgiJXMgaXMgZGRmIiwg
ZGV2KTsKKwkgICAgICBicmVhazsKKwkgICAgfQogCX0KIAogICAgICAgZnJlZSAoYnVmKTsKQEAg
LTcxMyw3ICs3MjAsNyBAQCBncnViX3V0aWxfaXNfaW1zbSAoY29uc3QgY2hhciAqb3NfZGV2KQog
CiAgIGlmIChkZXYgIT0gb3NfZGV2KQogICAgIGZyZWUgKCh2b2lkICopIGRldik7Ci0gIHJldHVy
biBpc19pbXNtOworICByZXR1cm4gaXNfaW1zbV9vcl9kZGY7CiB9CiAKIGNoYXIgKgpAQCAtMTA3
OCw3ICsxMDg1LDcgQEAgZ3J1Yl91dGlsX2dldF9kZXZfYWJzdHJhY3Rpb25fb3MgKGNvbnN0IGNo
YXIgKm9zX2RldikKIAogICAvKiBDaGVjayBmb3IgUkFJRC4gICovCiAgIGlmICghc3RybmNtcCAo
b3NfZGV2LCAiL2Rldi9tZCIsIDcpICYmICEgZ3J1Yl91dGlsX2RldmljZV9pc19tYXBwZWQgKG9z
X2RldikKLSAgICAgICYmICFncnViX3V0aWxfaXNfaW1zbSAob3NfZGV2KSkKKyAgICAgICYmICFn
cnViX3V0aWxfaXNfaW1zbV9vcl9kZGYgKG9zX2RldikpCiAgICAgcmV0dXJuIEdSVUJfREVWX0FC
U1RSQUNUSU9OX1JBSUQ7CiAgIHJldHVybiBHUlVCX0RFVl9BQlNUUkFDVElPTl9OT05FOwogfQot
LSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
