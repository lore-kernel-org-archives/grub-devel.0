Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3A39CCD18D
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 12:56:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8eZc-00076F-Rs; Tue, 14 Oct 2025 08:56:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@gmail.com>)
 id 1v8asg-0007V8-1G
 for grub-devel@gnu.org; Tue, 14 Oct 2025 04:59:42 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <safinaskar@gmail.com>)
 id 1v8ase-00080u-5Q
 for grub-devel@gnu.org; Tue, 14 Oct 2025 04:59:41 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-46e34bd8eb2so51452155e9.3
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 01:59:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760432377; x=1761037177; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DqAdvP2npPxW2BZEqW30JqP4ocVSuw+2cS5CQQURW2s=;
 b=R6Y+vQ1H6XD5IwcptlvuP5rVe2bzswjemQhYNbAF0mxcyjrtdR5O0ts2ZMQrpZasLd
 A01GC0Bj+kpq/0B2D6tbXVf5Y5PPfTyBETWG4OnWdKmUBK3gLjB+/aO7+5y3es+mGtIY
 If2WVRXVdKLuzA6Or/hYtpzVBKvjGrP5+CMCKVAFZfvxbBvjwmE/p30lDPmw6TK97o4a
 46CvISfrtkpMDgpaMbIGXSEd2Y0HcK+Z0NyAhCkKTRe+1sKxGqyJMVmTn7lmDUkhyHwO
 u5S6YreU81msMWr4/p3Pa+km2Km/UZx0zjvBOPRojOZOBjkZDV9uGhatlz7TboMY7mat
 iy1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760432377; x=1761037177;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DqAdvP2npPxW2BZEqW30JqP4ocVSuw+2cS5CQQURW2s=;
 b=ZZyP6AfvRm579c0bw0UNnUZbaFbuq75lEJ1fzYhyYEvZs6P0E6mPybnH3MHd0BGlmI
 JfAPrJtxu4HHOtf41yb/+LpCMoyJTGOURDFNPNK9YFa3yfB/eJY6bLdZNoEPN04A4NNe
 rLwqgOb/vPtbCZTAe6afsvLEZJYjsyL+sd+3PfoiRHJZXwshtQca6aR6SAMwPkN4OH60
 66eo2UF1SzaXTpXXEQ8fGSXySMNdrwu3GJfTAM9df/IaTlg+3ARQL0vR+u0uC9VHwc6G
 8Mi30TzcAun457wAO6bgimDD5lMxxynO5wP3MFFQY+lyYf5QF5/gEesnFdU4m7xUQoCD
 OxLQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWG6V1wDOzAjgaLV8o1q8Bhs24dWQXoQCdYfNKI7nekmP8WVFCSMGBapuTRbCajWBzuXjpJRjWcILzk@gnu.org
X-Gm-Message-State: AOJu0Ywr7Q7Hjw0BGwF/Df2PEj7TYQt9rn2VP7CshXQPO5nc3ZT/XYgE
 fp5YNM/GmmIhyyuqisGiT42Qfd////NJAeRBMjMLXUcdwPuwhd14Nhf8
X-Gm-Gg: ASbGnctXMlhGGT5LyRbR6bU+bVuE8gS5ynWTpl3Q+UbUbyTz+og72w8qOo2Aolb+avj
 lwvEkdl0nazqdUO+RhMFnlx6N6h6F4Qb/E3LJtxdVYw7rNDgzGep4O/bHFLLmQmKOoVsiRkA+r4
 MaBow9TT5VNKWwnlfV0Zpw89X8gdY8kWO6fqREH+cWjLsT2oxbLA4UBCP9hRdb/6Me3nbUHe0AM
 xBMRbh98K1KQznKE2LpD1Hu5/qIR6LXyo6KbhHnP0CijuwxLiG81LC/KGVjURJ8Ppii/MmDVu7w
 ohbFecgPg70m/27oRYmeoJNPctNM2SHOb0ZlGRJStlaUcLMr7ZQj/uZ7mt1/wrZcgd88joqBiWz
 i8Q7MyEvUB0VFzYCxKYg0Byx1BsIsKtkPo2XSpw==
X-Google-Smtp-Source: AGHT+IH1jgvvhFveCX1ndUM5Un+Ig/4ZHOJ8O+2Eb8S8eJkvvk1e3yBo92IqnDK6+AZk2OP+/iItYQ==
X-Received: by 2002:a05:600d:41f3:b0:45b:7be1:be1f with SMTP id
 5b1f17b1804b1-46fa9b092ddmr190865165e9.32.1760432376442; 
 Tue, 14 Oct 2025 01:59:36 -0700 (PDT)
Received: from localhost ([212.73.77.104]) by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-426ce5e13b6sm22553219f8f.44.2025.10.14.01.59.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 14 Oct 2025 01:59:36 -0700 (PDT)
From: Askar Safin <safinaskar@gmail.com>
To: adhamilt@gmail.com
Cc: benh@debian.org, bluca@debian.org, daniel.kiper@oracle.com,
 grub-devel@gnu.org, kibi@debian.org, safinaskar@zohomail.com
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Date: Tue, 14 Oct 2025 11:59:26 +0300
Message-ID: <20251014085926.27196-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250930022340.146838-1-adhamilt@gmail.com>
References: <20250930022340.146838-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=safinaskar@gmail.com; helo=mail-wm1-x332.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SORTED_RECIPS=2.499, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 14 Oct 2025 08:55:47 -0400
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

QW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ogo+IERpc2FibGUgYnVpbGRpbmcg
dmlkZW9fYm9jaHMgYW5kIHZpZGVvX2NpcnJ1cyBmb3IgRUZJIHg4NiBwbGF0Zm9ybXMgKGkzODZf
ZWZpCgpXaHkgdGhpcyBwYXRjaCBpcyBub3QgeWV0IGFwcGxpZWQ/CgotLSAKQXNrYXIgU2FmaW4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
