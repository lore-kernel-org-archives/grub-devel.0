Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 668FDC87FCC
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 16:33:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhWDm-0003EN-Ti; Thu, 31 Jul 2025 12:33:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1uhV7c-00089X-39
 for grub-devel@gnu.org; Thu, 31 Jul 2025 11:23:08 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1uhV7Z-0001eM-M8
 for grub-devel@gnu.org; Thu, 31 Jul 2025 11:23:07 -0400
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 89D123F686
 for <grub-devel@gnu.org>; Thu, 31 Jul 2025 15:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1753975378;
 bh=SViPrpXts34mHLboGrjKlF6YbzwLBhtZKt1K8MSvCSw=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=Ad0ZvgwdiXdbZD6mw97LzR+o5gg8OZ+exqcLyw/fZ3Or3DKQAXkBruAnWseCY+MD+
 E7zpFItmOPRFE0b5yMgGKg6I7VTMCsn+EifuungangxRD5OSWXNHBc2S7RWbqaVR66
 NDdCl3p2BUKfNtCNGEFC9ysk64bW9ji2B2h2wr0hbl8wvUrn9pRio4R/6It5vMHf0p
 Kz0klqzbWghpPVEKej1hEjEL2zmR4rAJyO/sfsXkOnB+/wZI/i5/maA4DuzyxJrN46
 /UqVCJyvZB+nNsbOLk48ZXcIg1dW0t7GgjPahVuAyzNmH0hTuLWfx41z6N+VmdVWDD
 r3bYtgq7/fl8g==
Received: by mail-ed1-f71.google.com with SMTP id
 4fb4d7f45d1cf-6155b4544bfso1179164a12.3
 for <grub-devel@gnu.org>; Thu, 31 Jul 2025 08:22:58 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753975378; x=1754580178;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SViPrpXts34mHLboGrjKlF6YbzwLBhtZKt1K8MSvCSw=;
 b=Nw6weUBwYQZVP/aFJ3LxR1ORYT1FjWulpcVPnGyYFVxNNpqwig7LJxlMw7QnEyFsqp
 i9wodKZ4H07YcuCqb0abWJyGdkDP+IwXUAh6o9TUQwGorN2AB3Eq8ARFF6pbIfkXgE7D
 HvTK1oYYZhL9PEZElHqWxCSiFXoRZbMK0t0yHRjjt6ItAU85HJg8bixfQA7+6IPMQfAQ
 F5KWQMVkR9c6gG/7qWyZ8yDroq3gzjLWnJZe1VMGnlL4WNoqVaXIBt+kxiv74hJnczRo
 55b85RAQXUutqEuzXf3/rkaagGbem4a0gcLfSY/dYGNbeQdWhFZF754kHmyJhcCrKuCs
 kL/g==
X-Gm-Message-State: AOJu0YyqZFkqmR6wY5/aDBQ54SOozXpW9iUa+8r1FLMpeF2Tzr0RtS3u
 1fIc2X6Rg0OCnr5yHf5hXBw0SvpIotHLMvZ1XJROW4+IBSKmQK0F5Ywd9M6vDmqmFu2pjJEQ8x1
 xGX6bDnNXP7sZzYZY7on+Mcd9WMCV7x6TQGtubAtf6QOnkYsE7hIh1LbRczxuwjr6d2ebhT3lnr
 9mRs2hSm/iOsIMbItYAPn38zxnTjTbh7ynZlXdAvWiUbNObJb6fp4=
X-Gm-Gg: ASbGncu2bhidb81O0vsNnOytNA8Q19jeagEJ6o8qn61jOfqA9dySUPqS1g0qiwG8hfK
 4sIwJ1cKEJIorFcIcxpxZfMqfXaVH360w6cl7AasQ+qb7DyKXlvNQ06xHmJu/d+/M4SptUza7/t
 Qizzb3GpWdWuZKG3itLZsD5uPDlthJ
X-Received: by 2002:a17:907:3ea9:b0:af2:42e8:ad9f with SMTP id
 a640c23a62f3a-af8fd9787f2mr909161666b.39.1753975377706; 
 Thu, 31 Jul 2025 08:22:57 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHEYEZlpOFHCDbX8FnY3tBtU69k4TuShrqly/8FGpV1qMnzmcPzpS3jGOum+o0HwuXARo7PWtMvziayK+8+KkI=
X-Received: by 2002:a17:907:3ea9:b0:af2:42e8:ad9f with SMTP id
 a640c23a62f3a-af8fd9787f2mr909158366b.39.1753975377228; Thu, 31 Jul 2025
 08:22:57 -0700 (PDT)
MIME-Version: 1.0
References: <b24eb5f19d0b36d2594d146117166bb5@hamtam.de>
In-Reply-To: <b24eb5f19d0b36d2594d146117166bb5@hamtam.de>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 31 Jul 2025 16:22:45 +0100
X-Gm-Features: Ac12FXyRhIJ6V0RR0lUWAAzou0xdKVpz7D_E1ZDkwCvvMZxFzVhx6HxZmBjggCk
Message-ID: <CAAfJHtpn7vy7hfqxChNVj--NuE6jjr6EJP=kz1sQ_zV6_AazgA@mail.gmail.com>
Subject: Re: Status of [RFC] Add xHCI support
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SGksCgpUaGVyZSB3YXMgYW4gZXhpc3RpbmcgWEhDSSBwYXRjaCBzZXQgcG9zdGVkIHRvIHRoZSBt
YWlsaW5nIGxpc3Qgc29tZQp5ZWFycyBhZ28sIGlzIHRoaXMgYmFzZWQgb24gdGhhdD8KCk9uIFRo
dSwgSnVsIDMxLCAyMDI1IGF0IDM6MzPigK9QTSBNYXJ0aW4gVGhvbWFzIDxtdGdydWJkZXZAaGFt
dGFtLmRlPiB3cm90ZToKPgo+IEhlbGxvIGRlYXIgR3J1YiBkZXZlbG9wZXJzLAo+Cj4gTXkgY29s
bGVhZ3VlIFdhbGRlbWFyIGNyZWF0ZWQgYW4gUkZDIHRvIGdldCBYSENJIHN1cHBvcnQgaW50byB0
aGUKPiB1cHN0cmVhbSBHcnViOgo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwv
Z3J1Yi1kZXZlbC8yMDI1LTA1L21zZzAwMTAyLmh0bWwKPgo+IEl0IHdvdWxkIGJlIG5pY2UgaWYg
d2UgY291bGQgZ2V0IGEgcmVzcG9uc2UgdG8gdGhpcyBSRkMuCj4gV2UgYXJlIGhhcHB5IHRvIG1h
a2UgYW55IG5lY2Vzc2FyeSBhZGp1c3RtZW50cywgc28gd2UgYXJlIHZlcnkKPiBpbnRlcmVzdGVk
IGluIHJlY2VpdmluZyBhIHJlc3BvbnNlLgo+Cj4gQmVzdCByZWdhcmRzCj4KPiBNYXJ0aW4KPgo+
Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnVi
LWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
