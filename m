Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0517BC7EE30
	for <grub-devel@archiver.kernel.org>; Wed,  2 Jul 2025 09:43:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWtzQ-0008WC-5D; Wed, 02 Jul 2025 05:42:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chench246@gmail.com>)
 id 1uWtzJ-0008Vl-JB
 for grub-devel@gnu.org; Wed, 02 Jul 2025 05:42:46 -0400
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chench246@gmail.com>)
 id 1uWtzG-0005SV-DQ
 for grub-devel@gnu.org; Wed, 02 Jul 2025 05:42:44 -0400
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-311bd8ce7e4so5263327a91.3
 for <grub-devel@gnu.org>; Wed, 02 Jul 2025 02:42:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751449360; x=1752054160; darn=gnu.org;
 h=references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to;
 bh=4KpMpuqYg7kzbEwNV/id3g9wDmsR5Tot79oTJ+Wbyt8=;
 b=JGAHvWa+Ycx+UBxpxoxBwfy1xbaNHZaD0gfWowDR1fehcGerbnzqac/BtI90hU3PHv
 N0fAgntI+1KPNa/em6j8Wgds7jMiWSFZ1AsFUg1dwdwFwjXJzAugrr55paSfBcpFieK1
 b8vtXiKzT0N0uqZAZUpODOb1m/oYDyit/N20EggrbOAawczWq8/PJWC5b3AIL4lATK4L
 JZ7RhPyCmNRuMclrRKx9CCkJIrXJ0Y28D6FOTxbHs056M+1HQhuixPl24epj6ODPHjH0
 0injE3wTzK4mIQmJ4z8K6fUpS4p9Cko8Hl8SOZHnkBwVqno+Uw8FusDNfbrR2Mcgg6iL
 ybgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751449360; x=1752054160;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4KpMpuqYg7kzbEwNV/id3g9wDmsR5Tot79oTJ+Wbyt8=;
 b=BvzAedIqceY/z/qYiiD2We+TCU2FylYVOQ6oABFM0uxiD4xWO7nB87tGqpyZX8J/M6
 8K6z2B4+0A4AwGaMbrFg0qFklbDYs3bjDAEYAapyRr4p0VGVhgNzoLZbAGtms8yb1J+W
 Vo5xky7L7fB3DOBowea478ABEds8D1OqqK8yEH4sBrfxXtRiKujiT3nNZi4MqxH1Ui0D
 BptNCPUj2IJtTZiWTCv0QbfSw9jmcstHtHLY8z4YH3+WSnCCJQgmQ92o0qYvEATK8Zd0
 wj5SOD8SK9DAW29831FPtG4X6IExoR1dRGWk0hHm86RzqmOH5EbQTTgounMBNeLYe6o9
 2oOw==
X-Gm-Message-State: AOJu0YwGzepLLI1tTd8lH9ASBsj5OZr0Nku/XW+YQ9/cBYr2EBqjTJ3T
 wKOCTxbLknslisSxrD7SQ9v7iCjWAZckzfLbjwAruKmc8+bmxLBTk7dHh7xuRdDtkG8=
X-Gm-Gg: ASbGnct0voFeqBTvvQvkPTyyQzyeyOG2qftUyVAUMmI5LZTt+lfHHwddc6fz8OUZ2Ud
 yE9mf2dXlUnHaP5PAUuJMmI06eMQCEeChTOo8z1f+M42puVkLr6JzpGlCDXnB+zD8ulSsmhQ4x9
 JZXhLN61lpmd0BGav5MdykMbyy3AbSRoIT4bch+cDkt8F4EWPuhrsyHnB3xgktbiSJazrxfBdv7
 BqYEm+9aBUJKsuoCDv9bnhmTHtwy8p+CU4z0L+OlLXnl4UUNQ5BWtZcj9+Wb3zyjAp9X4dhZvRB
 3pnLd5B5fAptL5v/XCKgTs8dHkNv7sZaWwJ4PZXct/x3tAMXVqML0fSi56U=
X-Google-Smtp-Source: AGHT+IGJL1awShOvFVFujt/Yt2pbpm1wDfkcelDL22epCYKt5r1t3hDsgegjh5V7LjJIt3N3FDEpSg==
X-Received: by 2002:a17:90b:3d90:b0:313:2206:adf1 with SMTP id
 98e67ed59e1d1-31a90afe9a4mr3351393a91.4.1751449359778; 
 Wed, 02 Jul 2025 02:42:39 -0700 (PDT)
Received: from localhost ([112.64.138.194]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-318c1392096sm13817202a91.8.2025.07.02.02.42.38
 (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
 Wed, 02 Jul 2025 02:42:39 -0700 (PDT)
From: chench246 <chench246@gmail.com>
To: grub-devel@gnu.org
Cc: khaliidcaliy@gmail.com, sudhakar@linux.ibm.com,
 chench246 <chench246@gmail.com>
Subject: [RFC PATCH v3 0/2] efi/tpcm: Add Trusted Platform Control Module
Date: Wed,  2 Jul 2025 17:42:31 +0800
Message-Id: <20250702094233.37633-1-chench246@gmail.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20250628080936.1876-1-khaliidcaliy@gmail.com>
References: <20250628080936.1876-1-khaliidcaliy@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=chench246@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgYWxsLAoKVGhpcyB2MyBhZGRyZXNzZXMgY29tbWVudHMgZnJvbSBLaGFhbGlkIGFuZCBTdWRo
YWthciBvbiB0aGUKcHJldmlvdXMgdjIgc2VyaWVzLgoKQ2hhbmdlcyB2MiAtPiB2MwoqIEJ5IEto
YWFsaWQ6CiAgLSBNb2RpZnkgdGhlIHllYXIgaW5mb3JtYXRpb24gaW4gdGhlIGNvcHlyaWdodCB0
byAyMDI1CiogQnkgU3VkaGFrYXI6CiAgLSBTdGFuZGFyZGl6ZSB0aGUgcGF0Y2ggZm9ybWF0CgpU
aGFua3MgYWdhaW4gZm9yIHlvdXIgcmV2aWV3cyEKClJlZ2FyZHMKSGFvCgoKY2hlbmNoMjQ2ICgy
KToKICBlZmkvdHBjbTogQWRkIFVFRkkgaW50ZXJmYWNlIGZvciBUUENNIG1vZHVsZQogIGVmaS90
cGNtOiBBZGQgY29tcGxldGUgc3VwcG9ydCBvZiBUUENNIG1vZHVsZQoKIGdydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiAgIHwgICA3ICsrCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwY20uYyB8
IDE2MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvY29tbWFu
ZHMvdHBjbS5jICAgICB8IDEwMCArKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9l
ZmkvdHBjbS5oICAgICAgIHwgIDYxICsrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9lcnIuaCAg
ICAgICAgICAgIHwgICAzICstCiA1IGZpbGVzIGNoYW5nZWQsIDMzMyBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCiBjcmVhdGUgbW9kZSAxMDA3NTUgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90
cGNtLmMKIGNyZWF0ZSBtb2RlIDEwMDc1NSBncnViLWNvcmUvY29tbWFuZHMvdHBjbS5jCiBjcmVh
dGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2VmaS90cGNtLmgKCi0tIAoyLjE3LjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
