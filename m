Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C69CC27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 11:52:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJAte-0003u9-8T; Mon, 17 Jun 2024 07:51:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJAtc-0003tp-3i
 for grub-devel@gnu.org; Mon, 17 Jun 2024 07:51:36 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJAta-0008DO-HL
 for grub-devel@gnu.org; Mon, 17 Jun 2024 07:51:35 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-a6f0e153eddso552734966b.0
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 04:51:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718625091; x=1719229891; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=xLBST4MllVIvp4OCfbEGfGT+7rco58clScRYCuWw93o=;
 b=Kw/rrQLvmOnA7YYs/uDIbVp8r+aeiRd+cCnq2GBMHlbrDBlA0R5faZMFTwsBQLxjMO
 GPhwgCr6/q1HrmYQbQv1u0ctRrKs8oTMJRGtl0Oo0efO4tUmqVsKwE4uWCK6PtPHLXpi
 9WZVIIS5jxWhb16JvYQm1TAmB2FU5yHYJg/KBwUtau04g9MbJRpTuluslMwbpefW1L1S
 VB7QfHESAHYR02pUejO0Lq5U5CmSx4Dd9HnKfxrpp6cIAYGtT/1wlynOxhW7RiKqy+mm
 njwAeKuxbtsVpkYRhYUXo6mWhvFD5pLnCbpfT3+P4pp5ZXIhOGkd/MvdZgxIWCEIsIi7
 wBFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718625091; x=1719229891;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xLBST4MllVIvp4OCfbEGfGT+7rco58clScRYCuWw93o=;
 b=AflrqJE54Kl14dBjGFVocqpqwfjdYqS2dz0DLW0BVEbbWbxY9beAprbqiFITtR0aVd
 I7h068b8G74QqJ114IdAb02aLWV21S3wzG81pfAmLnZKHt+DTEl5nr/DjcWzPDOU/g5U
 W7bt6/zAdfT1tTAQwDXlABb940JZerG1IosmQfOzXnJ5oLgOj+ctyCbWG9ZwWnyjeTY4
 H7wQcIGWtwFwV1cQmQLR6Ms9xcrjVvPDq1yXLizu9uROm1djhNZ+kRE5dQwSybkcCjya
 SJvRcKH0O33aF9HTqhdi2sWkpo/Ab08ev428avc/9JHr3CyW8TILCf/bUyL0DN58O5jX
 9WJA==
X-Gm-Message-State: AOJu0YwWGdsS2xc9PqUPjcvEQrF/aM+HlUleoNvfV3RvZhjZfD+smwn3
 rwWURUTtqRW+a4GlNujaVWI1VV7IBf2ifIBywz+xUlmZI5KGsG8BKP/iWdivHLln0g==
X-Google-Smtp-Source: AGHT+IHNEPTq50zr7tbucm9yTs+PImgHx+PXj+32f1/q5iHbfG//qQQX0A/HTy4kGy8Hmacvf6rNcQ==
X-Received: by 2002:a17:906:389:b0:a68:ef5e:a500 with SMTP id
 a640c23a62f3a-a6f60cf334cmr580869666b.1.1718625091203; 
 Mon, 17 Jun 2024 04:51:31 -0700 (PDT)
Received: from localhost ([37.252.83.172]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6f56db6198sm507509366b.65.2024.06.17.04.51.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 04:51:30 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Add --noefistub option for linux
Date: Mon, 17 Jun 2024 14:51:24 +0300
Message-Id: <20240617115124.27588-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SW4gc29tZSBjYXNlcyBsaWtlIGxvYWRpbmcga2VybmVsIGZyb20gbmF0aXZlIGRpc2sgKGUuZy4g
bnZtZSkgbm90CnN1cHBvcnRlZCBieSBFRkkgaW4gcXVlc3Rpb24gZWZpIHN0dWIgaXMgbm90IGFu
IG9wdGlvbi4gQWxsb3cKdXNlciB0byBkaXNhYmxlIGVmaSBzdHViIGFuZCBmYWxsYmFjayB0byBv
bGRlciBwcm90b2NvbAoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDEwICsrKysr
KysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYwppbmRleCBiZmJkOTVhZWUuLjI3OTU5OTUxNCAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51
eC5jCkBAIC00NTksMTAgKzQ1OSwxOCBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9jb21tYW5kX3Qg
Y21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgZ3J1Yl9maWxlX3QgZmlsZSA9IDA7CiAg
IHN0cnVjdCBsaW51eF9hcmNoX2tlcm5lbF9oZWFkZXIgbGg7CiAgIGdydWJfZXJyX3QgZXJyOwor
ICBib29sIGZvcmNlX2xlZ2FjeSA9IGZhbHNlOwogCiAgIGdydWJfZGxfcmVmIChteV9tb2QpOwog
Ci0gIGlmIChncnViX2lzX3NoaW1fbG9ja19lbmFibGVkICgpID09IHRydWUpCisgIGlmIChhcmdj
ID4gMCAmJiBncnViX3N0cmNtcChhcmd2WzBdLCAiLS1ub2VmaXN0dWIiKSA9PSAwKQorICAgIHsK
KyAgICAgIGZvcmNlX2xlZ2FjeSA9IDE7CisgICAgICBhcmd2Kys7CisgICAgICBhcmdjLS07Cisg
ICAgfQorCisgIGlmIChncnViX2lzX3NoaW1fbG9ja19lbmFibGVkICgpID09IHRydWUgfHwgZm9y
Y2VfbGVnYWN5KQogICAgIHsKICNpZiBkZWZpbmVkKF9faTM4Nl9fKSB8fCBkZWZpbmVkKF9feDg2
XzY0X18pCiAgICAgICBncnViX2RwcmludGYgKCJsaW51eCIsICJzaGltX2xvY2sgZW5hYmxlZCwg
ZmFsbGluZyBiYWNrIHRvIGxlZ2FjeSBMaW51eCBrZXJuZWwgbG9hZGVyXG4iKTsKLS0gCjIuMzku
MgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
