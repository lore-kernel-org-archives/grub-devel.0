Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 453E6CCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 09:09:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Jyj-0004Bo-IE; Thu, 16 Oct 2025 05:08:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jyf-0004BQ-6r
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:08:53 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9JyZ-000776-9B
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:08:52 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3ecdf2b1751so275445f8f.0
 for <grub-devel@gnu.org>; Thu, 16 Oct 2025 02:08:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760605724; x=1761210524; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wyfizNPgNzGbaGDn0xLMbnprndf/XOJBv9KWBq8N3Vc=;
 b=b4jmwzydjf5x32/j1sDdPyLFJBupyAlUrciNtA+Wl1vm/uE7okTqa6SDEiMqThi+hE
 zCB1z7MpHn7ucW+JaGQQOlpX3ri0dSi48JX2BTkDd9IorWMYIf8CNG0oruPurP0iptW/
 ZB4v1vSKvCdwWodjJ3jMXRo9RHOKHId9oXK/yiZt5wJNXqMDLcRUrG4GGGAyjqBAnbXv
 ix2dMvb4JybWiYLvi7CCttC4iN5cZCLn/4/p44VXW4hQULiidSOEEE4xLVEiqjojDSra
 2sE9FeVBJGsyZk1mG94hQOMPf1+rtRHx0BctygYDcZYyO4n59A6Ikzpa/kdkybBHewRJ
 kEcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760605724; x=1761210524;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wyfizNPgNzGbaGDn0xLMbnprndf/XOJBv9KWBq8N3Vc=;
 b=aQQIfRRC6zusrVdHoK3QTxlz/HidjT3SgzLrt5wf5qc0Z3IWHqGjKqW3LXonHhhW7E
 eQBJ7Ky5CHzIQ/RUx0Ei7+pQ+ARy1GJGdBAsSuwg4rF36cv/Sj+W2yV5W+k7Qya/VObL
 I1omo2kfvxfteCXw+egrZMfewAKLxfP2vGDMYI4qu1QVxNl1Msz9gXa3zfGUMUmeFUoK
 UNnBrIt61wZ7T9dGk7qj9tUz31AaHZn8tu0jLtG4BmL3ircCgcxYQbutnKE/joUNl8jU
 83eVDyvQourf7d9qBdb3L0rF/7UlwniGc94nsoXJGuIDcX1ZnCPYWTCyBrxM9upYl9aY
 JaVw==
X-Gm-Message-State: AOJu0YyIpytpEejFlVz81LS1blAnwAW+RNSEhIah1wfjjW65cM7IkJzv
 M4TJaOaktruoUEaW4Sj6CdM0XZR4NCTOfKrkQPURduj8QsrTAfJdaot9mrMr3e8Mj6ycr0uSrjl
 7211f
X-Gm-Gg: ASbGnctO/SnFKcA2vV/JWiQYojYePsX6Q2C4hI6vlmo4XHi5BYrVLxVOhUofOoJ9Ons
 cN2wVeQneRpKLdaLBMkDB0t8HVHjiSE4NdkDLWJ1xACkTwU47OtGIaDy/Dp46Rbt5VSHeP/0NpI
 KKpCIrSIfoN1svXFMYJLNAjpsip85BmkpBkUz3Iye7IYtQIdbjC59P+7pn2t7idFgpW2nIfZekh
 GgTkN6XXo7rkrVjUPm84djfsk/jesA48QL6iRBDcjxNobzVj7gNn46aDzfVK0qUZPPdZHruFFG9
 8l38srONOhM+6450edbQITk9qSDsZ4w9mQM3XuU6uZM53t5gtHNJVYPEVyCoxr9phEpa8zwaz2z
 K0EzAu+eAx6oysNN2/ywVUC7kO/nnmUEd0Gn3v1ee7ZI63VHIitzmN+QiaH06R7G+3oGC5hG5Xe
 r+Av7pbQYuv66HA/CkbaxT6SzZF5vJEZuBbiqk+g1U
X-Google-Smtp-Source: AGHT+IG+6yBMLDmaZUQ1A2U5b6SfSfDVg7v5Iou7Ji8nxGnup/b7X91HUTBAmNb0g86d2FWQffUhlw==
X-Received: by 2002:a05:6000:26c9:b0:425:7679:ea72 with SMTP id
 ffacd0b85a97d-4266e8e0959mr21431168f8f.47.1760605724154; 
 Thu, 16 Oct 2025 02:08:44 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-33bb6632c2asm1100218a91.16.2025.10.16.02.08.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Oct 2025 02:08:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 05/10] libgcrypt: Copy sha512 x86_64 assembly files
Date: Thu, 16 Oct 2025 17:08:21 +0800
Message-ID: <20251016090826.14983-6-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016090826.14983-1-glin@suse.com>
References: <20251016090826.14983-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
cmUKYWNjZWxlcmF0aW9uIGZvciBzaGE1MTIuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogYXV0b2dlbi5zaCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNo
CmluZGV4IDBlM2MyM2Y2NS4uN2ZmOTBjYjkzIDEwMDc1NQotLS0gYS9hdXRvZ2VuLnNoCisrKyBi
L2F1dG9nZW4uc2gKQEAgLTUyLDcgKzUyLDcgQEAgZm9yIHggaW4gbXBpLWFzbS1kZWZzLmggbXBp
aC1hZGQxLmMgbXBpaC1zdWIxLmMgbXBpaC1tdWwxLmMgbXBpaC1tdWwyLmMgbXBpaC1tdWwKICAg
ICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21waS9nZW5lcmljLyIkeCIgZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvIiR4IgogZG9uZQogCi1mb3IgeCBpbiBzaGEyNTYt
c3NzZTMtYW1kNjQuUyBzaGEyNTYtYXZ4LWFtZDY0LlMgc2hhMjU2LWF2eDItYm1pMi1hbWQ2NC5T
IHNoYTI1Ni1pbnRlbC1zaGFleHQuYzsgZG8KK2ZvciB4IGluIHNoYTI1Ni1zc3NlMy1hbWQ2NC5T
IHNoYTI1Ni1hdngtYW1kNjQuUyBzaGEyNTYtYXZ4Mi1ibWkyLWFtZDY0LlMgc2hhMjU2LWludGVs
LXNoYWV4dC5jIHNoYTUxMi1zc3NlMy1hbWQ2NC5TIHNoYTUxMi1hdngtYW1kNjQuUyBzaGE1MTIt
YXZ4Mi1ibWkyLWFtZDY0LlMgc2hhNTEyLWF2eDUxMi1hbWQ2NC5TOyBkbwogICAgIGlmIFsgLWgg
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvIiR4IiBdIHx8IFsgLWYgZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvIiR4IiBdOyB0aGVuCiAJcm0gZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvIiR4IgogICAgIGZpCi0tIAoyLjUxLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
