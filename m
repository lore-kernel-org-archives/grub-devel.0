Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8C15C19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:16:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobgS-0001Kn-UY; Sun, 02 Mar 2025 00:16:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgR-0001Kb-NN
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:11 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgP-00021h-IB
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:10 -0500
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-7c0b9f35dc7so483646685a.2
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740892568;
 x=1741497368; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t5LQm6ZYYAM173PZhVHzfVvW0GR1vUznERgAT3zUt/E=;
 b=pVCgwWb/MF67gEBwnh3N/ge39o47jr//A8h/A2tJnBLdYewSZ1f0reK7cGv0XRgdgh
 ouEYn9AxZQy12SW/fp173CvFtmnxHbi4DtYVQqKnyT50GKPMkDlHtN4gkJ6eXgwH4ZMQ
 rXhSFdukD9Q115i/7Jqk01yh4zjTT89fItHIrITtjwcbpVWRoSnPmX+3SWaducKpRK6y
 QBBpbbqBZK/9DbD1blnIYDDiWA/RTSZ+MFITV9Wi+bc3J61/YIcUNQ/3UbKwVbyZctby
 UVmykWr/35BncugO+J7rxyoNUrWYXkNf6pjrjmQgqT2ef8uIEujluVM12GBbVmFnNnkK
 nKWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740892568; x=1741497368;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t5LQm6ZYYAM173PZhVHzfVvW0GR1vUznERgAT3zUt/E=;
 b=kOf3C0ZzU6FSmU3nst7Fw4CE24XdGSEMz6u6EqvQAOzSF8GHfVN/iOXB7N7+myG3E5
 BsyF1VukodVDfwazG5j94YGuEvy1EAaPJfLdOs5HH2crP3GQ7ch/r9tXcUf+xXxsHp9c
 coGXbjgYkk3O2dF4x0BG70OYTnQ3GCMODQxSdM0LpXmdLDgG7APUvybu0nzQXml05cQw
 K2eTYyNgV6pYXcmRLthV1sY3d/Zu3PdAH8/spT6EzOlLqKrlxVJYwbTgv/JhsZWmfZf5
 y57gEyIupFSsok+7zFvNM2ObLaqQgGAQpB8u3jsv1qVVw/tUpHcgzjlG4w8X+be2sCKU
 xZpQ==
X-Gm-Message-State: AOJu0YyjjaDWYDjEy+M8gRQT4XSVKKEKhpzuWB53ydn1B+BBfzuLn/BB
 72dTArtPoZiRyEgXzMfMmeYzJERNrgSTDfbQaSFXaXwsNtgg7+aU1wrJoUBYUKCBwfQVpHneDBI
 =
X-Gm-Gg: ASbGncs5xauhtPsXtQNwWAvsRsHdhilBR52ZYeK3TyWKFWEe7GxvyO1GbPRMrPhDpjH
 3YQjcZihWf2MIpUIvW8/c0UHYG6Dwq1ltAC/ZpAWt8JXcvNmvd12/JyQu0ZHpY8K7k2Abqzl1di
 Vhw2XxJYLX0aTu8LTyBxoVQ2SbWvXqcc1Y1ngmPUD8sX6t0vw2lYqo2JgoIW1lqb/lhHJ9tVIMP
 8RNa/Lv8Rh6bYslfDpLMFTv9bxtaSiRMBPDDgey2o5AqNmaY26cFEEq1IUXhmRe/r1EuJDo6wyf
 HMWLhLGvXFGZC9vAvBLv2Mm48IkCOYrgC1uUqdj2au38Mz6btsxx6bPa/2UFPgpz8w==
X-Google-Smtp-Source: AGHT+IG/JwNleK0h8dsRTB7G2aD97imIdN0cHtnBAwchg/NjpNUs/SNCBWk3HTE2jqL9io2HsNeLpQ==
X-Received: by 2002:a05:620a:454b:b0:7c0:808b:1c78 with SMTP id
 af79cd13be357-7c39c66c29dmr1709727785a.36.1740892567870; 
 Sat, 01 Mar 2025 21:16:07 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c395c5376bsm405813085a.37.2025.03.01.21.16.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:16:06 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 4/6] commands/ls: Output path for single file arguments
 given with path
Date: Sat,  1 Mar 2025 23:15:35 -0600
Message-Id: <fd4378a9302a558da4dfb18ca0f85361a7b834c7.1740892196.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740892196.git.development@efficientek.com>
References: <cover.1740892196.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9scy5jCmluZGV4IDFiNDQ3YWNmN2MzNC4uODg2NDQxNTc1Y2FjIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvbHMuYwpAQCAtMTA4LDYgKzEwOCw4IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVu
YW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAKICAgaWYgKCEgY3R4
LT5sb25nbGlzdCkKICAgICB7CisgICAgICBpZiAoY3R4LT5maWxlbmFtZSAhPSBOVUxMKQorCWdy
dWJfeHB1dHMgKGN0eC0+ZGlybmFtZSk7CiAgICAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKICAgICAgIHJldHVybiAwOwogICAgIH0KLS0g
CjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
