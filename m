Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2463FC54F30
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:25:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQ5-0006pY-4Q; Sat, 24 May 2025 16:24:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQ3-0006pH-Gd
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:35 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQ2-0002EW-1P
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:35 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-551fc6d4a76so1148134e87.0
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118269; x=1748723069; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=XObzHMwstl1tr42od2iDTKcXeVzYOiJPWZ6R17T1LfQ=;
 b=h2603S1qiNrSe3T8DxbY/kuH/pE2arpb89Modh/dcamupKOsEIj9nTWCpGWjipul2f
 PzQEEDmt1S+gBn4TytOPMAQv/s7apfinjET3hBCqy/qt6ypFVmyTndFUrptF+V3rBES/
 k8dZ1ZnPTCgdqYbPaXBquscp2i3OrR1Ip0bk9q6CG22rNq33pghlSlr8ChxG622yRJKY
 169EeO4ctxF2OTrPuhXhKHz6+yCO0X51OSKtMs87ZxZJq3ib2jArG2lrA99AV+FJZjR3
 GMJASHPOqbnlR7UQbnmYJrtVVNNYYeLDgbpopikLCduCVaCxT6QZp5mWDCgFFmd+HaKd
 7nbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118269; x=1748723069;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=XObzHMwstl1tr42od2iDTKcXeVzYOiJPWZ6R17T1LfQ=;
 b=Gt5Z4HM+hseDE49NVIbkBspHjFtVWswg75aoQmwV/0poPx/ANHQ5hTYy2IbOy9ljU5
 NKUApi9Z0K2IdFfnXgDtxO4EbT/tWYz8kQbBnIPJ1tALFZxnB1k4IEh/xvek3uY0uqvw
 gjhNVjEy4PXRvWJM7iLt5QxrubCsUS5yIwBsqULPgrCWIR2eRbQwgCKreC7QZStq8Xo1
 Mgv2I1HW78MYXZbJXFDQtLLBdepb39u7PhZ5w7KoOdH1oQpDCn1UeDEQI+z7l0FDJIJK
 SCd6zBfgp2icLh98H988gzMYftqdtp1Cvi6OgXJUGu49rqXzlY1O/teMEeyPqcxg1rxQ
 Y1og==
X-Gm-Message-State: AOJu0YyHBVyQeAVYEdddrZkehMHe9NsRb0nvMcXDL9HQTFXUJJfDmJ9g
 MKAVKR20IvsbiqWCYHx8pKGhDVKcCy/jD2O+f7BmsjaIT9ukstRRHlQdwaN0tw==
X-Gm-Gg: ASbGncubUrZv5cRVTq/YD9QAvH00YlMQqPyURbOIkxqg1hsCBhiqlDXLmZvjztjFSmY
 ooLovi7tSaz7izg6gcHLaDlRV3thNLoCNis8I9q/vTxXYgAuCn4Fxy4qua0tHoOx6CfzYy4SXri
 dAaKfiL1doP/9sjl41Ray+94wFQxIj93tK2g8R0/JzD6RnqjkupkU8CQXHuqVlWwDzM6g/Yrddw
 9gbrTGXRF5BAPDgb/hCxRQrxY/UA042dYIPh5FdSjGxwx0T+wr+AXXpRbTk1ykH4SSPpr9EOOIN
 aXAZGaID67OmWBXbSbv12p9OFGVTbSFC9KdNEZy2/YwS9HiFfLBYZcpqngLdezkviw==
X-Google-Smtp-Source: AGHT+IE1FWIKuu16zlxEANY4vzRUgm7egHstW4Aybvb0duXv7/B7DrgvePMzuVwlitMnZaVeY+orjQ==
X-Received: by 2002:a05:6512:2312:b0:54d:676c:ddfa with SMTP id
 2adb3069b0e04-5521c7b0e28mr919417e87.4.1748118268739; 
 Sat, 24 May 2025 13:24:28 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-550e702d5d6sm4437083e87.182.2025.05.24.13.24.28
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:28 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v13 00/13] Upgrade to libgcrypt 1.11
Date: Sat, 24 May 2025 20:22:52 +0000
Message-ID: <20250524202424.840406-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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

VXBncmFkZSB0byBsaWJnY3J5cHQgMS4xMQoKQ2hhbmdlcyBmcm9tIHYxMjoKKiBJbXBvcnQgYmxh
a2VfdmxfaGFzaAoqIFJlbW92ZSBjaGFuZ2VzIHRvIGI2NGRlYyBhbmQgdXNlIGEgc3BlY2lhbCBo
ZWFkZXIgaW5zdGVhZAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
