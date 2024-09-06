Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B877ECE7AF3
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:14:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0u-0004wS-EC; Fri, 06 Sep 2024 05:12:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0t-0004wD-HH
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:19 -0400
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0r-0002jx-GT
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:19 -0400
Received: by mail-wm1-x344.google.com with SMTP id
 5b1f17b1804b1-42bc19e94bdso13440165e9.3
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613936; x=1726218736; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BX3mj6TQuNJFyB/IAPqQJ1yfESJVlSgpOsE4NIHO8jE=;
 b=euEoHqIc1jBUfcAMlmoEBn/SX2Z+gtpzZtynQOjHw7U+MrAJiLWLtXzT6cX0YXTMOJ
 stX9xD585dSvtuSQbp8TxHxIgyT4z6YxFHGYqgxndMXvbBlY+hdmRMV2IdYjMqG1nWUT
 p45Ih/Waslsc+qCpDG7d6GdrI70CRy5nJ8vZHEH0Qcdrm2cq5cnqQ4E7LPIJpTre3qZC
 aNxsBAAyUCGFM4KUOdGaO8gXht06Tq3250uTBI1nytduWKrihRbvO8B8dyZzP8PvW12i
 Z+oIjmnblBQy+bw+IGfta9Djw6HTOmPa2YvmPnQcxbywRbXvU7Cd5kRDOw7wRipo9799
 wK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613936; x=1726218736;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BX3mj6TQuNJFyB/IAPqQJ1yfESJVlSgpOsE4NIHO8jE=;
 b=m3gJrCMF+qagfDMlQ+K9/XeMPX53lYtDNMN2x7Kgvgw+/CmnugodmMJfffSiffp2ah
 0guKA+1kDtQpYnpp0rXGUi8l8o5XAD60va3fUpfpdpRmRI3fTeCbZpq9gAaAzeVLxGfU
 K4zVyTSEupQ0nOJ707rtvDGxdz7eYPWP4AA0YxcNT5F0zJJesGkBG0gjNINdP4bm93GQ
 ae3C2zKeZGrO5IMDaSz2hck+LjKhWevN6eEj5Nx9GDj4aBWY5wK6o6cxRZ6eoPPJTyJy
 fVurlKMJb+sqhIdhyQhwztECkSlVUkvfxzBpokep5jEZzOx9lv/Cym973limkZYjHApG
 qmZw==
X-Gm-Message-State: AOJu0YywZzDhW7Az1+2kmH15EWSLMijauSlUrWuzxfTB2oyqkYdxsQhX
 jbblwzZklSFlD2ejC8lNFGdLLXRkkSW7fhRMxsBUfmcGgISFpQoYwPgOycUbxIoXmfAWRYE6/le
 xmAKE2g==
X-Google-Smtp-Source: AGHT+IHQacfVAAzDYaVzVItRSMjSphhEMl69ZKMFTw2Av6P91IWky8xwXT3uM+corAVfPHKXl/kHNg==
X-Received: by 2002:a5d:5449:0:b0:374:c0f5:79f4 with SMTP id
 ffacd0b85a97d-378895c5457mr1252190f8f.7.1725613935828; 
 Fri, 06 Sep 2024 02:12:15 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-206ae915a7bsm39908265ad.44.2024.09.06.02.12.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:15 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 15/33] libtasn1: compile into asn1 module
Date: Fri,  6 Sep 2024 17:11:07 +0800
Message-Id: <20240906091125.11570-16-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::344;
 envelope-from=glin@suse.com; helo=mail-wm1-x344.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBhdXRvZ2VuLnNo
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgMTkgKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1j
b3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysrKwogZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyB8IDI3ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKwogMyBmaWxlcyBjaGFuZ2VkLCA2MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwoKZGlmZiAtLWdpdCBhL2F1dG9n
ZW4uc2ggYi9hdXRvZ2VuLnNoCmluZGV4IDE5NWRhYTU0MS4uZDA4ZGM5YTMxIDEwMDc1NQotLS0g
YS9hdXRvZ2VuLnNoCisrKyBiL2F1dG9nZW4uc2gKQEAgLTUxLDYgKzUxLDI1IEBAIGZvciB4IGlu
IG1waS1hc20tZGVmcy5oIG1waWgtYWRkMS5jIG1waWgtc3ViMS5jIG1waWgtbXVsMS5jIG1waWgt
bXVsMi5jIG1waWgtbXVsCiAgICAgY3AgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkv
Z2VuZXJpYy8iJHgiIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpLyIkeCIKIGRvbmUK
IAorZWNobyAiSW1wb3J0aW5nIGxpYnRhc24xLi4uIgoraWYgWyAtZCBncnViLWNvcmUvbGliL2xp
YnRhc24xLWdydWIgXTsgdGhlbgorICBybSAtcmYgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnVi
CitmaQorCitta2RpciAtcCBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliCitjcCBncnVi
LWNvcmUvbGliL2xpYnRhc24xL2xpYi8qLltjaF0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnVi
L2xpYgorY3AgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWJ0YXNuMS5oIGdydWItY29yZS9saWIv
bGlidGFzbjEtZ3J1Yi8KKworZm9yIHBhdGNoIGluIFwKKwkwMDAxLWxpYnRhc24xLWRpc2FibGUt
Y29kZS1ub3QtbmVlZGVkLWluLWdydWIucGF0Y2ggXAorCTAwMDItbGlidGFzbjEtcmVwbGFjZS1z
dHJjYXQtd2l0aC1zdHJjcHktaW4tX2FzbjFfc3RyX2NhdC5wYXRjaCBcCisJMDAwMy1saWJ0YXNu
MS1yZXBsYWNlLXN0cmNhdC13aXRoLV9hc24xX3N0cl9jYXQucGF0Y2ggXAorCTAwMDQtbGlidGFz
bjEtYWRqdXN0LXRoZS1oZWFkZXItcGF0aHMtaW4tbGlidGFzbjEuaC5wYXRjaCBcCisJMDAwNS1s
aWJ0YXNuMS1Vc2UtZ3J1Yl9kaXZtb2Q2NC1mb3ItZGl2aXNpb24ucGF0Y2ggXAorCTAwMDYtbGli
dGFzbjEtZml4LXRoZS1wb3RlbnRpYWwtYnVmZmVyLW92ZXJydW4ucGF0Y2ggOyBkbworICBwYXRj
aCAtcDEgLWkgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLyRwYXRjaAorZG9uZQorCiBl
Y2hvICJHZW5lcmF0aW5nIEF1dG9tYWtlIGlucHV0Li4uIgogCiAjIEF1dG9tYWtlIGRvZXNuJ3Qg
bGlrZSBpbmNsdWRpbmcgZmlsZXMgZnJvbSBhIHBhdGggb3V0c2lkZSB0aGUgcHJvamVjdC4KZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmls
ZS5jb3JlLmRlZgppbmRleCAwNjNlZjVkZDcuLmNiNGM1ODAwZSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpA
QCAtMjYwNiwzICsyNjA2LDE4IEBAIG1vZHVsZSA9IHsKICAgZW5hYmxlID0gZWZpOwogICBkZXBl
bmRzID0gcGFydF9ncHQ7CiB9OworCittb2R1bGUgPSB7CisgIG5hbWUgPSBhc24xOworICBjb21t
b24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvZGVjb2RpbmcuYzsKKyAgY29tbW9uID0gbGliL2xp
YnRhc24xLWdydWIvbGliL2NvZGluZy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9s
aWIvZWxlbWVudC5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvc3RydWN0dXJl
LmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS1ncnViL2xpYi9wYXJzZXJfYXV4LmM7CisgIGNv
bW1vbiA9IGxpYi9saWJ0YXNuMS1ncnViL2xpYi9nc3RyLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0
YXNuMS1ncnViL2xpYi9lcnJvcnMuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xX3dyYXAvd3Jh
cC5jOworICBjZmxhZ3MgPSAnJChDRkxBR1NfUE9TSVgpICQoQ0ZMQUdTX0dOVUxJQiknOworICAv
KiAtV25vLXR5cGUtbGltaXRzIGNvbWVzIGZyb20gY29uZmlndXJlLmFjIG9mIGxpYnRhc24xICov
CisgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfUE9TSVgpICQoQ1BQRkxBR1NfR05VTElCKSAtSSQo
c3JjZGlyKS9saWIvbGlidGFzbjEtZ3J1YiAtSSQoc3JjZGlyKS9saWIvbGlidGFzbjEtZ3J1Yi9s
aWIgLVduby10eXBlLWxpbWl0cyc7Cit9OwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMV93cmFwL3dyYXAuYyBiL2dydWItY29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMKbmV3
IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5mY2FkYTU1YTgKLS0tIC9kZXYvbnVs
bAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCkBAIC0wLDAgKzEsMjcg
QEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHly
aWdodCAoQykgMjAyMCBJQk0gQ29ycG9yYXRpb24KKyAqICBDb3B5cmlnaHQgKEMpIDIwMjQgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2Fy
ZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRo
ZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5
CisgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0
aGUgTGljZW5zZSwgb3IKKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgor
ICoKKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1
c2VmdWwsCisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGlt
cGxpZWQgd2FycmFudHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQ
QVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgZm9yIG1vcmUgZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEg
Y29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdS
VUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKwor
I2luY2x1ZGUgPGdydWIvZGwuaD4KKworLyoKKyAqIGxpYnRhc24xIGlzIHByb3ZpZGVkIHVuZGVy
IExHUEwyLjErLCB3aGljaCBpcyBjb21wYXRpYmxlCisgKiB3aXRoIEdQTDMrLiBBcyBHUlVCIGFz
IGEgd2hvbGUgaXMgdW5kZXIgR1BMMyssIHRoaXMgbW9kdWxlCisgKiBpcyB0aGVyZWZvcmUgdW5k
ZXIgR1BMMysgYWxzby4KKyAqLworR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwotLSAKMi4z
NS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
