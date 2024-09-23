Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DD3CCF9C5B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 06:06:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sscCU-00083s-AY; Mon, 23 Sep 2024 02:05:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sscCP-00083L-Vd
 for grub-devel@gnu.org; Mon, 23 Sep 2024 02:05:30 -0400
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sscCO-0004N1-6A
 for grub-devel@gnu.org; Mon, 23 Sep 2024 02:05:29 -0400
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-6c351809a80so29717326d6.1
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 23:05:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727071526;
 x=1727676326; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LzYYQatPQxbrIbb69iiGU6izyeX1ECKLBhMj5gQVmqc=;
 b=ee7fhtVRCb4WTxdHkrnZT3IwGNd/pTIgBnJuk2dGa5wdy6t5goFE4c33l1FjGpcg94
 kaK3GtAQ9QS/pCgwFvWlWxnZhISj+sxIMS0W7WDcxPt/61biBB4g/Ic1FTloWPq11jGt
 rELyTwU4mGZVsqe/bIw0PV1RHX0ZYSjtQ+w1P6BAMmFCLrftP7sPwmRAN4QLq6vZJhaf
 KF+bfZvXff9QUUfmUFRi3OhnQffYyIqC5g9h/WaN7bvMonWfq9SaPmpiFVXCoiUzmPTf
 ZrYoQMCsVD1NbqHBd7GSBfrh+WoH84MAEEnGCEAk2lwVMoumUDGEhna6bmOeyjXFgJ1t
 eCfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727071526; x=1727676326;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=LzYYQatPQxbrIbb69iiGU6izyeX1ECKLBhMj5gQVmqc=;
 b=AnNefzfR+FhDWaUm1VGhg0C6+CvY2PKPzyFtdpCcYqBoWJq/cJXyWOK+1wBWiZHryh
 3EOJwsaGw+8yXq2lnlm/MqgWQz8jhd9VIQwqIcKeDVP65/3R6C0pOnQi/DKKvx42LJXi
 N8r6EaMXc0yzy4YTQVNuYi1/pMnX7eryYQBtS3ceO1u7zTiP1MiGyB/o+/OOdjalvFg1
 qp0Fazjo11EFjHpeNsyUn92akCedaobrulchtPcydM5qfqyJY8vw9G3uw3F1BiQmA/JM
 Y3ydjRUXMxoIFmbFUb9IHPZVzsnJpl0xP/EUL7q4G7rYkOyuJfYIZH5geP/O9kiarg1H
 8BIA==
X-Gm-Message-State: AOJu0YyHqlOx/2ob2GbKE23qSKGczRFtvEcI5usHxFQccN80hEkvx90s
 GMATKQkH9BoNcG4JqSmce6/Nj9/EJzLiZ1a/Gb7pT3n4TWu3ILHUVHyLYwaDj2+RHtUQaJ9sfjo
 =
X-Google-Smtp-Source: AGHT+IFl9JlnaXgp/cXMXklapxtcb4v9fzCRzRt0Kbv1fhUNYf6m7BrJTgRa9dKnB7HpGVjaItN/PQ==
X-Received: by 2002:a0c:f412:0:b0:6c3:e231:960e with SMTP id
 6a1803df08f44-6c7bd5251e6mr171311746d6.17.1727071526018; 
 Sun, 22 Sep 2024 23:05:26 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e494a28sm43812706d6.68.2024.09.22.23.05.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 23:05:24 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 3/4] tests: Add efienv_test for testing efi-export-env and
 efi-load-env
Date: Mon, 23 Sep 2024 01:04:57 -0500
Message-Id: <04072bccc2c7a95b761d731eda4edb85dbfd4a4b.1727071157.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727071157.git.development@efficientek.com>
References: <cover.1727071157.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf29.google.com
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
bT4KLS0tCiBNYWtlZmlsZS51dGlsLmRlZiAgICB8ICA2ICsrKysrCiB0ZXN0cy9lZmllbnZfdGVz
dC5pbiB8IDU3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAy
IGZpbGVzIGNoYW5nZWQsIDYzIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0
cy9lZmllbnZfdGVzdC5pbgoKZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZp
bGUudXRpbC5kZWYKaW5kZXggMGY3NGExNjgwZjEzLi41MzlmOGM0ZWRkOWEgMTAwNjQ0Ci0tLSBh
L01ha2VmaWxlLnV0aWwuZGVmCisrKyBiL01ha2VmaWxlLnV0aWwuZGVmCkBAIC0xMTg1LDYgKzEx
ODUsMTIgQEAgc2NyaXB0ID0gewogICBjb21tb24gPSB0ZXN0cy9oZWxwX3Rlc3QuaW47CiB9Owog
CitzY3JpcHQgPSB7CisgIHRlc3RjYXNlID0gbm9ubmF0aXZlOworICBuYW1lID0gZWZpZW52X3Rl
c3Q7CisgIGNvbW1vbiA9IHRlc3RzL2VmaWVudl90ZXN0LmluOworfTsKKwogc2NyaXB0ID0gewog
ICB0ZXN0Y2FzZSA9IG5vbm5hdGl2ZTsKICAgbmFtZSA9IGdydWJfc2NyaXB0X2dldHRleHQ7CmRp
ZmYgLS1naXQgYS90ZXN0cy9lZmllbnZfdGVzdC5pbiBiL3Rlc3RzL2VmaWVudl90ZXN0LmluCm5l
dyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAwMC4uOGFlOGMyODkzZDUzCi0tLSAv
ZGV2L251bGwKKysrIGIvdGVzdHMvZWZpZW52X3Rlc3QuaW4KQEAgLTAsMCArMSw1NyBAQAorIyEg
QEJVSUxEX1NIRUJBTkdACisjIENvcHlyaWdodCAoQykgMjAyMyAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisjCisjIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorIyBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorIyB0aGUgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorIyAoYXQg
eW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorIworIyBHUlVCIGlzIGRpc3RyaWJ1dGVk
IGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisjIGJ1dCBXSVRIT1VUIEFOWSBX
QVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisjIE1FUkNIQU5U
QUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyMg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyMKKyMgWW91IHNo
b3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UKKyMgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9s
aWNlbnNlcy8+LgorCitzZXQgLWUKK2dydWJzaGVsbD1AYnVpbGRkaXJAL2dydWItc2hlbGwKKwor
LiAiQGJ1aWxkZGlyQC9ncnViLWNvcmUvbW9kaW5mby5zaCIKKworY2FzZSAiJHtncnViX21vZGlu
Zm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiBpbgorICAgICotZWZpKQor
CTs7CisgICAgIyBTa2lwIE5vbi1FRkkgcGxhdGZvcm1zLCBhcyB0aGlzIHRlc3QgZG9lcyBub3Qg
YXBwbHkKKyAgICAqKQorCWV4aXQgNzc7OworZXNhYworCit0ZXN0X3NjcmlwdCgpIHsKKyAgY2F0
IDw8J0VPRicKKyAgZWZpZW52X3Rlc3RfdmFyX3ZhbD0iIzEgc29tZSBcXCR0ZXN0IHZhbHVlLiIK
KworICBpZiBbICIkZWZpZW52X3Rlc3RfdmFyIiA9PSAiJGVmaWVudl90ZXN0X3Zhcl92YWwiIF07
IHRoZW4KKyAgICBlY2hvIFRFU1QgUEFTU0VECisgIGVsc2UKKyAgICBlZmllbnZfdGVzdF92YXI9
IlhYWCR7ZWZpZW52X3Rlc3RfdmFyX3ZhbH0iCisgICAgZWZpLWV4cG9ydC1lbnYgZWZpZW52X3Rl
c3RfdmFyCisgICAgZWZpZW52X3Rlc3RfdmFyPWVyYXNlZAorICAgIGVmaS1sb2FkLWVudgorCisg
ICAgaWYgWyAiJGVmaWVudl90ZXN0X3ZhciIgIT0gIlhYWCR7ZWZpZW52X3Rlc3RfdmFyX3ZhbH0i
IF07IHRoZW4KKyAgICAgIGVjaG8gVEVTVCBGQUlMRUQKKyAgICAgIGhhbHQKKyAgICBmaQorCisg
ICAgZWZpZW52X3Rlc3RfdmFyPSIke2VmaWVudl90ZXN0X3Zhcl92YWx9IgorICAgIGVmaS1leHBv
cnQtZW52IGVmaWVudl90ZXN0X3ZhcgorICAgIHJlYm9vdAorICBmaQorRU9GCit9CisKK291dHB1
dD0kKHRlc3Rfc2NyaXB0IHwgIiR7Z3J1YnNoZWxsfSIgLS1tb2R1bGVzPSJlZmllbnYsaGFsdCIg
fCB0YWlsIC1uMSkKK2lmIFsgIiRvdXRwdXQiICE9ICJURVNUIFBBU1NFRCIgXTsgdGhlbgorICAg
ZXhpdCAxCitmaQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
