Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7468EC83F07
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:23:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYnfL-0007a6-BD; Mon, 07 Jul 2025 11:21:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnDn-0006VU-2e
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:53:31 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnDk-0007Ac-Ae
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:53:30 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4538bc52a8dso25401105e9.2
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:53:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900005; x=1752504805; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=YnyknPHodTmaGzqQAfSWkEfi9PuzZOie3pOk825KyEI=;
 b=Yke/0pOoNNOu1r5ySBwjahgv21m2AN0c07yRi9DzblRdxBwapSuxCA6ain+UUGwflc
 tzO8bnL/6tXSYS0Lxrg1KS9o0h8YnyBwvVynJQlGmlDnddo/+BTpMHNryJ7Ob3lMsIeR
 u9U1GKUkv84rcotQIbrWe+RRVDl5GmKg70e3nyCHT+DPNV4YtMiPrwwa+LBFanRMkiDl
 3HNzfUIXOkSZwJfmw7533IzySRSlHGJq7ykf6yvV5wHJ67UufPoTFr1nFXetXj8Zh5q2
 pfIfo1stsQDVLLrogOtldodxNjvGX814mRuoWBoid/xTU/duyz6ulY2MdJRJ23MY4///
 Iw7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900005; x=1752504805;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=YnyknPHodTmaGzqQAfSWkEfi9PuzZOie3pOk825KyEI=;
 b=kwvNwWcf3hi2jxijn3NMoHU9DjMDv8Dp12TINlQcyLrT6nMsWEDJWiZ+fY3ylhgOUT
 ZspqrBPsvbCbVZkdXQLSoywzap0Sqr2NcVq/0WRZoCTm6SQnds2RI01JX94QlTv+d6SH
 Frq+pubelmH8D7vYhdrukn2MXW8eaz/qcJ1mOZtFWh/2ULmDXYjVaS2fR1+h4CvxquFs
 AypF2ci5m7biNmOxyEraBt66stVUQWkeQ0lFdh3c9VoslemPEd/nlT3vEVfHyoi3CWz3
 +aEx9iYIdsfV/2O+3y1BTGXvLNdTX5TvmuXY/EDJ7wfXCs7ZSDBoOkDWXe/pZRS9jQLl
 5uEA==
X-Gm-Message-State: AOJu0YzfN95Tt82qj+4dxHOix2dtw+ExE7FCKFKp061BsExM5eq6NcDC
 DMRKA0Z2xpqEdZc7+5qHEPW94caMC6/xNtJbMgrXSFn/8EwDq2ij51qqR7lV/dEn
X-Gm-Gg: ASbGncvxWgq7cwsYZOnjc/jWhQUErstDWKUSlgs9JTE6T4ixGuqJsJ0jvlTuqCKunks
 Yku59iUzPwYEIhc1zAgrPIAiOuz/u/zdKWsfbyIxOchmdaplLRrWA/Q51pTAM98EVovmhqNSAYU
 Ndrm6EsdJrbHhwOHJVC+kmMzkwYbTeRNt/Y0y3FBYq3LNjUzxZ8HTkg/ibX1TzPDWa8Hor05L4o
 cl65euLn60Y1l+8DE9vqtKFOXEVkgPzrSwGQjuRslLxeBI2p1a0pL3lC/dmR1F1w7SqCL3EnLTv
 g4cIRXgfXh/+W26WxfkdWeDPBzP0/cwbBOAmtyoM2VFO/ErPzhTshlonZ9nMR9gI7r3PqRQGuEL
 Y3DAvyEoiE2MIOivCKoC9BpwFYw==
X-Google-Smtp-Source: AGHT+IGBtgdn2SDPZeVspmOv8mjVWoGakePoFlHY3NRUcR/maSuySL98exylkYFuOdznsfL//C+JRw==
X-Received: by 2002:a05:600c:3b1a:b0:43c:fffc:7886 with SMTP id
 5b1f17b1804b1-454bf4092c3mr61840275e9.8.1751900004997; 
 Mon, 07 Jul 2025 07:53:24 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454a1705ed5sm93516065e9.2.2025.07.07.07.53.23
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:53:24 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v14 00/15] Import libgcrypt 1.11
Date: Mon,  7 Jul 2025 14:52:06 +0000
Message-ID: <20250707145318.97596-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x333.google.com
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

Q2hhbmdlcyBmcm9tIHByZXZpb3VzIHZlcnNpb246CjEpIEZpeGVkIGNvdmVyaXR5IHNjYW4KMikg
QWRkZWQgZG9jdW1lbnRhdGlvbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
