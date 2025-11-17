Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8EB47CEBF92
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 06:41:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKsuu-0008IM-Fu; Mon, 17 Nov 2025 01:40:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKsum-0008HH-Cm
 for grub-devel@gnu.org; Mon, 17 Nov 2025 01:40:40 -0500
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKsuk-0005qb-LK
 for grub-devel@gnu.org; Mon, 17 Nov 2025 01:40:40 -0500
Received: by mail-qk1-x72e.google.com with SMTP id
 af79cd13be357-8b23b6d9f11so397235185a.3
 for <grub-devel@gnu.org>; Sun, 16 Nov 2025 22:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763361637;
 x=1763966437; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=NOn+R19y8ymiI6Ti6g5JNJKBFYG71DOGXt2eeOoyzc4=;
 b=YuoZKQ6GREJ1WDvfuf+We8fz6A7ImQWe6srUh70ph4MrJC49gcIdvt7JdFClMsqWqc
 g9Htt3Awnr75GiI7Y814N/CyxaRwQZmEbtS1wY3dRHN1YI9nmFAXmGPU1f97Hx1sL0lE
 pGr9J44xUAkjkEH+CqmaA9LZxJCd2LEziio8/lrt8BRI6xdeOlK2MvScgxWgY4TqJ1Ii
 gxMpip2l9OHNbPvHgo/XQnZGCelZxJqORQ1H34yQ5R1rFviaVD/OKvu1uLzpfx19LutI
 OnVqWUoJQG4a61vs8L/VMsZjFtvBBGnwVwWPh0xYt73u7w2+cFHvfa3I9iggDokuwWbl
 yqDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763361637; x=1763966437;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=NOn+R19y8ymiI6Ti6g5JNJKBFYG71DOGXt2eeOoyzc4=;
 b=furEPyv1Nj+sBpM++ZlURwGk+qeLYzwSkFDvuyax+95yFXElUJbi27wYP2Z22lOw9z
 IlfqUCSczD0eue4iaFMDa5X0OuhmU8uNU+dbWZXPOZgYB4+nUvqQvmaRwzEh9AfOd0yP
 NE3Z3HUb1umviy/6ReIq85RFnUnBzI/8401w/tXESfzpj9SMIEKjQ0OVq7NtagoBGxim
 3zgTd9SGOP2IwwVi/XmJ4eH1aB4EWrhC0YeSUxp/RhlH64vB6Z90/mvpY0w1nNtj1TMU
 eZOg2rmiql1SlsDQ0uCf6B9H1kriRRNCDLUiSfuBNarwvCRSCXIUBb2by8WtcRD2g4FR
 V8Ng==
X-Gm-Message-State: AOJu0Yw6umRWnlULaenRx6Kl97jjU0r3VUwkY3RzL1fakgt9z68rYdXU
 eYwaKjqLMygLQDi5hxwZsh+OGPdH73K4bP/d9M9bZ4Fzu3TsCIGrRtjdiNmfjdFzK7D3FMVMElq
 51hQ=
X-Gm-Gg: ASbGncsm6dZp5A5kHcxUDS6GBnjYtIjr9RgAImIjXEo7r+So405QLpU2vxgJ2geoEsn
 AuvEZ1sHgJ1Wa0BXuGU/4kPRCDEdiWcIgMf7erk84EjI36ad9Md366ryCJcgGBgvzYYLvbix5zN
 kcMs3hnMbHVxej1p2CKbGtH0iuAvGhYEU9OiNQbLOyT0gUQVntM5DsRwU6HooJmZhx9Ov5WUVhA
 wT3YPR4X0pJ52tsUE3Pd9cetXaXnyCig/+KkaWxWSq46hveBnZVRj5LeMjzL1hseEEaeZZDiNJA
 o81P2sL/4iigCuZVwJi/TaWf3VBOxeRgKJ+K9eqPsbZFs9GhqoUItCH/K9rDtRv1MQAgxK4j1E7
 baI52KnSfnHOWTFLPhdsVaZc6xk3zdtiveDBTMGD3xyqHB9bXwT9/nFGFZCRWbdXdCQJ19Z8ZbK
 wjRLDdLtTJasohwtMw0/6/3Kl2c6ZmRDNerHBvcax8FKgcqw==
X-Google-Smtp-Source: AGHT+IGmP20JfX4XDKUIAKBfYrqEOUqechJL9Inf28ezYK50KGfz0EZ2Qo4mN4cqslfXuPIEAw0Tyg==
X-Received: by 2002:ac8:57c2:0:b0:4ee:2312:605a with SMTP id
 d75a77b69052e-4ee23126a0dmr24947521cf.62.1763361637151; 
 Sun, 16 Nov 2025 22:40:37 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ee08bb770esm41271531cf.11.2025.11.16.22.40.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Nov 2025 22:40:36 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] tests/grub_cmd_cryptomount: Expect test success,
 now that GRUB supports Argon2
Date: Mon, 17 Nov 2025 00:40:25 -0600
Message-Id: <bb8267c5e880cec218fc2a535ba3fbbe23f5dcb9.1763360459.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763360459.git.development@efficientek.com>
References: <cover.1763360459.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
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

VGhpcyB0ZXN0IHdhcyBpbmNsdWRlZCB0byB2ZXJpZnkgdGhhdCwgd2hpbGUgR1JVQiBkaWQgbm90
IGhhdmUgQXJnb24yCnN1cHBvcnQsIHRyeWluZyB0byBvcGVuIGEgTFVLUzIgdm9sdW1lIHdpdGgg
YW4gQXJnb24yIGtleXNsb3Qgd291bGQgZmFpbApOb3cgdGhhdCBBcmdvbjIgc3VwcG9ydCBpcyBp
bmNsdWRlZCwgdGhlIHRlc3QgaXMgZmFpbGluZyBiZWNhdXNlIGl0CmV4cGVjdGVkIGEgZmFpbHVy
ZSwgYnV0IGlzIG5vdyBnZXR0aW5nIHN1Y2Nlc3MuIENoYW5nZSB0aGUgdGVzdCB0byBleHBlY3QK
c3VjY2Vzcy4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZp
Y2llbnRlay5jb20+Ci0tLQogdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gfCAzICstLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIGIvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRv
bW91bnQuaW4KaW5kZXggZWFhMTg3ZWZhZDBhLi5hNGZhYmFiYTBhODAgMTAwNjQ0Ci0tLSBhL3Rl
c3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCisrKyBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21v
dW50LmluCkBAIC0xNzgsOCArMTc4LDcgQEAgZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MyIHRlc3Qgd2l0
aCBkaWZmZXJlbnQgbWV0YWRhdGEgc2l6ZTonIiBcCiAgICAgQGJ1aWxkZGlyQC9ncnViLXNoZWxs
LWx1a3MtdGVzdGVyICRMVUtTMl9DT01NT05fT1BUUyAkQ09NTU9OX09QVFMgXAogICAgICAgICAi
LS1jcy1vcHRzPSctLWx1a3MyLW1ldGFkYXRhLXNpemUgNTEyayciCiAKLSMgVE9ETzogRXhwZWN0
IGEgZmFpbHVyZSB3aXRoIExVS1MyIHZvbHVtZXMgd2l0aCBhcmdvbjIga2V5IGRlcml2YXRpb24K
LWV2YWwgdGVzdGNhc2VfZmFpbCAiJ0xVS1MyIHRlc3Qgd2l0aCBhcmdvbjIgcGJrZGY6JyIgXAor
ZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MyIHRlc3Qgd2l0aCBhcmdvbjIgcGJrZGY6JyIgXAogICAgIEBi
dWlsZGRpckAvZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciAtLWx1a3M9MiAkQ09NTU9OX09QVFMgXAog
ICAgICAgICAiLS1jcy1vcHRzPSctLXBia2RmLW1lbW9yeSAzMiciICItLWNzLW9wdHM9Jy0tcGJr
ZGYtcGFyYWxsZWwgMSciCiAKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
