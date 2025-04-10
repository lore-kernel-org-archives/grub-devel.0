Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D689AC3601E
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 22:02:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2zy9-0002VW-VK; Thu, 10 Apr 2025 18:01:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zy1-0002Uw-OA
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:01:50 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zy0-00042s-An
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:01:49 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-43ce71582e9so11248345e9.1
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 15:01:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744322505; x=1744927305; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=d9X/vJqN1fi6pA0YwjG9fuW1TE7ACc7hcAftX+shI3w=;
 b=GKfjiQvUhxBDasg9P+wJ4YHub8WP3ZRi6NG2ypifL2gs2Qgh4aNQUMgCMgMlkIW9QH
 ss1jDvonJ5WfBiU7Tx1AMqdx1bp43nKHgYWv+zm6dpIdiUs3ypvh/BUTrR8U/ZdMDypO
 xixd4MKk+mPYKurC1Ov36bzTGyGaPPel13xlB2AWVLDxf7iVFM5XCFNd73P2v8lis/Cd
 QOdo/jFdEB1enLnj0HBriwgmT4jJoFvasHGgwWdKBlSENruDKSKop4qcPh41nIgK3O7D
 TYW0wVAUWvS4FkpIsv6yOPLLC8xr17Zi/RSQicijvVQn4EnFFmipQL1zAIBmMF5oqyyX
 J1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744322505; x=1744927305;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=d9X/vJqN1fi6pA0YwjG9fuW1TE7ACc7hcAftX+shI3w=;
 b=XO/6q+qEspRdo1JR9ZZa0Pkn0vL7K93BEWP74+13Pr/GRXLPV9twvXzf0/HrQpGJ2Q
 wJNoiKYV5qg2fE6g6LaRswaAuJqTEiiKdYS5lOwEi4+Qhsj2vpKuRa5mLzI9nO3Ohs37
 2a0qsQaxNuh/H0l7yG7BxpLAY5xzw+0zB11SX5Wpx2Fqr812sGQHdr1p7STPl6fWH8Lr
 GxZ2Y2rz60dTCnvESqzzad6ppjHtEO9O+ZGLhy9d+V1XhokrW7a7uKG2d1VU9KkvNPRB
 sCbSqUvoaE3siIYdZ32h5Wk6vlXZP98COmF8aMnLOrBl1KLBYqKjw0/Xb62b58D310Kz
 jsWA==
X-Gm-Message-State: AOJu0Yz4G/IWgqZeStFliZ0pc7OdMuaEN/hmxi7fGR44ZbA/LyIKzWQP
 1iMzerKdSYQbzFXeU2/nzXSnkGSTML4DsPawdWYRvboaCiN2YcyCNCodQS1W
X-Gm-Gg: ASbGnct3uCcyd9BT0X1g6fNCL8ncmNAita063s0VHamWjBVVzG13vdkXaz2sGCLHJAi
 S3EDzwMp0ywYACfPwyok1LW7ojtWrmfG3k3XCKoiZnXcMJa62Jw4CE+JF9wxezMlXm9QLjkgkUz
 nIf1Gk2eQNdB7g/QsHRy4nBPzxBTlugAUsSJ+1SYnnwTcVRK8DS/8jMnoacRL6ifrVTLTE2Rgbr
 g19KBlbgxvMOFoqx1Fj79q4GfbxZ0QGpntPNcpHOAx/cPJfJV/tF9thP5o8hM94AAdjD9iYkp6P
 PeAhqWZ4oBl6CYOZ3ulCIzUpSNOeIPy4jFSkcunVYg==
X-Google-Smtp-Source: AGHT+IH+dFUeQjsF3nXDy6OOdkD9k4jX7s8c0GAtEI+fADb0l+bj9BIl3mJd/ThNm5W+LptrC3NUDQ==
X-Received: by 2002:a05:600c:3591:b0:43d:54a:221c with SMTP id
 5b1f17b1804b1-43f3a959e43mr1558935e9.18.1744322505281; 
 Thu, 10 Apr 2025 15:01:45 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43f233c824bsm63918045e9.24.2025.04.10.15.01.44
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Apr 2025 15:01:44 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v11 00/14] Update libgcrypt to 1.11
Date: Thu, 10 Apr 2025 22:00:08 +0000
Message-ID: <20250410220138.3983879-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x332.google.com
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

Q2hhbmdlcyBmcm9tIHYxMDoKKiBNYWRlIGNvbXBhdGlibGUgd2l0aCBweXRob24gdjMuNAoqIEZp
eGVkIHB5bGludCB3YXJuaW5ncwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
