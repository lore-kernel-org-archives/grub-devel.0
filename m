Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E54DC36010
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 13:00:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzbEC-0002eJ-M4; Tue, 01 Apr 2025 09:00:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzbDX-0002Se-Q8
 for grub-devel@gnu.org; Tue, 01 Apr 2025 08:59:50 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzbDS-0007D8-Ss
 for grub-devel@gnu.org; Tue, 01 Apr 2025 08:59:45 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-39ac9aea656so4546892f8f.3
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 05:59:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743512379; x=1744117179; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l1EO1Xet9BCx9RtsvN/FcxnFsXCGhA/XKnxmRCrBdQU=;
 b=iVQqw470G7F+hVn9SkLR9a6QvPw364XmWxJrM/TfNFS0xwprGFbgpaGmtEmT8XV2zi
 BHye+7pBdkeaSwxke8TdP6LHIugiuCR8hJvWoowhlOt7fCnhNkRj6SH1MinvDOTXUSOx
 AanQg9NxkKVEUCk2vsZsdIlLUOwXSrx/zOeCmO92fo7Joc3mubyk9AzGFIvWGazh3bI/
 6n6dqh15ZhPbqYFHlC4T+nUXJbAUk/DDmfBjku+fAPwgz0UZMG8/2SR4SVCSYAfZZyP/
 HrBZw8ZMdEJedM7ipXVGk6+JYF+qQEmW//5wt6iqM0LmOw/QWLwnMzA6r8a6ba59Vj+J
 gN6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743512379; x=1744117179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l1EO1Xet9BCx9RtsvN/FcxnFsXCGhA/XKnxmRCrBdQU=;
 b=VTnjUnEMJ8jqLlCIETu9pIaOg2CPZ3NUK0g/emATiJjF3HZdM02ejVt7PXQiMW0l7x
 bl8SrmRfJI1npP9NMKS8SfmgzPDPVdL84LlrHy2SiefCOXPCu7gE587bjUDWF6ylFTow
 8BWWIRcBcjN0KxTtG6W/DuijEsS9Kob53AJpG64bI/WiNzlPvwJLWhzjMdkMUXZoWpJU
 4SqFwAlpaLuL2iNwWRjv7pkQZVqZD7r/ZErs6xWfTugcEcdFoPRpIon8q64MI2l25FOf
 Z95S3xdtOSRhQUkh10oKOvye1++Yn2NuQQuBg+kJrdJPkEoYSzKlOy8tGdUFBTRHT1Jz
 jVQA==
X-Gm-Message-State: AOJu0Ywr5GnYjctnZi/HYzAzDXxC4M3Df2OTWIk6DA/CKpasMVYO2r+f
 BqluVBTby3O/r3phgpSjWkXV+UEF8Lit/4A5D2P5TVU5HBtVgpGilPhGBNpZ
X-Gm-Gg: ASbGnctDIpkMqc9rcFJDFYOGsPr0/9Q7cXRR63mOZVvRHkgPcBsCRIEaJDQfH44zpy9
 5f4v074vA+lsSE8hNtLQwUBtOP9+1icDnlvsOjgT6ODMwsk+87kBVmkYkP1IoTXqwl9V4s471Gt
 Z3V3BfJLPeLlsnC3Od7wWqCVUap5LmiLAWpUsaUS3OKFHUq5b6Um7ahWj/3XooKvmDitTcIElAv
 oeO4ZZ+XcO9w9JQUr/lkTsqFCVUUGI9ui2nlcUkoUR6+6TGqRVqJPn/BPAdWoElMMTsxKSV1QK/
 n+3COMIJO1nt1q+a/9ORMTanfBxUBA2DTym2
X-Google-Smtp-Source: AGHT+IGRBuyLx1GnvCG0y8TzdyuhQkiamOjWSi0An7miZ5yi4jFIRGatl54iqd9Fnniz24P6pyM0Ew==
X-Received: by 2002:a05:6000:1789:b0:391:3406:b4e2 with SMTP id
 ffacd0b85a97d-39c1211d59cmr9425710f8f.49.1743512378880; 
 Tue, 01 Apr 2025 05:59:38 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c0b662c05sm13898931f8f.23.2025.04.01.05.59.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 05:59:38 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 5/7] keccak: Disable acceleration with SSE asm
Date: Tue,  1 Apr 2025 15:58:56 +0300
Message-ID: <20250401125921.2794962-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250401125921.2794962-1-phcoder@gmail.com>
References: <20250401125921.2794962-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x42b.google.com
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

TGliZ2NyeXB0IGNvZGUgYXNzdW1lcyB0aGF0IG9uIHg2NCBhbGwgU1NFIHJlZ2lzdGVycyBhcmUg
ZmFpciBnYW1lLgpXaGlsZSBpdCdzIHRydWUgdGhhdCBDUFVzIGluIHF1ZXN0aW9uIHN1cHBvcnQg
aXQsIHdlIGRpc2FibGUgaXQgaW4Kb3VyIGNvbXBpbGF0aW9uIG9wdGlvbnMuIERpc2FibGUgdGhl
IG9mZmVuZGluZyBvcHRpbWl6YXRpb24uCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5l
bmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiAuLi4vbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAy
X2tlY2Nha19zc2UucGF0Y2ggfCAyMyArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMjMgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaCBiL2dydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEw
MDY0NAppbmRleCAwMDAwMDAwMDAuLmMxNTM1MThkYQotLS0gL2Rldi9udWxsCisrKyBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaApAQCAtMCwwICsx
LDIzIEBACitjb21taXQgYjBjZjA2MjcxZGE1ZmUyMDM2MDk1M2E1M2E0N2M2OWRhODk2NjljZAor
QXV0aG9yOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KK0RhdGU6ICAg
U3VuIEFwciA3IDA2OjMzOjExIDIwMjQgKzAzMDAKKworICAgIGtlY2NhazogRGlzYWJsZSBhY2Nl
bGVyYXRpb24gd2l0aCBTU0UgYXNtCisKKyAgICBMaWJnY3J5cHQgY29kZSBhc3N1bWVzIHRoYXQg
b24geDY0IGFsbCBTU0UgcmVnaXN0ZXJzIGFyZSBmYWlyIGdhbWUuCisgICAgV2hpbGUgaXQncyB0
cnVlIHRoYXQgQ1BVcyBpbiBxdWVzdGlvbiBzdXBwb3J0IGl0LCB3ZSBkaXNhYmxlIGl0IGluCisg
ICAgb3VyIGNvbXBpbGF0aW9uIG9wdGlvbnMuIERpc2FibGUgdGhlIG9mZmVuZGluZyBvcHRpbWl6
YXRpb24uCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2Vj
Y2FrLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMKK2luZGV4IDEx
ZTY0YjNlNy4uOGI1NzAyNjNiIDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIva2VjY2FrLmMKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
Y2lwaGVyL2tlY2Nhay5jCitAQCAtMjUxLDcgKzI1MSw3IEBAIGtlY2Nha19hYnNvcmJfbGFuZTMy
YmkodTMyICpsYW5lLCB1MzIgeDAsIHUzMiB4MSkKKyAvKiBDb25zdHJ1Y3QgZ2VuZXJpYyA2NC1i
aXQgaW1wbGVtZW50YXRpb24uICovCisgI2lmZGVmIFVTRV82NEJJVAorIAorLSNpZiBfX0dOVUNf
XyA+PSA0ICYmIGRlZmluZWQoX194ODZfNjRfXykKKysjaWYgX19HTlVDX18gPj0gNCAmJiBkZWZp
bmVkKF9feDg2XzY0X18pICYmIDAKKyAKKyBzdGF0aWMgaW5saW5lIHZvaWQgYWJzb3JiX2xhbmVz
NjRfOCh1NjQgKmRzdCwgY29uc3QgYnl0ZSAqaW4pCisgewotLSAKMi40OS4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
