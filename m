Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A121BC25B77
	for <grub-devel@archiver.kernel.org>; Wed, 15 May 2024 05:09:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s76rp-0003Iw-8l; Wed, 15 May 2024 01:07:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s76rm-0003GQ-Be
 for grub-devel@gnu.org; Wed, 15 May 2024 01:07:50 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s76rZ-0003pN-04
 for grub-devel@gnu.org; Wed, 15 May 2024 01:07:50 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-520f9d559f6so7520058e87.3
 for <grub-devel@gnu.org>; Tue, 14 May 2024 22:07:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715749655; x=1716354455; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3dNmc9k+3L5Q/PC79vfVFw6J4EAIC1YvQTTCzEdyPfI=;
 b=CdlOqBI9kZv58gPDqLCVQTO4NfknL2MXDudu2LFdbfnX5QeeYvk1jecQbR5yc1ECDb
 kKcz4ST4s5L5QpVxrH35j9eMf8u/fKNKTx1maLQdo6kxoK6NKtGP3gQtWFg0Kdw6H1/Q
 abKgfBRGR8y5qEfO4uM792sfH0sLZu29o3P8SCw/YQX2DQM6CfhmVJ4+qH3dvHTJkN8r
 zCR7AuE36pYvhm1JusXZNpxUcvu9tV/kCs9Dh1upIa5UUN2ulte871iB+8yzzKbjtxyQ
 C2LlKg7KTbzZl+TwU8NVvBuoJistOHlA54z4tthVYqAjRSAO8F0v4tP9QvZ+szd9Jcux
 Jrkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715749655; x=1716354455;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3dNmc9k+3L5Q/PC79vfVFw6J4EAIC1YvQTTCzEdyPfI=;
 b=xPdjW5dsaMebVV19Ig00pvdwHFG65gRCKVBaTXETQ/6SJ6uZTAOScXnyjIROy2SP/P
 EksOCJxv5Qf1043n2eG8dBP8kNgTCNDwBtOiP8x40C6BRV5R3rSV1flhOSqGgjtWeIFB
 EAIlda7rV8dULZ/wXaKl5ZZhEFi93srOec1PV/N4mFjr95qhZvBS+i+YCDA01PQvs3c6
 A9X64WO16HWgl1Kd1jQLiVpINupFUBRcbJHM6gTjpi9VUS7OAgO0anQLd2YXKqjHY/0p
 JkR3dx+BTRHvVnCbTy2IVKAWmaxeDtKmNtr0r3AZ9FYxrnLNgE3VmWMrLtOGukETDpuf
 vAtA==
X-Gm-Message-State: AOJu0Yy+kQdkJw3UPVkeHqbth9vql52gLMuqBoN0/oFMOu5HWhOHWwhk
 8QMHX1nK3JVLlPvEzbZncMAlFjlH4fdhAY8Q38ITBmk6/RN48+BtCER+1Eh31OSe5bdqxjZfKbD
 7
X-Google-Smtp-Source: AGHT+IEIzR80GvqtiEzqVBJ2lSyP8EMZpTK7rCYcyc2ShMpRwSA4cD3sGvQKFevMoznU9pW+C5yquQ==
X-Received: by 2002:a05:6512:138e:b0:520:5261:9cd0 with SMTP id
 2adb3069b0e04-5221006cc86mr11130753e87.57.1715749655243; 
 Tue, 14 May 2024 22:07:35 -0700 (PDT)
Received: from localhost (111-240-139-253.dynamic-ip.hinet.net.
 [111.240.139.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2b5e02bcf6asm11328088a91.1.2024.05.14.22.07.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 May 2024 22:07:34 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v16 06/20] libtasn1: compile into asn1 module
Date: Wed, 15 May 2024 13:06:58 +0800
Message-Id: <20240515050712.21495-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240515050712.21495-1-glin@suse.com>
References: <20240515050712.21495-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::12b;
 envelope-from=glin@suse.com; helo=mail-lf1-x12b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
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
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysrKwogZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyB8IDI2ICsrKysrKysrKysrKysrKysrKysrKysrKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDQxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDhl
MWIxZDlmMy4uMTA5YjE5ODUxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yNjAwLDMgKzI2MDAsMTgg
QEAgbW9kdWxlID0gewogICBlbmFibGUgPSBlZmk7CiAgIGRlcGVuZHMgPSBwYXJ0X2dwdDsKIH07
CisKK21vZHVsZSA9IHsKKyAgbmFtZSA9IGFzbjE7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9s
aWIvZGVjb2RpbmcuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9jb2RpbmcuYzsKKyAg
Y29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0
YXNuMS9saWIvc3RydWN0dXJlLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIvcGFyc2Vy
X2F1eC5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2dzdHIuYzsKKyAgY29tbW9uID0g
bGliL2xpYnRhc24xL2xpYi9lcnJvcnMuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xX3dyYXAv
d3JhcC5jOworICBjZmxhZ3MgPSAnJChDRkxBR1NfUE9TSVgpICQoQ0ZMQUdTX0dOVUxJQiknOwor
ICAvLyAtV25vLXR5cGUtbGltaXRzIGNvbWVzIGZyb20gbGlidGFzbjEncyBjb25maWd1cmUuYWMK
KyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCkgJChDUFBGTEFHU19HTlVMSUIpIC1JJChz
cmNkaXIpL2xpYi9saWJ0YXNuMS9saWIgLVduby10eXBlLWxpbWl0cyc7Cit9OwpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyBiL2dydWItY29yZS9saWIvbGli
dGFzbjFfd3JhcC93cmFwLmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi42
MjJiYTk0MmUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAv
d3JhcC5jCkBAIC0wLDAgKzEsMjYgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMCBJQk0gQ29ycG9yYXRpb24KKyAqCisg
KiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3Ig
bW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9wdGlv
bikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhl
IGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFO
VFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJ
TElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ug
c2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5v
cmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9kbC5oPgorCisvKgorICogbGli
dGFzbjEgaXMgcHJvdmlkZWQgdW5kZXIgTEdQTDIuMSssIHdoaWNoIGlzIGNvbXBhdGlibGUKKyAq
IHdpdGggR1BMMysuIEFzIEdydWIgYXMgYSB3aG9sZSBpcyB1bmRlciBHUEwzKywgdGhpcyBtb2R1
bGUKKyAqIGlzIHRoZXJlZm9yZSB1bmRlciBHUEwzKyBhbHNvLgorICovCitHUlVCX01PRF9MSUNF
TlNFICgiR1BMdjMrIik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
