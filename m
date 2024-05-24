Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC271C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 18:27:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAZd2-0008BQ-Kr; Fri, 24 May 2024 14:26:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZcx-0008Aj-UY
 for grub-devel@gnu.org; Fri, 24 May 2024 14:26:52 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZcs-00051C-Ay
 for grub-devel@gnu.org; Fri, 24 May 2024 14:26:51 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2e724bc466fso76746061fa.3
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:26:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716575204; x=1717180004; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ACsGTVIOK/ppBntCMcVlFeI9RerVNAJp7K3B2xFVbWE=;
 b=Uw42hcxrY7NRUY09tooZDckCCbSKoRMbswJhTCZduVBBp/SR1C+kWH/UJfoXS5obcM
 eJ8hCX59/X2nPaviOoRnBTDIChQS7DzDId38+YqzIjtrA6qGIEVk7V8RHchrInEzFPB3
 6dnc7P4NQa5zNG1uvOSJmIf3ppNvREmVCpUg3UxB9YLQkavzePIDlaU/2je0QewVmjMT
 TCGEs/poxpTHPGOtWefVtDm3s62HvO/ot4AsaezJS+7ZhhLngNayahNmaE5DVMpFVHMC
 WawkF4gm232hEe58VAyktLFYpMENQlfFuQXMROoxu+xA1lYWjlJh7yK+sq7KWCjjzQR6
 3TPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716575204; x=1717180004;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ACsGTVIOK/ppBntCMcVlFeI9RerVNAJp7K3B2xFVbWE=;
 b=se2Rf7ytGnF1heAiGE6Lx/a9cqgraOpaaLAVABR8lFrjMpcfaoWu8xdQU3058JGJTI
 RsH5Sf6h2mASuQS3PGjuO28HgNnLuX3Mfxutki7/0OFmN4ctvnF5pFjqJSTuwxzGw7/C
 BhoXyu6BPxVZ81HVo6yE/Y/akvzNuU/jVsntAsOILplexbyUi9I1evYbOsiQ9C9SKY5X
 7wH+CbRLiWYZau8tfsQCsXiGVUI69jTT599GNTiOMEMPeaJn9RkLOVwT7V9b3+EiQQpk
 4JWbVVSei+rUxV7zlyLKZ/Qw0/tJKsXcg7VE9wGed7RAM9vaVrvG/6KIRFK5j7qsvfKd
 wu7w==
X-Gm-Message-State: AOJu0Yy5BWKESHeu9+0v0Y9Jo+25uljIP5I69FqSSwBuVcPFNovjQ5EO
 ohrcUN2lEe9Ptpz6nml3Xn8tNMo6sZyfAl1k/QLoTIfRw50bKDvTMroSlzd98F6NW5L7qX/tgqG
 Q1jNKl83RZa1yEfdul/zgcUzFhzXwJgRb300KYg==
X-Google-Smtp-Source: AGHT+IHXH2G0xA3QEEYeLYOxNHw9uX1TrsGD524VtjbNO7mJtX3Y3SbUizHwfl7zUYWwdO021+sv2QVwXpCv+Y2/7J8=
X-Received: by 2002:a2e:a165:0:b0:2e6:f7f7:772b with SMTP id
 38308e7fff4ca-2e95b256484mr28262631fa.37.1716575204002; Fri, 24 May 2024
 11:26:44 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 21:23:10 +0300
Message-ID: <CAEaD8JN7YmK28nyiMEwJSKLziFeCgtPeascz8a7CVJOt2Cjv_A@mail.gmail.com>
Subject: Re: [PATCH 00/15] UEFI NX support and NX Linux loader using shim
 loader protocol
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

PiBGdXR1cmUgd29yazoKPiAtIENvbXBsZXRlbHkgZGlzYWJsZSBub24tTlggY29tcGF0aWJsZSBs
b2FkZXJzIHdoZW4gaGVhcCBhbGxvY2F0aW9uIGFyZSBtYXJrZWQgTlguCj4gICBUaGlzIHNob3Vs
ZCBiZSBpbmRlcGVuZGVudCBmcm9tIHRoZSBOWC1lbmZvcmNlbWVudCBmbGFnIGFuZCBTZWN1cmUg
Qm9vdCBzdGF0dXMuCj4gICAoTm90ZSB0aGF0IHRoaXMgaXMgbm9uLWNydGl0aWNhbCBmb3Igc2Vj
dXJpdHksIGFzIG5vbi1VRUZJL0xpbnV4IGxvYWRlcnMgYXJlIGRpc2FibGVkCj4gICAgYnkgU0Ig
bG9ja2Rvd24sIGJ1dCB3b3VsZCBiZSBuaWNlIHRvIGF2b2lkIGNyYXNoZXMgZm9yIHVuc3VzcGVj
dGluZyB1c2VycyBvbiBmdXR1cmUKPiAgICBoYXJkd2FyZSkuCj4gLSBJbXBsZW1lbnQgTlggaW4g
bm9uLUxpbnV4IGxvYWRlcnMgd2hlcmUgYXBwbGljYWJsZS4KCkkgdGhpbmsgaXQgYXBwbGllcyB0
byBhbGwgbG9hZGVyIGFjdHVhbGx5IGFuZCBmaXJzdCBwYXJ0IGlzIHVubmVjZXNzYXJyeS4KClBh
dGggbnVtYmVyIDE1IGlzIG1pc3NpbmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
