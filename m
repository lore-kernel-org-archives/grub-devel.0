Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3464CC47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 03:15:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPwOj-00059R-Kr; Tue, 16 Jan 2024 22:15:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwOi-00058x-Ds
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:15:24 -0500
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwOf-0007HP-5r
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:15:24 -0500
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2cddb2c2b54so15347031fa.1
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 19:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705461318; x=1706066118; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=D/lqaqh20J6rYh5tgGQ+yGFBUKae9xvqjz9TGJGJEu8=;
 b=F4n7XrHQZIKTs5y7E2PodLF7rHcfqXJTVjjs6lqBEnWHw3jJP2jWZrydGeI72n4upF
 MI4NgQKHz/XI3dZdZyDAYV6W2hU8wXC2AQsD3Dyc2ZNS0091/FyWNO3J+FeD4WcdVFnD
 oIRuNr6OJvQkV1GYOwNSCiwXLn8T+CCjYLwOet9te4qwhMXW/5kGYWm1nfJt+v2k4B21
 8caWl2icRbtV8vnb1fS+jZftqyp4SbREtnZb6B01F/vC/AYw9qMZ7FQV32hAhcIl1SEZ
 G6CGSgQFK8fxi6768fvp5Pow/n4GxU0aOTwPfA4rbRlhflzKZj651jzk8WfCGsYQyZJX
 CwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705461318; x=1706066118;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=D/lqaqh20J6rYh5tgGQ+yGFBUKae9xvqjz9TGJGJEu8=;
 b=Umhkjh+K4UhoVVGg/XdaA4JZzdAvrr+rJhIWp/h4CGRFvQqUxtOHUxdUzXI+uToCVT
 ZgnCQ61LYjVsrKB7AZ1xq+Z0BaRdfrUyT78wVDN32j4P8KZppCk+B30ln7tLBvpyeIds
 BXA/xJyP1ZCdOgck1UbcpRjAO/EQ/hVI7T4P6ZI1o7hyTkmDukUwVwz14m67mjplb5pm
 yl6x/6nP5YSiR0NTTCgSA7mZKz5U8qm63HqEWBehg7jHtpywju1XeGzwK08FB8EZL8wK
 mAYPss4yeV4s3pZFyHWXW95SECgM7aKy88nTI67D1sDX2qxz3o4IYb6FlWRpkrcr+3Cb
 xV9A==
X-Gm-Message-State: AOJu0Ywq5vcjThYaupYYl4nb9Z8W/yE4MTEkPLdsHlIfG/8eFvWaNfpf
 5MPVhQ6yrRSL92kJ+FawVeVlSIdMctYPNrvrUMFQRUcJ+KuZe4J6
X-Google-Smtp-Source: AGHT+IEQ61F3bjByuMdNHnNs3julVGC9c9jO3ae3P6nEKAZcyf99dPNurCpNEXFvmhs6RAtB4VC5cWgD2tdqd/qyGD0=
X-Received: by 2002:a05:651c:10c:b0:2cc:eaf4:4f82 with SMTP id
 a12-20020a05651c010c00b002cceaf44f82mr4121352ljb.26.1705461318088; Tue, 16
 Jan 2024 19:15:18 -0800 (PST)
MIME-Version: 1.0
References: <0bfa8061-1bae-4c30-a746-333919629228@plouf.fr.eu.org>
In-Reply-To: <0bfa8061-1bae-4c30-a746-333919629228@plouf.fr.eu.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 06:15:06 +0300
Message-ID: <CAEaD8JPkP8OsOKM2-rB5G+Uq0fEFLRr_JvLOn=NXLXc6Ya+dug@mail.gmail.com>
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Conditionally show or hide
 chain and efi menu entries
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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

PiAgICAgICAgICAgb25zdHI9IiQoZ2V0dGV4dF9wcmludGYgIihvbiAlcykiICIke0RFVklDRX0i
KSIKPiAgICAgICAgIGNhdCA8PCBFT0YKPiAraWYgWyAiXCRncnViX3BsYXRmb3JtIiAhPSAiZWZp
IiBdOyB0aGVuCgpUaGlzIGlzIG5vdCB0aGUgcmlnaHQgY2hlY2suIE9ubHkgInBjIiBwbGF0Zm9y
bSBzdXBwb3J0cyBjaGFpbmxvYWRpbgpib290IHNlY3Rvci4gQWxsIG90aGVyOiBjb3JlYm9vdCwg
cWVtdSwgZW11LCBpZWVlMTI3NSwgeGVuIGFuZApub24teDg2LiBUaGUgb25seSBvbmUgd2hpY2gg
bWlnaHQgaXMgeGVuX3B2aCBidXQgdGhpcyBuZWVkcyB0byBiZQpjaGVja2VkCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
