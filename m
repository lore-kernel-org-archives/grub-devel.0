Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A4E2C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:06:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7sW-0003bz-5B; Sat, 03 May 2025 04:05:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sS-0003be-Qm
 for grub-devel@gnu.org; Sat, 03 May 2025 04:05:42 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sR-00080o-6x
 for grub-devel@gnu.org; Sat, 03 May 2025 04:05:40 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-30bf1d48843so23802301fa.2
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:05:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259536; x=1746864336; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=Q/97CK3zaoDjU8/WpYetxIznNJLq5xsV/n1OtrGLP+0=;
 b=AYJE1cU1eXhc2YCOzqeaaZJhICSLC9iMHycgOF0qJLEbgaoWxsUUkZoig+IzfNZfh9
 dpB62b4yHMf7oyoNxtOo0mSznP0e6yFH55VvkdyGgioYLI3ay2FvE8Q2H7d0LFl3bREe
 k83jIfmoCgvfcYCSML68hlZecZ6NMt6ofOYPoXO92CwFzs0jglYcM218T0wwIRhkiPcs
 /JbMslso7E+5DhBDZAZDg0tAJ5qt7XuazU9NcL6BR0F8SZpBGXu5tDvWHfIqtW1M452e
 BUNC3KeXpUwuY6pAEzuLNctx0it9PvXobSSIgfVEHjQwlElmg8/0Lj4n9EpwVxCknk0E
 /RUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259536; x=1746864336;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Q/97CK3zaoDjU8/WpYetxIznNJLq5xsV/n1OtrGLP+0=;
 b=vnShTr556NNa6jxxBmVhcqDKGi6qw3paBvSI63+HnM62+pj4W7GYdmMR8ZkLwSnZvK
 GfEYt+43bGKzYbOwzrfx9bA2TTDG42SZ0KAXxQJCkftI27W5wGYEhVMAh5IZvG2Qqb1D
 d/yP/u1+EPFPqSVdWKPrn9Z9KJSoJzJzqyyOmQ0nKFAXYd60XxC9V+Y5bNWsc6cE4ieK
 uU1cPqcFU0F0ofTzhBs7Y42iXwGqelSuX/dojmUKBwQEta0u6I25bhkXStkVDAYVq6HF
 SHltZKwMXUuJp24PL35fnTla7YNkoMtzdt8fY++gqiPa9j31q2K/3JcWTRRhgOjaT0ub
 OPTQ==
X-Gm-Message-State: AOJu0Yxo6416QitwJEpS/QGiGIKjzuLgU1X7fn9KunvSqalJpk4rjhfu
 6ZWDdrkp4Rk9V014DRjQn/wEVM2+Eu63L2SlRI5nlC//Jqtxb/bOkQea0A==
X-Gm-Gg: ASbGncubY303aZd3eQPEDz/wSyGUPZ7Ik3RHxLcSy4x1+AmYEyP2gS9ociDCTmjfIGw
 vXx+5Wvruej1M9vZ+LBf6jN3pDHrQPHHzRhezHIxKT2P1S6ZEXyY3DsA8geHLzttLRS2mE6eM8X
 es16x272K/N+2or3fV/9HFyY75GBWOGIW7BbKtiTIMxAuVTlh9N+oVFOJc//p9z4iVaZKueMuLI
 bG77rCrwLsGgPjb0XtIfX4PZZGmnqFI/TGvL5KCiLhZEitmNDvKCM6ISId1nsalWZwPPk7gUVkl
 DqKtsl+QAbR/LDwvNALuCfF5hcavW1A2jzj+n/M5CtEY
X-Google-Smtp-Source: AGHT+IGWz+yOenBfl/EVBTWHY/N2ZTZKNZzOSBxtUMUd1UlPmSq47EEL/HuhI6rj+aqQGAx5VbgA4g==
X-Received: by 2002:a05:651c:b21:b0:30b:ed8c:b1e7 with SMTP id
 38308e7fff4ca-3234905905amr1063041fa.18.1746259535454; 
 Sat, 03 May 2025 01:05:35 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-32029306833sm6610781fa.52.2025.05.03.01.05.34
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:05:35 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/3] Use -shared compilation instead of -Wl,-r
Date: Sat,  3 May 2025 08:04:21 +0000
Message-ID: <20250503080528.13240-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
aXNjdjMyLWVmaSBmb3IgcWVtdSwgb3IgYW55CmJvYXJkIGZvciB0aGlzIG1hdHRlci4KCkNoYW5n
ZSBpbiB2MjoKKiBGaXhlZCBpMzg2LWVmaQoqIEZpeGVkIHdpbmRvd3MgY29tcGlsYXRpb24KCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
