Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD922CA0ED3
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 15:30:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sl8zb-0008Rz-5q; Mon, 02 Sep 2024 11:29:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sl8zR-0008MT-Ap
 for grub-devel@gnu.org; Mon, 02 Sep 2024 11:29:14 -0400
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sl8zO-00039k-Kn
 for grub-devel@gnu.org; Mon, 02 Sep 2024 11:29:13 -0400
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-5343617fdddso7501199e87.0
 for <grub-devel@gnu.org>; Mon, 02 Sep 2024 08:29:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725290948; x=1725895748; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qXVJ7hBMRsin0Wv7XAxrw+4anGlEIORsc2qvZvgu1xc=;
 b=GelH/V+VX86XpJPKBfiZX5wITDJt6nL5F4furEOFgYPaOeNHcbO3c7tqtlx+JwyASo
 Mzu53/dT5RZDgqmbvlsZGI/KKb6s2tL8fz39xh9W/JtokmiIgCI9kSmigmKeGv4QqW7v
 yfQB/wumpL41d4ivq/m+WpZikXCoJryMvA8UMzaC8WPTwM9+29LPibp3u9Op1opFVrEe
 5+eoIPOL/V6BQBsypcA1D82lYM/yiZka7evsGGDv6Wxx511NVfgl78BastRqZwky2SuW
 /vKmdsic9Xnyj8GQ1Ya5vdt00Zmkdr81RyENyVzQldtFQH/xsKbSY98gR76D4D8RIh7L
 Ehfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725290948; x=1725895748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qXVJ7hBMRsin0Wv7XAxrw+4anGlEIORsc2qvZvgu1xc=;
 b=p6LR5h4F69/fNSAM0dTBoC8vfXeeMl3H/Q13Eq9NRYBhxjm+dSn5TniBkjbodv0UOU
 wQDwHfOeuSlhAEnlGoENSovit4yRFD8xC62wboypgV+oPfBPyOkeV56fZqVCCP5pQXdZ
 SfO9yaJenyVP+/0/LzFXA1CyvPOFR7l810e7drP5dZfoeKtwjvF9vT0rrL3KeG1sfn64
 sV2vtXr4iWwQtPerlE6AA7ks56zzatGqfmUFQvkLXHDRL4vmH2YOUJaTnAOsU+/Doplb
 1gUUbojr3dfZkgdv2Lgn1BxDfdhFS1pgTd4itxoin8Xf/Ax5KYlipP/Dv81YyhA0aQnG
 ryBw==
X-Gm-Message-State: AOJu0YxlyCA3sbUB2Z38Ip6G8026+L4cDDv21/8yLufujZ3pbR0mEXcu
 nWzok3SdaIueJZ7U97ODkbPxajwPjfc64YvxnRqHeginQydR6joe1J9b3w7B
X-Google-Smtp-Source: AGHT+IFsKxKFjwyQvbhbemGc34LeXGrkOKcphyA4RJVmrgZUH8xDleT8va/6QR3wqxM5dTxuFROKhw==
X-Received: by 2002:a05:6512:1151:b0:533:3fc8:9ab9 with SMTP id
 2adb3069b0e04-53546b5a311mr8080269e87.34.1725290947752; 
 Mon, 02 Sep 2024 08:29:07 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354084f1e7sm1660631e87.284.2024.09.02.08.29.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 02 Sep 2024 08:29:07 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v4 5/5] keccak: Disable acceleration with SSE asm
Date: Mon,  2 Sep 2024 18:28:39 +0300
Message-Id: <20240902152840.5984-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240902152840.5984-1-phcoder@gmail.com>
References: <20240902152840.5984-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::133;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x133.google.com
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
