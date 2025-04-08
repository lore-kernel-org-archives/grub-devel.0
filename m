Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13008C369A5
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 18:49:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2Dzo-0007F5-AA; Tue, 08 Apr 2025 14:48:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dze-0007Cu-S8
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:19 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2Dzb-0003Do-N8
 for grub-devel@gnu.org; Tue, 08 Apr 2025 14:48:17 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-39c2688619bso3679341f8f.1
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 11:48:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744138088; x=1744742888; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=LVdXMAtBmHDdec7nPRJ0py9Z6FDYaj3k6JgjK03yuRU=;
 b=ao/v5ToRK2ZFaNPPLx4q8QoQXwAvFbVB3i8NN6yKs9W4UGhjinm9p6flMI6rr6fVCO
 +Kt9g4WmIipzZVXvvbYSaFFzqBIpAAxITrgeqcT1aFMGRQFiXWdvH9lXm2NrDHfig0lZ
 t137y1OV5z5fBXwXnKHtFVJYtYy5IUlpvqXc/jot4+MIHRsqLA9gK9ZYE8Tm9j6lwM0D
 E0MONTNdwnhM1fZZb/VXFRRd7oq81VCrqsKWNLFyt8HqKQkae7byEyNGgYWjnU8015tB
 i+lxb9sy1JijsZZMVs36HgPcVde4BYVvaZWlBjo3uVNz44PAjJrvpHXjvYanjypTgpkC
 RnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744138088; x=1744742888;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LVdXMAtBmHDdec7nPRJ0py9Z6FDYaj3k6JgjK03yuRU=;
 b=AzodS8QtGUXolNKySd3Bb3M0t2XZ8zf/Fg9f7hiRF8HtKW9LIC8zO2siPoQQrHXF+9
 FJfyY9WxIcQBZYTgX/dyRrL87fmu3aZpvoy3uy+JsnPgFmlihJHKXsaw+Z7a7pDZfTaa
 5AMC3gVJET1fOTh71NyA84/AFbwLvWwCBCQJ+wjtqF9cUGUw7YvOiCHEhYs3YRzyXKIA
 OwymVTZaUkfkGSSkH3yNgqd74rRgczl4WN5YcEx0c+c2i4I4HscGDSFEWoBFXcWM00v8
 o9OUHnDlYKZQSc6uQBN3ILr475+/5SMVb1YGY/8SWwOiOPseMz4OOtAlq4SySVkLNWYY
 av/Q==
X-Gm-Message-State: AOJu0YxuonEUDLmDag/mhVCh2j1KKq7D3cPjm4onFu8ddb6d69piRIru
 H4F78VH4HShCKvL5/x3DCP5Pmzo9HdnC63yaAwBl4NujOTJ5arUrHlJHupXn
X-Gm-Gg: ASbGncsR79d4ynLbvgaAtx9SBi6FrmuI4n2RT3zFzeza7N/wkAfHjjCgtfvVDgoFOMI
 +Y8OezpEaC4/KivRuy1ltSWOVPEjEmFuAiMpIJnMKmrnbClsSd0ZYwTKO4eMnCWil89UhuefpDV
 seMqqoLzR+wzpd2aMzes4LSNJ/vYERXL8NmgpMQIkjgZEylkngVPLWOwel9oMw976N3Dz32oYi1
 qA4cufWo2ifYip6VOFPfbYlqr+EzBA8kCPtNx639cPKD4mm8ZA3fXAI9XX804/G8Ml6yyLfvku4
 EwrzQy8mO0fjnLZkkE/2DINojE5XyycrvGo=
X-Google-Smtp-Source: AGHT+IEbgyZM3KQ3tFZJuzk/BOYtbX5ZkXgCasS7l8p1s71e+F8BalY8nYDO2+cF+TwO6UTc71hBwQ==
X-Received: by 2002:a05:6000:4023:b0:39a:c9cb:819f with SMTP id
 ffacd0b85a97d-39d87cdcc12mr240205f8f.37.1744138088426; 
 Tue, 08 Apr 2025 11:48:08 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43f11eb0511sm21634655e9.1.2025.04.08.11.48.07
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 11:48:08 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v10 00/12] Upgrade libgcrypt to 1.11
Date: Tue,  8 Apr 2025 18:46:17 +0000
Message-ID: <20250408184800.3517114-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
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

Q2hhbmdlcyBmcm9tIHY5OgoqIFNwbGl0IGFjY2lkZW50YWxseSBzcXVhc2hlZCB1bnJlbGF0ZWQg
cGF0Y2hlcwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
