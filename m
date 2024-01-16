Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83F7AC47258
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 09:23:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPfdx-0005T7-Cs; Tue, 16 Jan 2024 04:22:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdv-0005SO-JN
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:59 -0500
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdt-0007Mj-PO
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:59 -0500
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2ccae380df2so104853041fa.1
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 01:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705396916; x=1706001716; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jBJkQKRzGIl/IilMUK57K+p0TyY7dhAmoFS1F3WcLe8=;
 b=QF4NKoVWVyucQgxpNPZrf5XO7YEN0XowabSBENWxXSykq+RcdRSLD+2A1uAsbAsL+3
 Ly7726BMUoodMKGb2OoU5fDFZYnnyiSWkc8JVwet6vtGgcREqCuLe+V06lx8mCMBWdOH
 kRETJX1306/t9R6/WEnf845DdtA9mxOWlyderV0B/AMp1BroDsMUKMNG79qHvo3aq5NF
 EkXi4jQIF+HdtZrPXMEcJZ3RDKBRGRHbvwzHRtwQSbUvw7hNWbhewwzz0ToIc5vpH4cP
 T4Aox81wef2iiQBYHkSbwmnB3I+H9ZVwC5n5RfDo0Q8dGPOvFf42bO+Cggzt0bePbcNA
 JY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705396916; x=1706001716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=jBJkQKRzGIl/IilMUK57K+p0TyY7dhAmoFS1F3WcLe8=;
 b=JoojzuqlZdOZGwkDp7/jDAphuobnCONjbo+qcFrF0lSB14vNZnKjb9yoddRQ/IF4SK
 I5FaaMWVbYdnf41Z+BF5lJQ8QNyKt8vmzt/9WBGFBuQ9lSZU6xUqztEiLT0EMidvXHn9
 rPMvMLbjWDWGjYJT1Tj2pFmr2GU3n4AdGlRT60OHbXUJJKNa+lyUzMW6GRVnnagY2nu4
 sSKu04tpfdtBr2nPlUxIKQ2KgMf59uWU8XqpuzDz/V4iSwwDTzWNgoWvflvS0URXkhQc
 ClJsmbH8pmeNywO0mr60CZ5iM+XOYm772rdrN31znByuTWBQh/qgL4Q1taF2NMYVu8wO
 JCRg==
X-Gm-Message-State: AOJu0Yy8mKyuCFVVQ9Y5Pv9ftJTWYUbYUP8MduhIru5Vpt19gAfPEkmU
 vOkcYOLLXE/bkZ1LY90ztlyVJLnLH02htKsexubL8Flld88=
X-Google-Smtp-Source: AGHT+IHksl9+EnZmmiPB5EyvO7xDLdWYATYVYBW8XEGoUBujaJ+72WDFg5xBruyGsGKlNqXVR2hppg==
X-Received: by 2002:a2e:8e95:0:b0:2cd:2838:78a with SMTP id
 z21-20020a2e8e95000000b002cd2838078amr2812107ljk.88.1705396916079; 
 Tue, 16 Jan 2024 01:21:56 -0800 (PST)
Received: from localhost (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 la12-20020a170902fa0c00b001d5dbe704c1sm1356249plb.4.2024.01.16.01.21.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jan 2024 01:21:55 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v8 18/22] cryptodisk: Fallback to passphrase
Date: Tue, 16 Jan 2024 17:20:56 +0800
Message-Id: <20240116092100.1221-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240116092100.1221-1-glin@suse.com>
References: <20240116092100.1221-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::229;
 envelope-from=glin@suse.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuIEhvd2V2ZXIsIGFuIGVycm9yIHdhcyBz
ZXQgaW5kaWNhdGluZyB0aGF0CnRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChl
LmcuLCBMVUtTIGNvZGUpIGZhaWxzIGFzCmBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0
aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCnByb2NlZWRpbmcgd2l0aCB0aGUg
cGFzc3BocmFzZS4KClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9y
YWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCBkYmE1ZWZh
NjEuLmJiYjlhNTZiNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisr
KyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBn
cnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBz
b3VyY2UtPm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBw
YXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdy
dWJfZnJlZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdz
LT5rZXlfbGVuKQogICAgIHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJp
bnRfZXJyb3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAg
IC8qIEdldCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8K
ICAgICAgIGFza3Bhc3MgPSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1l
IChzb3VyY2UtPnBhcnRpdGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
