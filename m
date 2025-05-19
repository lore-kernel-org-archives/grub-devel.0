Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28F0EC2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 18:29:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH5Ef-0002Ie-Gs; Mon, 19 May 2025 14:29:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH5Ee-0002I6-0l
 for grub-devel@gnu.org; Mon, 19 May 2025 14:29:12 -0400
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH5Eb-0001Vw-KL
 for grub-devel@gnu.org; Mon, 19 May 2025 14:29:11 -0400
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-30e93977f7cso3106330a91.3
 for <grub-devel@gnu.org>; Mon, 19 May 2025 11:29:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747679346; x=1748284146; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eoFYQafqE6R0p0CgmgLVB0r/eaXKF2afb2Xwki5csd4=;
 b=dxEFc4ASyGANqzImo0nfMFAZehedn6j9o47DTTBuVmJzKP6EQN++KsjKhKb6dUYQuA
 g2DOIFTb+pB5uZOJhUOQNw9lx6gRYN2yOhS4ZqQCDeXYWW4NuAMx7Ed56jHzyNPFuhmW
 V7JDF37gAHP2hP1I9k4G8YyK3MhjLc2xyJr7zElfdebnkZpWidvrkdHekbaUv/jTUHRE
 ABZ/jg9O3VwTvqsXT2CtEYGol0g3xRV+diNMo1lJ2PngnQPe5WfNPEhAjAg5pfhpK8fV
 vpIKjKe225Sb1GA1AieEMVBTHOQznuCnbE4HJWgkZu8IyZxnQx/l4nBTfJfEn3RyFY3D
 8F1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747679346; x=1748284146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=eoFYQafqE6R0p0CgmgLVB0r/eaXKF2afb2Xwki5csd4=;
 b=iOoYNx2FfgC/A1Ar8ubYX+k5XwQFJ0rYa/5PENF5tNh/OxpiF5D3cr7mp8IFVGtMtZ
 eAz3T8SUM0igSw0nI/d6j6LgfKopaFk46c+q5nB46F5Shcc0fmip0U4rV20nBYU2c9oc
 Rf9j0DvChHTPKmxdb8hordt5bem2loCFp0QFqM3b7bo2I37gTHdLuEHoJfSw9K2Y5tfB
 IzVHs6OBE9zMD5dvwIHeRUhifJ5EtGSQZ1AUoZFYJ8LfenDhvY7G2bPkU3FVnHugyAmu
 hPjFjk1YJ6XPaDECMnRUghWCvDcWy/98ETTAyWarNRqrC8D2D/ArhKh+5arvZv7J+0ov
 kfJQ==
X-Gm-Message-State: AOJu0YwaQ5oHSO4St2tRBLKPFngEPpup+QQD0zNjtaDNmyaZl1no0PWq
 4P7izt5bTE+1jBwEuyPvCEfR5ObPcvRkFzkRlW2rg1ZymViVL5fK90PUF4rqTu3l
X-Gm-Gg: ASbGncteiu1Bcrd+CnXu9nIWUufC1mMIoGU2v7RRFmWrmPRKtYQ0eYYXM1i1Y1wjnZG
 HwHl9yNSbbOZKtWm/DBmxRgdW+L23OTmkr0tgymIxxpC2WNvHKH61eGoVN0A4wdK18z1YGZN/2D
 I7jJc5CAlJtaomw5BSIr5xEdaMkTCHCOVsn6WjH0ydqO0u3tplJhKqGnUw49sFrSECBkIrhylsY
 Y+xzUxjFHQWl/lAfbkrMj7QUC8aRMtDBDxLLk6jW3aYddrcYZc9Ecc1RafjI3uYvDACwVR0hAVR
 QAdjLq2aQCvbCu1HKgWOOY63aMT6KSQKOxhkuivI2b2/BJh5rw1eEF8vsnL7+ZOi92QAq+YJ2hq
 BEGnm8RRnQJfQ5OzVf70=
X-Google-Smtp-Source: AGHT+IEkIbp7K22Y+I7qPCpR3yQ6QUQ3Ul4z4xgMJyj9VTRkYqkOWHBgyEAn52B3RKuV7O5m3VhmNw==
X-Received: by 2002:a17:90b:4f4c:b0:2fa:137f:5c61 with SMTP id
 98e67ed59e1d1-30e7d51faa1mr24546969a91.12.1747679346189; 
 Mon, 19 May 2025 11:29:06 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-30e7d46f494sm7018656a91.9.2025.05.19.11.29.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 May 2025 11:29:05 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Subject: [PATCH v2 1/2] envblk: ignore empty new lines while parsing env files
Date: Mon, 19 May 2025 23:49:54 +0530
Message-ID: <20250519181955.94588-2-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250519181955.94588-1-yesshedi@gmail.com>
References: <20250519181955.94588-1-yesshedi@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=yesshedi@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogU2hyZWVuaWRoaSBTaGVkaSA8c2hyZWVuaWRoaS5zaGVkaUBicm9hZGNvbS5jb20+CgpF
bnZpcm9ubWVudCBmaWxlcyBtYXkgY29udGFpbiBlbXB0eSBsaW5lcywgd2hpY2ggc2hvdWxkIGJl
Cmlnbm9yZWQgZHVyaW5nIHBhcnNpbmcuIEN1cnJlbnRseSwgdGhlc2UgbGluZXMgYXJlIG5vdCBz
a2lwcGVkIGFuZApyZXN1bHRpbmcgaW4gaW5jb3JyZWN0IGJlaGF2aW9yLiBUaGlzIHBhdGNoIGFk
ZHMgYSBjaGVjayB0byBza2lwIGVtcHR5CmxpbmVzIGFsb25nIHdpdGggdGhvc2Ugc3RhcnRpbmcg
d2l0aCBgIycuCgpTaWduZWQtb2ZmLWJ5OiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNo
ZWRpQGJyb2FkY29tLmNvbT4KUmV2aWV3ZWQtYnk6IEFsZXhleSBNYWtoYWxvdiAgPGFsZXhleS5t
YWtoYWxvdkBicm9hZGNvbS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi9lbnZibGsuYyB8IDIgKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvZW52YmxrLmMgYi9ncnViLWNvcmUvbGliL2VudmJsay5jCmluZGV4
IDJlNGU3OGIxMy4uNDg2MmRlNTBkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2VudmJsay5j
CisrKyBiL2dydWItY29yZS9saWIvZW52YmxrLmMKQEAgLTIzNSw3ICsyMzUsNyBAQCBncnViX2Vu
dmJsa19pdGVyYXRlIChncnViX2VudmJsa190IGVudmJsaywKIAogICB3aGlsZSAocCA8IHBlbmQp
CiAgICAgewotICAgICAgaWYgKCpwICE9ICcjJykKKyAgICAgIGlmICgqcCAhPSAnIycgJiYgKnAg
IT0gJ1xuJyAmJiAqcCAhPSAnXHInKQogICAgICAgICB7CiAgICAgICAgICAgY2hhciAqbmFtZTsK
ICAgICAgICAgICBjaGFyICp2YWx1ZTsKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
