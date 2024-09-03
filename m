Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7DFFCD379F
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 17:31:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXLr-0006vi-2i; Tue, 03 Sep 2024 13:29:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXLo-0006mY-Rb
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:29:56 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXLm-0004c8-AS
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:29:56 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2f406034874so68005011fa.1
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:29:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725384592; x=1725989392; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qXVJ7hBMRsin0Wv7XAxrw+4anGlEIORsc2qvZvgu1xc=;
 b=cxUU6HYynVESovkN7m/epQExBME9I5Kqn2oBFeU5l13iskq6XmW36uALWbrIMxT2NT
 a6ECZRqZ8gZm33AZkze5efCgWU6GUkn2n7F1HoVGtO4QXa9qy4+BhmvoocZDSA3x18Y1
 C8MC1stJmakO8myfjAN57/1p9XzDeAQMARmh81uGlDCmKtFDjI1sL19KcFgzep1Ew1sF
 ykHp3r6eEbD0zVjfPg0Tw6Dw3O3qtGXTX8Vyi5WzFfBDSvWipxcOAfiqH4nlvuZzw/5n
 8JAvwyu1Laec4v2NPkH0RVlZ+/hPY0KXC9NQQcsR+2jZdoUMe48rIzfgzOX8D2Y0FiJy
 vQXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725384592; x=1725989392;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qXVJ7hBMRsin0Wv7XAxrw+4anGlEIORsc2qvZvgu1xc=;
 b=vCjvNbbT3eDmcCrfNbKPD21hHkUeZCPDAoVq/ECvBv0j1LPvWzUW8vVvEui/cmYje3
 rpUmhKXV7bEzwB9JtvuPGdrvp3JBVWelKgMBe889npn2VBiJDQs72STMqMJEDDVsGPep
 hQct5tI4nneTzP3dR9B1sujW8TSrLv0oCd2sBUSTcyqGmHoKKmf/s/8MRoi5rjbax0oU
 0oV1ygLUXrzK/XxzZ9W2Uvi1VSzVRv2ODI42PCkx9QKWCSSw01xhIbNcxpiiyZknFv1+
 OJLeepc7p5lkUERwJevIYrM7vdwDavnIODj+OKp3Wsn+yi33CTNPySTYqEdYxNE0OtSB
 hXCg==
X-Gm-Message-State: AOJu0YzVvGj/QkMsVCJMgSsifRYBf5hcC29qMrN+L2N204bA/tzdk6Js
 ozzpCa4x/gKQspgSDpwX7lianDhBrHtDlZCp3BZuTXK7VxgsUzaNFWh9HbP6
X-Google-Smtp-Source: AGHT+IH+kkUpeqGJWs81xVCOhufuXxRd3Fn/t3rg+ht3KJCFqWWR49pZGXXHNGkPdXuMfz15lBqe1A==
X-Received: by 2002:a2e:1319:0:b0:2f3:e814:a90d with SMTP id
 38308e7fff4ca-2f64d4ab2d7mr11054821fa.28.1725384591822; 
 Tue, 03 Sep 2024 10:29:51 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f614ed1565sm22670011fa.6.2024.09.03.10.29.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:29:50 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v5 5/5] keccak: Disable acceleration with SSE asm
Date: Tue,  3 Sep 2024 20:29:34 +0300
Message-Id: <20240903172934.26772-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240903172934.26772-1-phcoder@gmail.com>
References: <20240903172934.26772-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
NjRfOCh1NjQgKmRzdCwgY29uc3QgYnl0ZSAqaW4pCisgewotLSAKMi4zOS4yCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
