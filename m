Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0DF07C3DA49
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jul 2024 06:55:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sTc5y-0002Zz-JA; Tue, 16 Jul 2024 02:55:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTc5p-0002Z1-Rz
 for grub-devel@gnu.org; Tue, 16 Jul 2024 02:55:22 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTc5d-000081-D8
 for grub-devel@gnu.org; Tue, 16 Jul 2024 02:55:11 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2eedec7fbc4so32817151fa.0
 for <grub-devel@gnu.org>; Mon, 15 Jul 2024 23:55:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1721112905; x=1721717705; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=0cYxUB1becbJmEUKxJ4GpIe8sAncJkGDMRMCrbF2kPI=;
 b=VL9jXPbzqkQXketNlcAUhJEO8za7pl8nFDyTNRqtgiDXwYEP8eUd9y5SOYPVvtClnk
 iB316o9hSlo219Z44V7N1aC2/I6ZZSDJv7G/iEI7oH+3QZfiuwc5UGX3eqoLaqwMRllN
 1JwFBVokUnUiS2nDoEd7hPIHe/42bdzytHx22eAbanz+eVy/fvgfFgKQioX6BBxerbye
 wqJdtxiJGiG9KhsTveNq6V4DEeqSEZMDUd349or2Ju4K5Jq+eogPp7A/XXtly9hEMfVB
 PbS+PSCT3bF7aJWjju6tdV9H/8KM3KK2vEHRD1sb5aKnr/r0DydnfMjxjVPkbpifr4Hu
 kNvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1721112905; x=1721717705;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=0cYxUB1becbJmEUKxJ4GpIe8sAncJkGDMRMCrbF2kPI=;
 b=vFeT0AmPkOPVP5oYPg6TRJ3qthGeIyQcsDLab5+oxBjOhqeofFAsF9/7Jg2gVHWpEP
 F/RGv3ZiFo8lWQqhxGoSfvjmxHHWmM5iIqjJ3boQRCmFCEQKNeXy6zfSgroEUTLArg/P
 iNtfbUnEnvmcIanNJ6250KeqnqocpfCc9CJrJL/ocEX4137ZxObuKGYhZ7tcbPrLHF3v
 kBtrcxN+5UvHsBzwsRFoW/M4nLopnrkFUiaA7TTw8XX601bJPdf2XvTq/tJ38itNEstn
 jj3Vu9sZGoqaXWUIetYQLQ1td7xQcaP3OGkDzAh2YKELmu8I7GQnasepGeLMyg+/OIQk
 hejA==
X-Gm-Message-State: AOJu0YzwGFrz8Pa9y1GsS9rKEJZ7lp+jgZXp3aWGAfCuLlYmCH+4mUss
 4467/iOAUR2GPwthVQIkN6IjmB4O6TXAxCUV5X6EBdBFiKDWPVRxpBOYqvMKpy6TTuPYDeAsKH6
 5
X-Google-Smtp-Source: AGHT+IEEoE13AGeIMoSlp48q7/97jvfMJcPAlIS937BNR2RSaNWbZX94fyI5ac9CpGM14E6VI06PLA==
X-Received: by 2002:a2e:9c03:0:b0:2ec:2d75:509c with SMTP id
 38308e7fff4ca-2eef41ecabdmr7179751fa.46.1721112904773; 
 Mon, 15 Jul 2024 23:55:04 -0700 (PDT)
Received: from localhost (36-229-168-76.dynamic-ip.hinet.net. [36.229.168.76])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-70b7ec7d4edsm5512684b3a.104.2024.07.15.23.55.03
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Jul 2024 23:55:04 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] bli: Fix crash in get_part_uuid
Date: Tue, 16 Jul 2024 14:55:00 +0800
Message-ID: <20240716065500.17142-1-mchang@suse.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::232;
 envelope-from=mchang@suse.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGdldF9wYXJ0X3V1aWQoKSBmdW5jdGlvbiBtYWRlIGFuIGFzc3VtcHRpb24gdGhhdCB0aGUg
dGFyZ2V0IGdydWIKZGV2aWNlIGlzIGEgcGFydGl0aW9uIGRldmljZSBhbmQgYWNjZXNzZWQgZGV2
aWNlLT5kaXNrLT5wYXJ0aXRpb24Kd2l0aG91dCBjaGVja2luZyBmb3IgTlVMTC4gVGhlcmUgYXJl
IGZvdXIgc2l0dWF0aW9ucyB3aGVyZSB0aGlzCmFzc3VtcHRpb24gaXMgcHJvYmxlbWF0aWM6Cgox
LiBUaGUgZGV2aWNlIGlzIGEgbmV0IGRldmljZSBpbnN0ZWFkIG9mIGEgZGlzay4KMi4gVGhlIGRl
dmljZSBpcyBhbiBhYnN0cmFjdGlvbiBkZXZpY2UsIGxpa2UgTFZNLCBSQUlELCBvciBDUllQVE8s
IHdoaWNoCiAgIGlzIG1vc3RseSBsb2dpY2FsICJkaXNrIiAoKGx2bWlkLzxVVUlEPikgYW5kIHNv
IG9uKS4KMy4gRmlybXdhcmUgUkFJRCBtYXkgcHJlc2VudCB0aGUgRVNQIHRvIGdydWIgYXMgYW4g
RUZJIGRpc2sgKGhkMCkgZGV2aWNlCiAgIGlmIGl0IGlzIGNvbnRhaW5lZCB3aXRoaW4gYSBMaW51
eCBzb2Z0d2FyZSBSQUlELgo0LiBXaGVuIGJvb3RpbmcgZnJvbSBhbiBJU08sIHRoZSBFU1AgaXMg
dHJlYXRlZCBhcyBhbiBFbCBUb3JpdG8gaW1hZ2UgaW4KICAgdGhlIGJvb3QgY2F0YWxvZy4gSXQg
aXMgdGhlcmVmb3JlIHByZXNlbnRlZCBieSBmaXJtd2FyZSBhbmQKICAgaW50ZXJwcmV0ZWQgYnkg
Z3J1YiBhcyBhIGRpc2sgKGNkMCkuCgpBcyBhIHJlc3VsdCwgZ2V0X3BhcnRfdXVpZCgpIGNvdWxk
IGxlYWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UKYW5kIHRyaWdnZXIgYSBzeW5jaHJv
bm91cyBleGNlcHRpb24gZHVyaW5nIGJvb3QgaWYgdGhlIEVTUCBmYWxscyBpbnRvCm9uZSBvZiB0
aGVzZSBjYXRlZ29yaWVzLiBUaGlzIHBhdGNoIGZpeGVzIHRoZSBwcm9ibGVtIGJ5IGFkZGluZyB0
aGUKbmVjZXNzYXJ5IGNoZWNrcyB0byBoYW5kbGUgY2FzZXMgd2hlcmUgdGhlIEVTUCBpcyBub3Qg
YSBwYXJ0aXRpb24KZGV2aWNlLgoKQWRkaXRpb25hbGx5LCB0byBhdm9pZCBkaXNydXB0aW5nIHRo
ZSBib290IHByb2Nlc3MsIHRoaXMgcGF0Y2ggcmVsYXhlcwp0aGUgc2V2ZXJpdHkgb2YgdGhlIGVy
cm9ycyBpbiB0aGlzIGNvbnRleHQgdG8gbm9uLWNyaXRpY2FsLiBFcnJvcnMgd2lsbApiZSBsb2dn
ZWQsIGJ1dCB0aGV5IHdpbGwgbm90IHByZXZlbnQgdGhlIGJvb3QgcHJvY2VzcyBmcm9tIGNvbnRp
bnVpbmcuCgpGaXhlczogZTBmYTdkYzg0IChibGk6IEFkZCBhIG1vZHVsZSBmb3IgdGhlIEJvb3Qg
TG9hZGVyIEludGVyZmFjZSkKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9ibGkuYyB8IDIwICsrKysrKysrKysrKysr
KysrKystCiAxIGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYyBiL2dydWItY29yZS9jb21tYW5k
cy9ibGkuYwppbmRleCBlMGQ4YTU0ZjcuLjI5OGM1ZjcwYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2JsaS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwpAQCAtNDgsNiAr
NDgsMjIgQEAgZ2V0X3BhcnRfdXVpZCAoY29uc3QgY2hhciAqZGV2aWNlX25hbWUsIGNoYXIgKipw
YXJ0X3V1aWQpCiAgIGlmIChkZXZpY2UgPT0gTlVMTCkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
Z3J1Yl9lcnJubywgTl8oImNhbm5vdCBvcGVuIGRldmljZTogJXMiKSwgZGV2aWNlX25hbWUpOwog
CisgIGlmIChkZXZpY2UtPmRpc2sgPT0gTlVMTCkKKyAgICB7CisgICAgICBncnViX2RwcmludGYg
KCJibGkiLCAiJXMgaXMgbm90IGEgZGlzayBkZXZpY2UsIHBhcnR1dWlkIHNraXBwZWRcbiIsIGRl
dmljZV9uYW1lKTsKKyAgICAgICpwYXJ0X3V1aWQgPSBOVUxMOworICAgICAgZ3J1Yl9kZXZpY2Vf
Y2xvc2UgKGRldmljZSk7CisgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKyAgICB9CisKKyAg
aWYgKGRldmljZS0+ZGlzay0+cGFydGl0aW9uID09IE5VTEwpCisgICAgeworICAgICAgZ3J1Yl9k
cHJpbnRmICgiYmxpIiwgIiVzIGhhcyBubyBwYXJ0aXRpb24sIHBhcnR1dWlkIHNraXBwZWRcbiIs
IGRldmljZV9uYW1lKTsKKyAgICAgICpwYXJ0X3V1aWQgPSBOVUxMOworICAgICAgZ3J1Yl9kZXZp
Y2VfY2xvc2UgKGRldmljZSk7CisgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKyAgICB9CisK
ICAgZGlzayA9IGdydWJfZGlza19vcGVuIChkZXZpY2UtPmRpc2stPm5hbWUpOwogICBpZiAoZGlz
ayA9PSBOVUxMKQogICAgIHsKQEAgLTk5LDcgKzExNSw3IEBAIHNldF9sb2FkZXJfZGV2aWNlX3Bh
cnRfdXVpZCAodm9pZCkKIAogICBzdGF0dXMgPSBnZXRfcGFydF91dWlkIChkZXZpY2VfbmFtZSwg
JnBhcnRfdXVpZCk7CiAKLSAgaWYgKHN0YXR1cyA9PSBHUlVCX0VSUl9OT05FKQorICBpZiAoc3Rh
dHVzID09IEdSVUJfRVJSX05PTkUgJiYgcGFydF91dWlkKQogICAgIHN0YXR1cyA9IGdydWJfZWZp
X3NldF92YXJpYWJsZV90b19zdHJpbmcgKCJMb2FkZXJEZXZpY2VQYXJ0VVVJRCIsICZibGlfdmVu
ZG9yX2d1aWQsIHBhcnRfdXVpZCwKIAkJCQkJICAgICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNF
UlZJQ0VfQUNDRVNTIHwKIAkJCQkJICAgICAgR1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NF
U1MpOwpAQCAtMTE3LDQgKzEzMyw2IEBAIEdSVUJfTU9EX0lOSVQgKGJsaSkKIAkJCQkgICBHUlVC
X0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAogCQkJCSAgIEdSVUJfRUZJX1ZBUklB
QkxFX1JVTlRJTUVfQUNDRVNTKTsKICAgc2V0X2xvYWRlcl9kZXZpY2VfcGFydF91dWlkICgpOwor
ICAvKiBObyBlcnJvciBoZXJlIGlzIGNyaXRpY2FsLCBvdGhlciB0aGFuIGJlaW5nIGxvZ2dlZCAq
LworICBncnViX3ByaW50X2Vycm9yICgpOwogfQotLSAKMi40NS4yCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
