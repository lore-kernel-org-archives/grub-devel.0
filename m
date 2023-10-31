Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4E31C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:37:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuYM-0002nz-Sj; Tue, 31 Oct 2023 15:37:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuYK-0002nr-07
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:37:28 -0400
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuYI-0004e9-LR
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:37:27 -0400
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-692c02adeefso5353935b3a.3
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:37:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698781045; x=1699385845; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=byxHCFGcM0RX+bNZXUhhcDRk3lZGfkJ8+0j+rBca85I=;
 b=cWPCjTJj5eF0rMXHwtWG0k62xRpufAYHLlpbw9iJtLFH1BsGyYPikXb/JoNu2/t+hh
 gn88xdnq6lZZ7IIwdxExrO0grbRroM6haco2bxCw0Igg6ZTgwscfr1MHNUNRnAz9YT6c
 oxJjboL2rV5l9BtfJe79mQwptiTwoUqnRpFEIvlarHvDCvwiGvRTy67E7QFPVIMSjwvu
 +8AJFxrtq26krh/JMh1YlOhHpEJEB6jEbY3OjRdRlkUU+8ZYWCWjR76rHB8NiV6MvpA1
 SzAcyix6Vvgbg+hmozyU8Oed2c8IrhmX/qU74Y99UmRwzfRP7nhkGmi0aZQhKmoNgCp7
 ifFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698781045; x=1699385845;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=byxHCFGcM0RX+bNZXUhhcDRk3lZGfkJ8+0j+rBca85I=;
 b=s1N0IeXeyjE9KMBLwSmYP6ZJfM8tu9UVjMduj6hsRR5y8eqHw7pTnOPBqh0j7ACy6A
 rWnka0582zhJDY9V/E5snFeHoOZ7ikYvc+w7+O5WiPGLJqQA+HBjtskaBmACa0EHTwNA
 Bo9TRfGdlYmLQ/xfxRTnJc25/66ydU3NYWfJg52sbQCW9UfgBqZMt5xRqrhx2XukLfoz
 nsnz7yth9r8OWvn5J38f5TaAFFBDQzQ7u6psNiaBf/yMy4coAdX5o74Noizqbzm+Bf0f
 1bm0JocpbSG8Xe/uxagYQkW9FGlUpk0RcbKTbPreT7w0aNaQqtAklMxL2SYNclrTs1bD
 PsGA==
X-Gm-Message-State: AOJu0YzCoSyTXgvNUkAVojgcGQrPkyYesoXkhcP4RJkgFagzccxBtYMU
 uvk+fT9Diip/MnUPrribLH07xPZ2JfuvaakyOMArKH4xRsRotw==
X-Google-Smtp-Source: AGHT+IH6t9TBjkDfcwpfLh29c3AUT7/CDTIBMbWT4PGaBPCaw7pI4n89LQqZHLUbZYculz2MJuSB+BfXYyOV+mDf9ss=
X-Received: by 2002:a05:6a21:4846:b0:180:edee:1527 with SMTP id
 au6-20020a056a21484600b00180edee1527mr3657661pzc.28.1698781044678; Tue, 31
 Oct 2023 12:37:24 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:37:12 +0100
Message-ID: <CAEaD8JNPXsMowWdKa10sV3nPDau1JqC9bByw+iRrhcWkBQOUYA@mail.gmail.com>
Subject: [PATCH 0/4] Fix GUID alignment on ia64
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x436.google.com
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

Rml4IEdVSUQgYWxpZ25tZW50IHByb2JsZW1zIGVuY291bnRlcmVkIG9uIGlhNjQuIFRlc3RlZCBv
biB6eDIwMDAgd29ya3N0YXRpb24KCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
