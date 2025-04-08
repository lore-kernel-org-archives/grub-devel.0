Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45D40C369A2
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 15:15:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2Aff-0000n0-Np; Tue, 08 Apr 2025 11:15:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Afa-0000kG-5S
 for grub-devel@gnu.org; Tue, 08 Apr 2025 11:15:23 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2AfY-0007lj-6f
 for grub-devel@gnu.org; Tue, 08 Apr 2025 11:15:21 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-391342fc1f6so5036859f8f.1
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 08:15:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744125318; x=1744730118; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=BrH9kLwIhx7YzhGdiDoCF1Zr89+FKKZNyNR/25YdT98=;
 b=Rn7QTulVsKt8GaQapHbk24quiEWbcXU8CvELo92J1MRlYiBV25goV/BvCO2lZChWtI
 OjrtnxcLj135ETuMBis68EKY5LlwU/BRixq8awF2DgytJamusrIhCxTn6gAtO0CL50ig
 6kT7WnrXIw6Q08MXcVNKVajLyPVh31Gz8Q6KwHdWxAfWg+hQLmy0Gz2pLpFEnXumOV/v
 nuj8C3DnJG0MN53LKQNFdhivbhgorNO5tgf2/djAwy8jIiwhWwdxSJLDYQRYEtqTWCCm
 L3okkErrCri2lVTCUp3Pxfa+S/Vww5y/dbY8vrDpgkdbxnqHQS7iJ/qnQBkfogNWeKFt
 vafA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744125318; x=1744730118;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=BrH9kLwIhx7YzhGdiDoCF1Zr89+FKKZNyNR/25YdT98=;
 b=HQ23xabFMZCy5MNPFKCIUSlIK4Siu6LhlCFfLDIkMvLP7k2ZbdhXXHjoMIabhYNBor
 r38Ot0GuFBniZJw0MABC98B6/qVF2lulwmPOHuXBEoLCGROLiS+So8r6TsjxXgAAPI1r
 JFsLjOf95vcKgDovnQUMsZGUK8bwBw2Ub+rWRT42OZM55y7qDQ8XpZUhdQ7Zx+CK4N7X
 tLBxByZHygW2fiahRMhdE7sZS0rO46gdaW7npf9IKWJCjvg5Si/Q75ltMe/nTT8QsCyy
 n2JaGE/nU6txAeo7OAmMNf+ds0+77ZDYzW/Qt1iyiGLdBGqs22WXCrEnV9QK+rbxvy03
 bXhg==
X-Gm-Message-State: AOJu0Yx0o/zH7zZWPLiuQTaeDGSom8JEAmZDSIGmtgOTXbcc+Oy2j+NW
 3bFW6+p7mw3iU2cor7I7xpwx+PVCE/F9CmtSrC03PCmGfIdQ1+AatJ7xbQ/T
X-Gm-Gg: ASbGncvhwj3ABDENDxAB9bqNH1hWE0Jdk5S+rhcf6zeogyzbHWMW6Ro745Vjk23yOSS
 NZKxkOAvA1V7yIPQbBxu95TMp9velWze9AmfVuz7DzKR9FDbSKl1DmI4cBJKPNl8IDxIeQgWMik
 7dDrYF5qAXVp1WhK8AfyonfDpYH8ch+71dfRcXPJbPmfTRw8UK/VphPDqUoWkIAI4elFK2pF6fA
 7BlbbOFFTN2e56lBeDJKfRoUTjn+TD3Ec9CcRwU5G4E5S/yRC701deg+bBcIwEWNBCEBfNS3+iw
 Yw8QC+u15IdRbNBSOgYBoCXaXmR3TYpAhPBx55q0ogx4gw==
X-Google-Smtp-Source: AGHT+IEEmmZTGps42l4Gsx0Bf0dC8OuaVhFnDkiBMyMNEg19R01vNpz2VuW1eodvK3n5q/TxkvLGEw==
X-Received: by 2002:a5d:5f83:0:b0:38b:d7d2:12f6 with SMTP id
 ffacd0b85a97d-39d0873fce3mr14002925f8f.2.1744125318028; 
 Tue, 08 Apr 2025 08:15:18 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c3020d661sm15572513f8f.66.2025.04.08.08.15.17
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 08:15:17 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/3] Use -shared compilation instead of -Wl,-r
Date: Tue,  8 Apr 2025 18:08:34 +0300
Message-ID: <20250408151425.3302110-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x42d.google.com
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

LVdsLC1yIGlzIGEgcGFydGlhbCBsaW5raW5nIGFuZCB0aGlzIGZpbGUgaXMgb25seSBpbnRlbmRl
ZCBhcyBpbnRlcm1lZGlhdGUKcmVzdWx0IGZvciBsaW5rZXIsIG5vdCByZWFsbHkgaW50ZW5kZWQg
Zm9yIGFueSBvdGhlciB1c2UuIFRvIG1ha2UgdGhlbQp1c2FibGUgd2UgZW5kIHVwIGRvaW5nIGFs
bCB0aGUgbGlua2VyIGpvYiB0d2ljZSBvdmVyOiBpbiBta2ltYWdlIGFuZAppbiBydW50aW1lLiAt
c2hhcmVkIG9uIHRoZSBvdGhlciBoYW5kIGlzIG1lYW50IHRvIGJlIGxvYWRlZCBhbmQgcmVsb2Nh
dGVkCmFuZCBoZW5jZSBpdCdzIHNpbXBsZXIgdG8gdXNlLgoKVGVzdGVkIG9uCmkzODYtcGMsIHg4
Nl82NC1lZmksIHBvd2VycGMtaWVlZTEyNzUsIGFybS1lZmksIHJpc2N2NjQtZWZpLAphcm02NC1l
ZmksIHNwYXJjNjQtaWVlZTEyNzUsIG1pcHNlbC1sb29uZ3NvbiwgbWlwcy1tYWx0YSBhbmQKbG9v
bmdhcmNoNjQtZWZpIHVzaW5nIHFlbXUKClRlc3RlZCBvbiBpYTY0LWVmaSB1c2luZyBza2kKVGVz
dGVkIG9uIGVtdQoKQ291bGRuJ3QgdGVzdCBvbiByaXNjdjMyIGFzIEkgY291bGRuJ3QgZmluZCBy
aXNjdjMyLWVmaSBmb3IgcWVtdSwgb3IgYW55CmJvYXJkIGZvciB0aGlzIG1hdHRlci4KCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
