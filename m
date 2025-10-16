Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4C9ECCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 09:10:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Jyd-0004BA-1K; Thu, 16 Oct 2025 05:08:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jyb-0004Ap-T1
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:08:50 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9JyV-00076m-9i
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:08:49 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-427015003eeso206503f8f.0
 for <grub-devel@gnu.org>; Thu, 16 Oct 2025 02:08:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760605721; x=1761210521; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IsHv0+bT2k0DPh+PryZPI8Vrnd2YxXyBDDUfPlD2U+g=;
 b=faXCKv+kRHBHdKjS2oAj7HRtcSJmPFRnhvLbCZTH4K/QxXI/t271VC/MAq1yOJjj8B
 iF8YOjqFoa5hMa8DsBGmACcHCJHjYONARc2PgOpVh9iAxO/vteL/1NpPztpd1muPXjec
 NQwPEh1E95I13zwmrI4mfWuAOmVmzrvuc86hfQyYrm9iYzgtv0/Q5EtPB4flLFO07gdI
 kYkConTGa4rErRYbVLrYR9KCD6OUDqsKdL03MicB9wPqHinggLqRyE5tEZAR9V2kSeO5
 exF/rB3ZmzqiF+CTIorJdWx7swfeSgIjFhvejDWSzbMKZTooRHa+7A0YsGaoqkffrB6i
 M/Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760605721; x=1761210521;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IsHv0+bT2k0DPh+PryZPI8Vrnd2YxXyBDDUfPlD2U+g=;
 b=QQ8P+XtNg7IFq+iAwPN7J6WQzMXVnDFPMlEoq2sOpTYX0YnIDEFwOmKDtJhewcKmab
 3mOAAbg/tLmICkCtiy0IKpAHd0zz7jJGtOQ30ZPREB6eRWapcDex8kwA8lZTEZhICXBU
 b+Vs3WpRg9/J987XLIUm1A7vIGyYsI9JRrhxQDtpFm+qaFxTevkuCQfONn9TbNxL/PYL
 5PXIiG9TXAubT2xo1JJg9tU3AHWd/RKG3vGmQipRWehhbPALA+A7fo+xZAjSOV9equtd
 9eHM+n51fynL8Ic627ewOKan7RMfRxuQr9vjuYsyqvKa+fK2HSnk3iOJSrDmI4qsErqm
 rgBw==
X-Gm-Message-State: AOJu0YypJRFu9ecVI4nQwvPTEYg5lv24EZYZztQG7pnPyWzEjbmW+kve
 btOkIDePHxEOdcVU5zer5bz/KcD4NdOAgtZYCNszT4lFXEg+q2S31LMdeQfYMXlggkx2sR9Lxkp
 eUa1s
X-Gm-Gg: ASbGncs0j9L+bVsIYDF3RhdLik/2kMbFPiT7HQ1qGhEyN3M0SRqbs0YrJf4bqs1JHT4
 sRhk/Fbi40OMIISxmDOm1VFuv5wQex3loDJCo83/0+01NA9+5OWligVKrPuOFNfiHBtbogjT+M9
 KFd2dCOUVMFYVQ4jqGRtrl1ymbv6Tmki0+tW74RnLMqAPZzgOcFVVZQpVx3ORzyYrJG7dYdf+U5
 3nMApHZoH7O2bVWDSrrvfp/UDjXNRgqy5bFG9s+K5aiYB1ZY6s5NNJPuouXwZuFa8dT6a5cOyDf
 oL2AHEVvobuhOsy0fwhPW+gEplmh6Mym0n809sGQIFrsNW/DuxxyVdZKv2AycF1y6xxVDEbmj9y
 CySO79qVQvBV+uSl+92sucjobpfcxFcSAfnqnZQUKp3h5VaRDDVWAC05aFHyja/4luQi0FXGYSp
 XIx0wmgqrfPB8WZYZHYxqPHBaCBNNgiQ==
X-Google-Smtp-Source: AGHT+IG0J8dKTy94gKICFX9mb7+jn1AsYPg8tWjYQVqMZDwmiRa1NV03gJqWGzSvits3RpujrzRoDg==
X-Received: by 2002:a05:6000:2910:b0:3d1:c2cf:da07 with SMTP id
 ffacd0b85a97d-42666ac48bamr19139210f8f.4.1760605720913; 
 Thu, 16 Oct 2025 02:08:40 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29099afda1dsm22608165ad.108.2025.10.16.02.08.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Oct 2025 02:08:40 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 04/10] libgcrypt: Copy sha256 x86_64 assembly files
Date: Thu, 16 Oct 2025 17:08:20 +0800
Message-ID: <20251016090826.14983-5-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016090826.14983-1-glin@suse.com>
References: <20251016090826.14983-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=glin@suse.com; helo=mail-wr1-x42f.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29weSB0aGUgc2VsZWN0ZWQgeDg2XzY0IGFzc2VtYmx5IGZpbGVzIHRvIHN1cHBvcnQgaGFyZHdh
cmUKYWNjZWxlcmF0aW9uIGZvciBzaGEyNTYuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogYXV0b2dlbi5zaCB8IDcgKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDcgaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNoCmluZGV4IGZi
ZGIzMzg3OS4uMGUzYzIzZjY1IDEwMDc1NQotLS0gYS9hdXRvZ2VuLnNoCisrKyBiL2F1dG9nZW4u
c2gKQEAgLTUyLDYgKzUyLDEzIEBAIGZvciB4IGluIG1waS1hc20tZGVmcy5oIG1waWgtYWRkMS5j
IG1waWgtc3ViMS5jIG1waWgtbXVsMS5jIG1waWgtbXVsMi5jIG1waWgtbXVsCiAgICAgY3AgZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvZ2VuZXJpYy8iJHgiIGdydWItY29yZS9saWIv
bGliZ2NyeXB0LWdydWIvbXBpLyIkeCIKIGRvbmUKIAorZm9yIHggaW4gc2hhMjU2LXNzc2UzLWFt
ZDY0LlMgc2hhMjU2LWF2eC1hbWQ2NC5TIHNoYTI1Ni1hdngyLWJtaTItYW1kNjQuUyBzaGEyNTYt
aW50ZWwtc2hhZXh0LmM7IGRvCisgICAgaWYgWyAtaCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1n
cnViL2NpcGhlci8iJHgiIF0gfHwgWyAtZiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2Np
cGhlci8iJHgiIF07IHRoZW4KKwlybSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhl
ci8iJHgiCisgICAgZmkKKyAgICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIvIiR4
IiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8iJHgiCitkb25lCisKIGZvciB4
IGluIGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvKi5wYXRjaDsgZG8KICAgICBwYXRj
aCAtaSAkeCAtcDEKIGRvbmUKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
