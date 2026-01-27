Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD5ADD19511
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 02:06:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkYSX-0000A0-9o; Mon, 26 Jan 2026 21:05:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vkYSU-0008VR-AR
 for grub-devel@gnu.org; Mon, 26 Jan 2026 21:05:35 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vkYSS-0003sS-Es
 for grub-devel@gnu.org; Mon, 26 Jan 2026 21:05:34 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-47edd6111b4so58734235e9.1
 for <grub-devel@gnu.org>; Mon, 26 Jan 2026 18:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1769479530; x=1770084330; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xLsD+IVyt5C70MgmZLa2HWJvh6FVsjNP6vW0NI7ntfk=;
 b=ZwIxfYoLt/KP16KbrRb6iN1jXhi1Zx6tF5sturL7eCTFtbPJwpq4QkFabxlVrd0fKz
 mX+fB8FsEEh8CBmDSFq4HZDdmZADeStMR8MVZtx5K0M6Cq/QWQmU0TLyVZJ27tCxU1fR
 Iz1V+Ws2Ys6TQtRkvREuuUUxA5g9Et6enQ2ON0urWv+GBy0/5Fg917j8B9WDiVrytVst
 3i851i+ZguM7s52HiikjYi2jLpdyrdGI/qoAPyC5jdSYBLaXSRDLs/Nah/cAvGHD88ie
 EBCODliDk2WqDKL2S0CooHSQE+t6GnPhVe8jG9ajvK6DvjPMTCE2LJajBpvNKK0LLSza
 78Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769479530; x=1770084330;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xLsD+IVyt5C70MgmZLa2HWJvh6FVsjNP6vW0NI7ntfk=;
 b=WstD6hMMcerbO6R8nbTPH1wyZ6Rfe08jH52TBzwYonRWQlxzxnwf67kdN1WhyKClWf
 ptNTEDQg4QRVKjppgsRHDiXww+Boj/P9W/nd1zuuuMDG8o/NHTaopDIYPmLd/i0t7yvl
 kr9ErEyO7mxY9EKz/dzwKgiD7p2al0eeLrBGeStli5SfadRWKgiS3qFxFVQR7ob6lmCb
 QBTAr15CJTz6oVgwNSToBsGi89D4U5aakMll76gUhtb5N/0aekfdGC8XaqLg3tYm0fUd
 COFdCEhQiIH+AJM6/voTab0MYBKWoHXHSM6rbRKYC6cGP2ZfUoAad6r4ybUuJCzYHkno
 klcg==
X-Gm-Message-State: AOJu0Yya+srA/DnDdJ8uMXEhGSg2OsF2DzDIabDGNIDZnhMTE/lcAvHV
 0zAM9bDUdHaA+kfyUwIAEyOoT1Gb57EJc5hlWT0Sj74FJmeJih1BQriJ8/EdoqVZBAA=
X-Gm-Gg: AZuq6aJOTdtTOQIpE/nE+LGnBD7rZQ37UrDjlqakbEowQIp8tD5xZqt3jjYfsB5kZJU
 JAFqJkWQYxa7f9Id4K3TNBNeLI4UH7o8wpF+TvuHb8J+5sS2zUd0QZzL1VMbpI0V3CVRUPAVaQr
 mf0QnJgB7ZZYxJn7lvEvGAY7u9baexRkEOSR0n+ygdwaRknf+437t0Pd0rXwjLCNSs0ahqfWSVE
 bDmqYqd0+QhVIgyQ04Tk8DVDOtQzp9BRBNMo82csVXukjFo/Bor+kB+aTgSHHMdnXN3kZINIV1y
 WKGAV99dbrSIKRcMKfJzjo2ErLHw5Hiwi+6i2XZpGsjT1UeiQS9QJfCQdrJN2YPUQlppIeN46n9
 b3cyd+UgcwtIB5Pzy1k/WWQ7hUaNFbHBLUjHrcohWTzZIgOyVd+PBoY7xbdirQoa/ulmgXyfhX2
 pDqMebMdH4uhSNvRbdztqt/YiCyYG5BOVjOjgqvjgfOMt6hKMyk7Q8ORVz+dByVXy2f6lJU12UV
 5ihcdA=
X-Received: by 2002:a05:600c:4746:b0:47d:6856:9bd9 with SMTP id
 5b1f17b1804b1-48069c55575mr1426035e9.23.1769479530421; 
 Mon, 26 Jan 2026 18:05:30 -0800 (PST)
Received: from localhost
 (2001-b011-300c-180a-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:180a:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-823186448a7sm10277146b3a.14.2026.01.26.18.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jan 2026 18:05:29 -0800 (PST)
Date: Tue, 27 Jan 2026 10:05:27 +0800
To: Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH] 00_header: Omit loading efi_uga on non-x86 EFI platforms
Message-ID: <6j3deqqbfcfzuzcuswydpkshu4vhdd3jlkvf4en3xicgsnfurm@egyxfemxmomt>
Mail-Followup-To: Gerd Hoffmann <kraxel@redhat.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20260126081924.271609-1-mchang@suse.com>
 <aXc8h9HUaxSRsq1i@sirius.home.kraxel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aXc8h9HUaxSRsq1i@sirius.home.kraxel.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32c.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKYW4gMjYsIDIwMjYgYXQgMTE6MTM6MTZBTSArMDEwMCwgR2VyZCBIb2ZmbWFubiB3
cm90ZToKPiAgIEhpLAo+IAo+ID4gSG93ZXZlciB0aGUgZWZpX3VnYSBtb2R1bGUgaXMgb25seSBl
bmFibGVkIGZvciB4ODZfNjQtZWZpIGFuZCBpMzg2LWVmaS4KPiA+IFRoZSBzY3JpcHQgc2hvdWxk
IHRoZXJlZm9yZSBjaGVjayB0aGUgQ1BVIHRhcmdldCBiZWZvcmUgYXR0ZW1wdGluZyB0bwo+ID4g
bG9hZCBpdC4KPiAKPiBPciBqdXN0IHJlbW92ZSBlZmlfdWdhPwo+IAo+IHRpYW5vY29yZSBoYXMg
cmVtb3ZlZCB1Z2Egc3VwcG9ydCBmcm9tIHRoZSBzb3VyY2UgdHJlZSBsYXN0IHllYXIsIG5vdGlu
Zwo+IHRoYXQgIlRoZSBVR0EgSS9PIGFuZCBEcmF3IHByb3RvY29scyBhcmUgZGVwcmVjYXRlZCBz
aW5jZSBVRUZJIDIuMCB3YXMKPiBpbnRyb2R1Y2VkIi4gIFVFRkkgMi4wIHNwZWMgd2FzIHJlbGVh
c2VkIGluIEphbnVhcnkgMjAwNi4KPiAKPiBodHRwczovL2dpdGh1Yi5jb20vdGlhbm9jb3JlL2Vk
azIvcHVsbC8xMTIwMAoKVGhhbmtzIGZvciB0aGUgaW5mby4gWWVzLCBpdCBsb29rcyBsaWtlIGEg
dmlhYmxlIGRlY2lzaW9uIHRvIHJlbW92ZSBpdAphcyB3ZWxsLiBIb3dldmVyIHRoZSBwYXRjaCBp
cyBpbnRlbmRlZCBhcyBhIHF1aWNrIGZpeCBmb3IgdGhlIHJlbGVhc2VkCjIuMTQgYnJhbmNoLCB3
aGVyZSBlZmlfdWdhIGlzIHN0aWxsIGEgc3VwcG9ydGVkIG1vZHVsZS4KClBlcmhhcHMgYSBzZXBh
cmF0ZSBkcm9wIHJlcXVlc3QgdG8gZHJvcCBpdCBpbiB0aGUgbmV4dCBHUlVCIHJlbGVhc2UKd291
bGQgYmUgYmV0dGVyLCBhbmQgd291bGQgYWxzbyBhbGxvdyBtb3JlIHRpbWUgdG8gY29sbGVjdCBm
ZWVkYmFjay4KClRoYW5rcywKTWljaGFlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
