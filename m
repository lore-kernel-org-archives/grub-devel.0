Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 071FCCA0EDA
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 18:05:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulWsU-0008IJ-7W; Mon, 11 Aug 2025 14:04:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ulWsR-0008HW-RK
 for grub-devel@gnu.org; Mon, 11 Aug 2025 14:04:07 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ulWsH-0003qs-JH
 for grub-devel@gnu.org; Mon, 11 Aug 2025 14:04:06 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-459ddada9b1so43797975e9.0
 for <grub-devel@gnu.org>; Mon, 11 Aug 2025 11:03:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754935430; x=1755540230; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=eyazieZqOkEQ19GNLaXLDmt9EhWK7WZmtF93DFQcCkY=;
 b=nb3udCGHlIMYYg1JTjIi1VRzbkQBu0monyGKDUjVIkGGBJ4HjO4m54rsTol/kJuAqV
 1RPQlsf7gFoJaBV5TvMU5E6dQ0ornMvSq1hww0+arA7u64YnrFp46J/jUUozeTX+q0uJ
 GzwI4RXL3x4RvpcQgPaalPY8eX/nm0EZRdVa9NiGEwDUZmKchth1XEgZATIziDg45g/i
 kAWIgN9hh8itizdRItuN0SuBtPRdgZHpz9DXuCERIO6Gmea6XOc+brj3kUCqlmxYTPbM
 Cj3Ca/YA/WtNmvyOICF0w2PlxnVtA9hfKOgPY0qkdQ8LYznnA0fysgoVqVFBTC4CDrlq
 H4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754935430; x=1755540230;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=eyazieZqOkEQ19GNLaXLDmt9EhWK7WZmtF93DFQcCkY=;
 b=mpNplTWdvtpasfOWwoA7yIv9BJFjWB+jIJihlYCKVlcj4Fbhpn3TStqMAqOB4tFMcy
 Wp1IdVIMjyiblpw4y5sXJOnpfqGNKINsfTJoYdQ8Uf2rQaQml+/dtK7xyqPqthHSG2nY
 kuKXddM6QImhK2/FoLII7+9q+GJTYEOmhUx1VbUDTiCyu2AUjeSuA2S/6g7uwIoYMc2G
 ly6wL7IKSWrkYG2GPiU164vUveV8Y/5AQKM0BytlAPfeLP18q2GE4/EEl378ANts1uCK
 Ld9DZM1NaCt75sBaUc1TA4Q8P1NPaFP06qinhvcLsimQo+ES5sXkZLF/9KLNfuL/TpFm
 qLOw==
X-Gm-Message-State: AOJu0Yw/fMQgV9THX8G8aYUUDhyH3O+7udGQ3nZxpQfgEtVFWOzgrZEJ
 U/W14nRtweK0pf4SBny4FOmm0LpodsNdYkgxpTwrPxhzCYnAE63Vq2/ovksQJC0b8W8=
X-Gm-Gg: ASbGnctcVtWSbB7J7AQOt//E96FrFvPMQvuUT6nzEgmyzYogcyvOG6O40xM2k/zgIVU
 8/z/7NT326m+WgpHhgHhIekRWZ+baQhDuIQfnmObwiZsP1TlQOTi+sbJ3XrY1dherBNbv900J00
 QhorVVsiq+MDOMPFOugrQalehwzK9G+Muk7/i2c6GTCsWGMp5W99eYpy/LkFw42IJprkPGh7Qup
 fz+ldpYfOQTsQFS2+bkW/3whGjsqMXsJBMNPr23Nf1z4+Jcu0pXt7xzNXNrNeMPlL2VEbZ9mezE
 EymUzkUL+k614BvHNfgyQVhAy3tjGv7c5PngnMopsB2riKNoSs4hR+R4sVqglvSadHhTLp5tqOB
 hKH8X+2GtcdrkHMXNd0p1ikAmTmBl1y/c9164BpBwyAjFMIisFb9h0WCzTq0VVF5O
X-Google-Smtp-Source: AGHT+IHDOSRInX5K+6JHQtTQjlklE99tE2CjhE/vFgjbS6LvoC6qN+lZ6VZ5gOJWFGxT4x4czh3wIw==
X-Received: by 2002:a05:600c:a03:b0:459:d9a2:e952 with SMTP id
 5b1f17b1804b1-459f4e9e738mr109594015e9.1.1754935429965; 
 Mon, 11 Aug 2025 11:03:49 -0700 (PDT)
Received: from localhost (92-184-117-14.mobile.fr.orangecustomers.net.
 [92.184.117.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-459e5853104sm264635505e9.8.2025.08.11.11.03.49
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Aug 2025 11:03:49 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/1] relocator: Switch to own page table while moving chunks
Date: Mon, 11 Aug 2025 18:02:53 +0000
Message-ID: <20250811180337.207297-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x331.google.com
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

RGlmZmVyZW5jZXMgZnJvbSBwcmV2aW91cyB2ZXJzaW9uOgoKKiBSZXBsYWNlZCBsaXR0ZXJhbHMg
d2l0aCBkZWZpbmVzCiogQWRkZWQgY29tbWVudHMKKiByZW1vdmVkIGVtcHR5IGxpbmVzCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
