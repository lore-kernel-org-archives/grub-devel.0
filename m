Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3FA84CCD195
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:03:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gMC-0005eA-C9; Fri, 17 Oct 2025 05:02:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gM8-0005dC-Bn
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:36 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLw-0007cY-DC
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:36 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3ee130237a8so1109623f8f.0
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691741; x=1761296541; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5EyP/rBLy5h3xUI0oEO7kE8OHrxSPzPtQD7XRpBrZSE=;
 b=Ef97RNO9WOwqnPski3ZQBz6xe6gEqGLG7LXyaxx9oZW7XKfJPRRqeieWDB+1rOThrX
 zUw/e6yX/4D0b9jGbIQRXw+DFXjJNS+g1amEuwCmwpPu196k9Q3JccahT1z600RlzTUn
 xhi1Fe4SfgSqiaXYmE6A4BOCcIWIV+eIO86/q0wWFtA5CihFoZnKhFpOR/P8CuY/ONii
 AJ+IiqpzklH/EUvi7uO2pvHdI/VBziWPB3N3D1S01NcT4qPAv0l9srAti0bdTT88tSbs
 aqTZjlBzFUlpnwz9rnJyMQt06aEWB4cve695qVmk11BMGXHCWThZqu2JqIm2LX35y8FJ
 zcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691741; x=1761296541;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5EyP/rBLy5h3xUI0oEO7kE8OHrxSPzPtQD7XRpBrZSE=;
 b=SJtlhrXvrvXrb63xAzkOkNMD9ztbzutw8OrYubmTkIhdX7AOUk2JeA5M0AMqmmT09g
 NLPcRnrN2GcoJ5lrrkpbxCRiAGprgZKYmG6b7dVfCw6XPZxGvDSz2ewUQAqC0PtApNJ6
 9R2djUfhztrnnCquLnwcBYkAQC771VKQ7e+bpcoqHGZD1jaOMNGZxqu3BSn/aD7CyM6z
 l4Kgd0yT/p6PofKtVxxhvlP2g29NV4s0Ja5D751n0/UD7+9dGo2jMpnif1Xlv94jSmlT
 tvWuNLZzgyirnvlrMokxvNa+kt+qi6NkHuxxwMUBieJp46nfYuGt+jf03LSbZciyFcPN
 ffkQ==
X-Gm-Message-State: AOJu0YxORj0matezGzkELeuNl4B9dxXeaAGGyEVoJumJaXOJj12EZ1J1
 AuvdI9YVSG8WPXW4btBMUVX9trw1NkY+ynQisG+ywTMUz8MX5uqJK4S8qLlGYuFoWxrHNoC7S9E
 TsmNt
X-Gm-Gg: ASbGncss9zLY2E2ucQSxMys9pGCYgbVmRK0ZrmK8Xf11TQyZEj2/egBTG/vAue3FSKp
 53nEYgRK5HG5dol9KfSDFDpQWGXgXcc1fVmPDOCmxxwIz3/b+thNh7YjwYqwkK4TcYw/hqMmCJX
 jE8mRDi4oihgSJtIzG9Tp5cHacZ6Zkwjp00Iw0DWYDVa1QKRnQYC6prlxDI3AyDRbuj2XWJstb5
 xlqV2pQ4JK/8S59wODe8F8SzRH0/9pVfTJ3N0UqGZFK8bKw4/FqSVs2z5Hv5QWpLOJOXghITrxU
 nqFY8jsjRrReMLrfzKE1ahlG20488Bw7yxQydXx2p60jK3IztL940WJ8J2HZhHmC62HF1MhpXxu
 M8gqWsukov9sPQKW+PWe77mOrZkMW3fjHeQwjudDJvtRCY38QSd8uSSIlpiH/cA80MEpp9hIEx5
 co8JtJl0zb5oks5Zm0NEJ5uPPBpy70JolmNS9uUArE+Q9sXl8bndshrlY/BCMp4jPthytAlOCBc
 7Ylxn8=
X-Google-Smtp-Source: AGHT+IEmx+aGqHz9yxztnJgmwBYCGqoqxFOzdNImCXLGsabg724tEQBzieBi9BkMJJqQo4R2+kuzsg==
X-Received: by 2002:a05:6000:1789:b0:427:5e3:7d74 with SMTP id
 ffacd0b85a97d-42705e37d97mr1415841f8f.23.1760691740979; 
 Fri, 17 Oct 2025 02:02:20 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2909931093asm57193085ad.6.2025.10.17.02.02.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:20 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 12/12] btrfs: update doc link for bootloader support
Date: Fri, 17 Oct 2025 17:01:43 +0800
Message-ID: <20251017090143.326215-13-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42d.google.com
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
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIG9sZCB3aWtpIGxpbmsgaXMgb2Jzb2xldGUgYW5kIG5vIGxvbmdlciB1cGRhdGVkLCBjaGFu
Z2UgaXQgdG8gdGhlCmN1cnJlbnQgZG9jdW1lbnRhdGlvbi4KClNpZ25lZC1vZmYtYnk6IE1pY2hh
ZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21w
YTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgfCAzICsrLQogMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy9idHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKaW5kZXggZmE1ZDg2MGViLi44OTI5
MzIwYTMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCisrKyBiL2dydWItY29yZS9m
cy9idHJmcy5jCkBAIC0yMzM0LDcgKzIzMzQsOCBAQCBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHsKIH07
CiAKIC8qCi0gKiBodHRwczovL2J0cmZzLndpa2kua2VybmVsLm9yZy9pbmRleC5waHAvTWFucGFn
ZS9idHJmcyg1KSNCT09UTE9BREVSX1NVUFBPUlQKKyAqIGh0dHBzOi8vYnRyZnMucmVhZHRoZWRv
Y3MuaW8vZW4vbGF0ZXN0L2J0cmZzLW1hbjUuaHRtbCNtYW4tYnRyZnM1LWJvb3Rsb2FkZXItc3Vw
cG9ydAorICogb3IgaW52b2tlICJtYW4gNSBidHJmcyIgYW5kIHZpc2l0IHRoZSAiYm9vdGxvYWRl
ciBzdXBwb3J0IiBzdWJzZWN0aW9uLgogICogVGhlIGZpcnN0IDEgTWlCIG9uIGVhY2ggZGV2aWNl
IGlzIHVudXNlZCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcHJpbWFyeQogICogc3VwZXJibG9jayB0
aGF0IGlzIG9uIHRoZSBvZmZzZXQgNjQgS2lCIGFuZCBzcGFucyA0IEtpQi4KICAqCi0tIAoyLjUx
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
