Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 35A73C83F1A
	for <grub-devel@archiver.kernel.org>; Fri, 18 Jul 2025 08:40:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucgcQ-0006jd-0C; Fri, 18 Jul 2025 04:39:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcH-0006e8-LK
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:54 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcF-0000pg-RL
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:53 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3a6cdc27438so1272409f8f.2
 for <grub-devel@gnu.org>; Fri, 18 Jul 2025 01:38:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752827930; x=1753432730; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=LVrywZCIeywNNvqzM6WlXjpZi5lF1KavbFQ2OSyMX3o=;
 b=F+50L7KU/RAy+W4RnYHX+j5ZG/poluCSn8DEVgpSO7vyZeS5roAukpWQGFg8QFC4y6
 faO1D9zEOdlTdUZvtXLrm7M4tUigCogFbUlzFDvLJWaH94tN6Op8IPqetheeWQje2XDg
 DUU2yb3+ha+1JVjdCpkO71TYTYCFNQZtH2rzJxxvj80eEmKkwxcGutJ6b7uVRcTKKySe
 Vf8n+n+pB0cMcopbBKB3hs7sPGdCYaiMP+QUknwIV3zMXrhr5NMmcf6U6AD91w+V9LnG
 ByyGpR1r9dzSa+5JFO8L0Ivo3scTSQ3g7K+xtBWW+MAzw3hLssSC5Y5jaemhgp6UxlnD
 xJSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752827930; x=1753432730;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=LVrywZCIeywNNvqzM6WlXjpZi5lF1KavbFQ2OSyMX3o=;
 b=wHk2FUY0q/V0jfo65fiPj/4TYZLKBw2MaolbrUFOPfngp8YEQqrMMgLNzo4YMszq4q
 LnU29Y8CtL7AKaWsdfyNXpz3KKb80HT+pfD96xqqANPPclxF4XrsAiUKtCHP0nmBHNSp
 3wDwhjvwE6ezSRn+M1Biq1kHY5QdvrEocvbmHUwB1PNZn7RZw7pE6OF57MmHq9AGOxbz
 AI8KIwf9lcWq7Rc974Tw/rfZDtDkMin5X/2lS5BtDRixkfIe9Hhz3ayEhJAljEcUAI5m
 HvZ4W1Qs74thipzrH4Ot8942rVn5BIdExw05cmAzNN3i1s7+/6FUjtSU7bMwz/Rqgw7n
 6OwA==
X-Gm-Message-State: AOJu0Yw8mrG/duRzL3oxq1rspAXS+laALGDpFEfvlUDnm9o7gZhYtKl8
 9KoQLEBaQz6fGX3e2/6uhwpntkYdSQi1JOWPabzWiQ/xAFBcgeCDYT7AeRpRSX97zLH7ygg5ybX
 9HSd3
X-Gm-Gg: ASbGncscuUkuWH9rWfubeE88iUDNUMlsIMcGvghDtq8n0AxYkjiBi2X62xO/SvWJvGW
 AaM0Qbnw38ucmM317YGEAgGio6iEBqf+eYfhzBy4jiPoIvmlISAy33Pjt97lHrv8sLUW7nGzaok
 1AMqJMHxJ1bIXEHaUv7DcIGGJP94tarRnFDScNtwkbiXp/YRRHzDKGUFRX4uIiRrhjIwWvWE+by
 ss+N5HHwwmsNFSHQgsQZdwDFtq2Pnp+qCAynlCQkfh5zu8LvSIRhOp9ft6YV605s2g+BsttazVR
 YZ8vtlrrcQvI8zbKZq9NxbeLqs4MihN2O7nAY+DVpiXwDsBIfxnFINXoPO6Rtx3UTFF8GdbZPzx
 j7ln4dUT8139kwIcXX3ZD1k3gX+duoy5Hc6EkG3fJUJ358UNpnQ==
X-Google-Smtp-Source: AGHT+IGwRrpu8Ftb+jvUDFmHhKuiMlZ38rtjFsPDZzRowQtOFjq0Byh/e4xODMSr3BMQkqVxkQ2tmg==
X-Received: by 2002:a05:6000:4006:b0:3b6:2f9:42b1 with SMTP id
 ffacd0b85a97d-3b60e4d248bmr8503302f8f.13.1752827929934; 
 Fri, 18 Jul 2025 01:38:49 -0700 (PDT)
Received: from localhost (111-240-134-99.dynamic-ip.hinet.net.
 [111.240.134.99]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-759c89d693asm804821b3a.63.2025.07.18.01.38.49
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Jul 2025 01:38:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [RFC PATCH 2/6] Copy the x86_64 optimization files
Date: Fri, 18 Jul 2025 16:38:37 +0800
Message-ID: <20250718083841.9275-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250718083841.9275-1-glin@suse.com>
References: <20250718083841.9275-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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
Cc: Gary Lin <glin@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogYXV0b2dlbi5zaCB8
IDcgKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNoCmluZGV4IGZiZGIzMzg3OS4uZGNjNTdkMTgwIDEwMDc1
NQotLS0gYS9hdXRvZ2VuLnNoCisrKyBiL2F1dG9nZW4uc2gKQEAgLTUyLDYgKzUyLDEzIEBAIGZv
ciB4IGluIG1waS1hc20tZGVmcy5oIG1waWgtYWRkMS5jIG1waWgtc3ViMS5jIG1waWgtbXVsMS5j
IG1waWgtbXVsMi5jIG1waWgtbXVsCiAgICAgY3AgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1
Yi9tcGkvZ2VuZXJpYy8iJHgiIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpLyIkeCIK
IGRvbmUKIAorZm9yIHggaW4gYmxha2UyYi1hbWQ2NC1hdngyLlMgYmxha2UyYi1hbWQ2NC1hdng1
MTIuUyBibGFrZTJzLWFtZDY0LWF2eC5TIGJsYWtlMnMtYW1kNjQtYXZ4NTEyLlMgc2hhMjU2LXNz
c2UzLWFtZDY0LlMgc2hhMjU2LWF2eC1hbWQ2NC5TIHNoYTI1Ni1hdngyLWJtaTItYW1kNjQuUyBz
aGEyNTYtaW50ZWwtc2hhZXh0LmM7IGRvCisgICAgaWYgWyAtaCBncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci8iJHgiIF0gfHwgWyAtZiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1n
cnViL2NpcGhlci8iJHgiIF07IHRoZW4KKwlybSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnVi
L2NpcGhlci8iJHgiCisgICAgZmkKKyAgICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBo
ZXIvIiR4IiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8iJHgiCitkb25lCisK
IGZvciB4IGluIGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvKi5wYXRjaDsgZG8KICAg
ICBwYXRjaCAtaSAkeCAtcDEKIGRvbmUKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
