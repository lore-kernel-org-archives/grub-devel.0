Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4DB4BCA1007
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 01:48:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utG7e-0003cU-LT; Mon, 01 Sep 2025 21:47:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7c-0003bq-Ij
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:44 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7a-0007ef-TI
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:44 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-45b82a21eeeso29899715e9.2
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 18:47:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756777661; x=1757382461; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Nl1XSnRyKRiRj2QgRRhgG38t64n69MHbY832Au5HSiI=;
 b=D7J9aSa3oBoacxLBa4cY1zEK9HjjwTBHcEzJfm55E4LzlKHta0cdxsBuhTxqSB3RZx
 G7RVvuMWo4KBxmFEYhCKrP5le5sPONtDkSBjjjJ3NS6+9a35s2u1q0mlKkd/lLgIi67n
 fr1EKB+1DJ015bjAY7muA7FO+jvOCvUYhj9roag69xR8eJQpp91FRTMw6KRuhdPsmLVt
 CnGgSphjlUZv66hSMKwnBbFW8v3WQzNO82vaoJ8Uuun4Yei/GKJbGCAXTXSUcWCtJS8Y
 udWctudHsstYqDT40OKgk2VMyJMWYxGY7TWp/VhUJTJLtk7ISlADHwAI4TT+tweaiQj5
 gtSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756777661; x=1757382461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Nl1XSnRyKRiRj2QgRRhgG38t64n69MHbY832Au5HSiI=;
 b=HB7IDK+LW7iptogVwAV4pTjHOFMTsWI9Lg+fHmUDzJZZxmUd0g2Cm0BFaYTSOBDyUy
 +M8dxRjSM5MuzN7nyhAGhhCJch3Pv0NsHzODpCf/MTLfwIEQok/bpfVEM7KSjzceGr4A
 VC3AHZQiwxlBCms/O5g5HdH9m0K9OglbVxGStSeqSac/nQO3sfvL0TDhhB4+Py3Slf8N
 ZxaEqzvmsWDyOKutDhB7uNeRyyJmUEyaUwIVyKa55Dt0CtuVDHPHdCATMt2q5Z7/07pn
 tVrMFysGVyCR6lmltFrqWNiTXhnSGdowb1uvT3Bn95bjTzMpvtAO3XLaLIl1mf3LKT4W
 3Qww==
X-Gm-Message-State: AOJu0YxU5pwVaz/1kaZxuC3IPe8O+jqAojW9vR2A/jEyFf7N6Iy24TwJ
 aCrO4Kt7aLRBO0nxgmzkZm4jkymwNR1m6K+7mEdhrrBsZgNGuk7WKGCLIurjKPl1dTiNDJL8h+J
 BlE2Z
X-Gm-Gg: ASbGncvHNBYXF7xrT5DR+5uc8aTeX1Tgunwp6/Drl0TWuoo2wkdsPf40bjdL+Bzn8ZE
 Tp/QMBI+A+e34bDiCquRzR7I53Y/mGByJN6MWRTmZUdNVbHtndwZkAC/4Ju0IeXDcmicEttbsQ9
 om1XukulSB1Bcw+E27rh0ATnZ6BrHSv9ZVHTWvQygEZKsZhjvNDKHrS0G+jMY6GGzvMm4qVjByX
 XdGuXAvjlM4XiX7fGcPH0Q5p0ZBAcqnJ18z90ehXlassODz/GeYq2ljDb5n0O+cIsEZ2Z5YB9FR
 aw4w6I4Uw/d7aW4a/NElLRiCuaomjpEy3FGavZTfKz4wk5OVUd4ILIbPPcqt4MA5pz3d6I0FOmL
 dDYIIpT8rGTsbi0/C9W6Jwfwr2VHIHmY+lu21ZyvoGxxzJm6Fqoef
X-Google-Smtp-Source: AGHT+IFhkEPo4nDQB1GnoOIXxz1ZKovGmiDN8Q/lgz7yr/D00sRFKWa1m3R+jYPOY95+6hBPyc0D5g==
X-Received: by 2002:a05:6000:268a:b0:3d4:2f8c:1d37 with SMTP id
 ffacd0b85a97d-3d42f8c2014mr6819241f8f.26.1756777661065; 
 Mon, 01 Sep 2025 18:47:41 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24b160a3ec6sm2472225ad.27.2025.09.01.18.47.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 18:47:40 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 5/7] tss2: Implement grub_tcg2_cap_pcr() for EMU
Date: Tue,  2 Sep 2025 09:47:20 +0800
Message-ID: <20250902014722.27665-6-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902014722.27665-1-glin@suse.com>
References: <20250902014722.27665-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=glin@suse.com; helo=mail-wm1-x330.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2luY2UgdGhlcmUgaXMgbm8gc3lzdGVtIGZpcm13YXJlIGZvciBncnViLWVtdSwgdGhlIFRQTTJf
UENSX0V2ZW50CmNvbW1hbmQgYmVjb21lcyB0aGUgb25seSBjaG9pY2UgdG8gaW1wbGVtZW50IGdy
dWJfdGNnMl9jYXBfcGNyKCkuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2
aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KLS0t
CiBncnViLWNvcmUvbGliL3RzczIvdGNnMl9lbXUuYyB8IDIwICsrKysrKysrKysrKysrKysrKysr
CiAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvdHNzMi90Y2cyX2VtdS5jIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMKaW5k
ZXggY2FiOTMwZDJiLi4zNzEzMTkwYWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvdHNzMi90
Y2cyX2VtdS5jCisrKyBiL2dydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jCkBAIC0yMiw2ICsy
Miw3IEBACiAKICNpbmNsdWRlIDx0c3MyX2J1ZmZlci5oPgogI2luY2x1ZGUgPHRzczJfc3RydWN0
cy5oPgorI2luY2x1ZGUgPHRwbTJfY21kLmg+CiAjaW5jbHVkZSA8dGNnMi5oPgogCiBncnViX2Vy
cl90CkBAIC00NywzICs0OCwyMiBAQCBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQgKGdydWJfc2l6
ZV90IGlucHV0X3NpemUsIGdydWJfdWludDhfdCAqaW5wdXQsCiAKICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7CiB9CisKK2dydWJfZXJyX3QKK2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3Qg
cGNyKQoreworICBUUE1TX0FVVEhfQ09NTUFORF90IGF1dGhDbWQgPSB7CisgICAgLnNlc3Npb25I
YW5kbGUgPSBUUE1fUlNfUFcsCisgIH07CisgIFRQTTJCX0VWRU5UX3QgZGF0YSA9IHsKKyAgICAu
c2l6ZSA9IDQsCisgIH07CisgIFRQTV9SQ190IHJjOworCisgIC8qIFN1Ym1pdCBhbiBFVl9TRVBB
UkFUT1IgZXZlbnQsIGkuZS4gYW4gZXZlbnQgd2l0aCA0IHplcm8tYnl0ZXMgKi8KKyAgcmMgPSBn
cnViX3RwbTJfcGNyX2V2ZW50IChwY3IsICZhdXRoQ21kLCAmZGF0YSwgTlVMTCwgTlVMTCk7Cisg
IGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0RFVklDRSwgTl8oImNhbm5vdCBjYXAgUENSICV1IiksIHBjcik7CisKKyAgcmV0dXJu
IEdSVUJfRVJSX05PTkU7Cit9Ci0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
