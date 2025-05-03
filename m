Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8FDEC369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:11:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7xz-0006H4-AX; Sat, 03 May 2025 04:11:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7xy-0006Gd-5D
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:22 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7xw-0001KY-HL
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:21 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-54afb5fcebaso3704405e87.3
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259878; x=1746864678; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sHc0kZt6/R/vFfHmthrR8Kt2UxQC+dIiDDuDoNBgAHY=;
 b=h/lMf5EPXtC/KtnClAta7VGCdTicymqnRKD1ceUds39P1GZlFu0aAudEiIJL4YM/UG
 3iU48DzW71SqAac1Nc8V0oRaqU/rVMuf+WLbaEywoLL7OkuYhY4v3uJlFl0UX4iCUvEc
 W2p+1VqG8qS6VfEVNg2sIsmqs74ZSoTs5W8O2O06nNtcGT0her6fI/P7RYl8h5e5fc8C
 WsHUEkScn1N2C+dVhg4RXA5WUf/A9Doc0yG9BiSRNQ4Mf+EzCdynlAfrY0Z3EttH3LQL
 vc5wJmbICErwzszgLUibf7GYNPMRSSHLP/mdSDUrt89bIYO+k4o8a2SuD5JvPjUaqAGe
 h7zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259878; x=1746864678;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sHc0kZt6/R/vFfHmthrR8Kt2UxQC+dIiDDuDoNBgAHY=;
 b=sRTv7N4bVyzyTsLXK+N3JRH8669c3DonLDY77z5ujbRUaLkwvBE/pyeqnswTk3G9+G
 aP7YwBD5CTkfQfrgXua6pz65PQ4lCu3ZsaGJzFDOQ7q8ARu4XIvLngaLrf9/cJa+UN3b
 UeXlK3XWGrP/pflLK3Ulv/sncMBiiQW6PVTbXTzorSKdZ71swMnowYJBQ4xw9ZP+18Vt
 Dv8/Fk9RpN8qq1c605D0eOnrt1phxTOxsRrQGw/I1L+SHL2PVtLRRGtj2/+ZRDrg3DjO
 QUU+DCJQvWWAyh7hVypZc7IZu7ZYtwnXkY+m1R8a1VXD2jso2IX8aM+DWWnOAPf7GkFD
 j5YA==
X-Gm-Message-State: AOJu0Yy+MXpIUrhj1NAN0jHl9AxFQrHsAvw4/SU8PLffayOcC+6EIEXr
 nxP6nYHsVaUnGpWQeVfWkwE8Uo+A1MUNkn6Ty7XUToj1eV02BYOntbT63A==
X-Gm-Gg: ASbGncufDKZVG2+CWYJckQ1FGV8GR7GRNumQSLrCb3vRMovDgyyiJAkq7Qfej/q9y7q
 Xh0EbVPbRbfLgbPZ4ERPDqi5dItf8XjsaZj2cy13W+XGmX2NsP3OjM6lQZ1nzWcpjlF74Mmyeqk
 FtOKIOpfywXFUY5MI3mKu8CntJnlzSOfpbFJ+59ZzjCq+SxZxMP4mPlaRYQzFN100xTeIBE7J0T
 CNfWEmHW937pIsJsbFIvun2rs1OyrgR0d1c4qISexMH54Y9NVoPtYpMWfhi9hgQWmwcouOQUx40
 PCA1iLbjB7g+am07rdnTj8eZuHxoLVoaXNtrY/rqMUcW
X-Google-Smtp-Source: AGHT+IHXvdLf5IbDjZ3lctveNO3ihTLLAALVkcXt44uG9G1BdhaJ9dC5JuUVMzjgx5MK0wrr0VVR8w==
X-Received: by 2002:a05:6512:3da8:b0:549:66c9:d0d9 with SMTP id
 2adb3069b0e04-54eb2487e30mr455697e87.53.1746259877683; 
 Sat, 03 May 2025 01:11:17 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3202a89ef11sm6902091fa.81.2025.05.03.01.11.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:17 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 2/9] compiler-rt: Add pei386_runtime_relocator stub
Date: Sat,  3 May 2025 08:06:50 +0000
Message-ID: <20250503081104.13555-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SXQncyBpbnNlcnRlZCBieSBtaW5ndyBhbmQgaXMgbWVhbmluZ2xlc3MgaW4gb3VyIGVudmlyb25t
ZW50CgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIHwgNCArKysrCiBpbmNsdWRlL2dy
dWIvY29tcGlsZXItcnQuaCAgIHwgMSArCiAyIGZpbGVzIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgYi9ncnViLWNvcmUv
a2Vybi9jb21waWxlci1ydC5jCmluZGV4IGVkYTY4OWEwYy4uMjhkM2M2MmZlIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jCisrKyBiL2dydWItY29yZS9rZXJuL2NvbXBp
bGVyLXJ0LmMKQEAgLTIxMCw2ICsyMTAsMTAgQEAgdm9pZCBfX19jaGtzdGtfbXMgKHZvaWQpCiB2
b2lkIF9fY2hrc3RrX21zICh2b2lkKQogewogfQorCit2b2lkIF9wZWkzODZfcnVudGltZV9yZWxv
Y2F0b3IgKHZvaWQpCit7Cit9CiAjZW5kaWYKIAogdW5pb24gY29tcG9uZW50NjQKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oIGIvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0
LmgKaW5kZXggMTc4MjhiMzIyLi5lMTM5ZWJjODcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9j
b21waWxlci1ydC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oCkBAIC0yMDcsNiAr
MjA3LDcgQEAgdm9pZCBFWFBPUlRfRlVOQyAoX19yZWdpc3Rlcl9mcmFtZV9pbmZvKSAodm9pZCk7
CiB2b2lkIEVYUE9SVF9GVU5DIChfX2RlcmVnaXN0ZXJfZnJhbWVfaW5mbykgKHZvaWQpOwogdm9p
ZCBFWFBPUlRfRlVOQyAoX19fY2hrc3RrX21zKSAodm9pZCk7CiB2b2lkIEVYUE9SVF9GVU5DIChf
X2Noa3N0a19tcykgKHZvaWQpOwordm9pZCBFWFBPUlRfRlVOQyAoX3BlaTM4Nl9ydW50aW1lX3Jl
bG9jYXRvcikgKHZvaWQpOwogI2VuZGlmCiAKICNlbmRpZgotLSAKMi40OS4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
