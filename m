Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ADBBDC4345F
	for <grub-devel@archiver.kernel.org>; Mon, 15 Apr 2024 09:46:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwIuM-0006gq-69; Mon, 15 Apr 2024 05:45:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwIuG-0006Yn-PO
 for grub-devel@gnu.org; Mon, 15 Apr 2024 05:45:46 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwIu3-0006qU-G8
 for grub-devel@gnu.org; Mon, 15 Apr 2024 05:45:44 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2da888330b1so7891991fa.1
 for <grub-devel@gnu.org>; Mon, 15 Apr 2024 02:45:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713174329; x=1713779129; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=GKR/EoY2gU0sftR4t4JTvujLVhBuWc4bV/eQwJ7XbCQ=;
 b=O+H9Vodqwj0GntFj11NdaRxywXV0u7/vtUOI+0YO1NoJhQ7IIXzk4fOjEwSK+JvQnE
 gIZF7Rdt8F2JXdyfI5J9WxFgpGZcYyRoEJH5YBBMuqHdJkUzsSAT4r+0/q3rk4QU9iEu
 XXX7PLZqCGKzp0rgUjSXYFnqYJkxvTVcYhcNvGgqaxTB17/JdsUpBnOsB3gLQRIhCHhV
 xPpVrhy+WgIJ5RAFzMGnUfDK6Cbbbi6anD4bPjsdIAB0i2Yrmrdn7VQYx5R0z5+pEnK0
 h9WrKWSO3ozXGVq9cZZoe5gEvVfrTFR+oqiIiZjjZllIy+8TaHcetBDa769efMDEXmMH
 CFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713174329; x=1713779129;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GKR/EoY2gU0sftR4t4JTvujLVhBuWc4bV/eQwJ7XbCQ=;
 b=qwQuHcpN5dWQAv863Suhk5wMiAm9U/T57nQw0l2VaJCNALgN4Nbt2fv5x/l01UwXwj
 VbOUKHFfeTBUwoiyNQcKAWviosuE5DPl/f+CP61jcudFMgbTna8DZSTiMOuQ1X1t9Pjd
 LoxeF7ti/GHjSmNyKJanowHM+P2GObBOFcHxCwHwE4dpnpS1txViPzREty2i2Q0xEqYG
 bejnOvcWsC4gNsbK6AP/5g57zJjLaBWl/hPQ4YNDJj+hXWMPJIu8i9bBN2k3PMO7fztg
 Sl+6gZ5TUsJ5WufKiSKPO68/An++feOngZnk1RyYFqKZTimrzJdijuhO9IeF+upGtBhv
 Gzuw==
X-Gm-Message-State: AOJu0Yxb+sRFRxEiBqytrZJfXSc+C76qOdiN0iPEbLFr0mHDnImaJIAQ
 hC+m+3r734sjXRPfPFuLKGX0u3mP02meBv5xqvOelRSEHZHDDOb4nzwK70DA1melgIZ1Ez71S7W
 w
X-Google-Smtp-Source: AGHT+IEctBdy/AXblz8bTCUfft5ZH61R1kHAKPwA4KjtbP6uQS0lvk1U+o2/D1Ti1pQglfkPvVDedQ==
X-Received: by 2002:a2e:a99e:0:b0:2d8:270f:9764 with SMTP id
 x30-20020a2ea99e000000b002d8270f9764mr7300970ljq.40.1713174329165; 
 Mon, 15 Apr 2024 02:45:29 -0700 (PDT)
Received: from GaryLaptop (111-240-141-175.dynamic-ip.hinet.net.
 [111.240.141.175]) by smtp.gmail.com with ESMTPSA id
 q6-20020a17090a304600b002a55d8a99d5sm8162082pjl.22.2024.04.15.02.45.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Apr 2024 02:45:28 -0700 (PDT)
Date: Mon, 15 Apr 2024 17:45:24 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v11 00/20] Automatic Disk Unlock with TPM2
Message-ID: <20240415094524.csybbn4ojci44k4f@GaryLaptop>
References: <20240412084000.4864-1-glin@suse.com>
 <42b4e232-a08b-46fd-8ee1-13448b1c7660@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <42b4e232-a08b-46fd-8ee1-13448b1c7660@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22e;
 envelope-from=glin@suse.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTIsIDIwMjQgYXQgMTI6MjQ6MzZQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3
cm90ZToKPiA+IEdJVCByZXBvIGZvciB2MTE6IGh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIv
dHJlZS90cG0yLXVubG9jay12MTEKPiA+IAo+ID4gVGhpcyBwYXRjaCBzZXJpZXMgaXMgYmFzZWQg
b24gIkF1dG9tYXRpYyBUUE0gRGlzayBVbmxvY2siKCoxKSBwb3N0ZWQgYnkKPiA+IEhlcm5hbiBH
YXR0YSB0byBpbnRyb2R1Y2UgdGhlIGtleSBwcm90ZWN0b3IgZnJhbWV3b3JrIGFuZCBUUE0yIHN0
YWNrCj4gPiB0byBHUlVCMiwgYW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3Ig
dGhlIHN5c3RlbXMgdG8KPiA+IGltcGxlbWVudCBmdWxsIGRpc2sgZW5jcnlwdGlvbi4KPiAKPiBZ
b3UgYWxzbyBuZWVkIHRvIGV4dGVuZCB0aGUgZG9jdW1lbnRhdGlvbiB3aXRoIHRoZSBjb21tYW5k
IGxpbmUgc3RlcHMgYW5kIGEKPiBJTU8gdGhlcmUgaGFzIHRvIGJlIGEgd2FybmluZyBmb3IgVk0g
dXNlcnMgdGhhdCBzZWFsaW5nIHRvIFBDUnMgaW5zaWRlIGEgVk0KPiBpcyBkYW5nZXJvdXMgc2lu
Y2UgdGhlIG5leHQgcGFja2FnZXMgdXBkYXRlIG1heSBicmluZyBhbiB1cGRhdGUgdG8gVGlhbm9D
b3JlCj4gVUVGSS9TZWFCSU9TL1NMT0YvLi4uIHNob3dpbmcgZGlmZmVyZW50IFBDUiB2YWx1ZXMg
YW5kIHVuc2VhbGluZyB3aWxsIG5vdAo+IHdvcmsgdGhlbi4KPiAKRm9yIGJhcmVtZXRhbCB1c2Vy
cywgaXQgc3RpbGwgY291bGQgaGFwcGVuIGFmdGVyIHVwZ3JhZGluZyB0aGUgZmlybXdhcmUuCldl
IHN1cmVseSBuZWVkIGEgcGxhY2UgdG8gbm90aWNlIHVzZXJzIHRoaXMgc2l0dWF0aW9uIHdoZW4g
dXNpbmcgUENSCjB+Ny4KClRoYW5rcywKCkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
