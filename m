Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87EDFC369CA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 18:52:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5UL3-0003r7-7Q; Thu, 17 Apr 2025 14:51:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1u5UL1-0003q9-4Y
 for grub-devel@gnu.org; Thu, 17 Apr 2025 14:51:51 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1u5UKz-00061G-68
 for grub-devel@gnu.org; Thu, 17 Apr 2025 14:51:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1744915906;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BR0w5JVmOPioxeEkwX3HYhzK8fFFSjlUBd3Mssu8IiI=;
 b=V5RQhE+31WkhuiyOmEqXLxyEIQvoEgqiSeeeh6gH8ltYAAw/dSNXX9Zjut33xVJazxn2M8
 5fBRyc6MeD/Y51sOCajeDHACm2PHkdKg7Nh/swSAszuv7w2Nf7ku2CdAml6vcJEVKK6/Iu
 DvmwPmj2kKHhV9c2d/kc64M/YOz4iG0=
Received: from mail-il1-f199.google.com (mail-il1-f199.google.com
 [209.85.166.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-134-F5mSK0ytPbeHeRhiVVd9ww-1; Thu, 17 Apr 2025 14:51:45 -0400
X-MC-Unique: F5mSK0ytPbeHeRhiVVd9ww-1
X-Mimecast-MFC-AGG-ID: F5mSK0ytPbeHeRhiVVd9ww_1744915904
Received: by mail-il1-f199.google.com with SMTP id
 e9e14a558f8ab-3d81ccfb890so9721925ab.0
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 11:51:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744915904; x=1745520704;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=BR0w5JVmOPioxeEkwX3HYhzK8fFFSjlUBd3Mssu8IiI=;
 b=xSr9N+MnY5hp93Ttcb1q8bL51LUXk8tflhm+eBeypfAy99JWfjMVJu34wNsHVQ9kOk
 TEdZx4nr/WQum0Gipq274W22/gtQaWMFEADnjEz8owfbOxzilXjjwWmihJ5uEt15tPDX
 f4+g46iAQFLWZNl+41vjcOWLbLe7mi8+01NLTbUtVyiMcNLOFKz3NntqFKUVc5YnH1y+
 kE3EAPKcPvjRPsvq04aWUhMW58yLt2bG2bqQ2ayavuq04Wj/SfVYyys+Oxabq4mpz/gf
 TWZwwOe7/4pLHfRAuqCFFB6AY5eKthqMbIPWeTsM4cg/qLv9/YDeIWKzZsFYDC2HWjAJ
 S3xg==
X-Gm-Message-State: AOJu0YwcsQJyo2S6SE4oSQsDs4WUsO8UeY6Hby4jzUQ/P16c0239Iq7t
 GvLMmin/bfdd/Jy/eY7p9A1dJFPsjt1EnNxfyQq+MAR1cpkSu4uCpXFTMC8zL9/VbtyaHGv9l+m
 1512C1ncGkgBp8PhTrTgV6uNtF3K3fmUxfpo9YlUEOCkyKrRz
X-Gm-Gg: ASbGncughtdLngIvTr4Ew9+21l0VXxTfsZjKxOPM3WDjt8wGzCduVYMlwY1ed1oiKsx
 6yONRgPM7TWgDcbQQh0j3yoUnO1yvmH1zRiHvAwoqUyXMT9InU16Lgmg8mkztAtUiezx+SVarkF
 7jrPQ/xiwnNturd8SMy8Md34qk/q/SfPs7FbGJF3shJeydpbEHegj9KE0O2T4WKucwFjz0HJ2wr
 sBjC7IeF3B6SXJfr8k3M/EmQKR97XSB+mikyTDnT5hMXq4KC924V8Pp6scJ5oGgS/H7qkTOqisT
 7l9/9VI5KO/grEaPZic=
X-Received: by 2002:a05:6e02:b45:b0:3d4:6ff4:261e with SMTP id
 e9e14a558f8ab-3d889021a0dmr3873025ab.0.1744915904434; 
 Thu, 17 Apr 2025 11:51:44 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG5YX/yiVZivIo3N9uAKbRD/3Tbx0ZU8dcf9mmc/9LluxRgvTwwE8254oDcpC+lfJ+HYdPIvQ==
X-Received: by 2002:a05:6e02:b45:b0:3d4:6ff4:261e with SMTP id
 e9e14a558f8ab-3d889021a0dmr3872855ab.0.1744915904163; 
 Thu, 17 Apr 2025 11:51:44 -0700 (PDT)
Received: from [10.0.0.82] ([65.128.104.55]) by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f6a383345bsm78469173.61.2025.04.17.11.51.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Apr 2025 11:51:43 -0700 (PDT)
Message-ID: <1973de19-ff37-4aa5-9ace-2fc499ea5c4f@redhat.com>
Date: Thu, 17 Apr 2025 13:51:42 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
To: Daniel Kiper <dkiper@net-space.pl>
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
 <0e47cb04-542c-460a-a5b9-e9b0f3ef6c1f@redhat.com>
 <5c60155e-baa6-4a6c-a872-587397cf677a@redhat.com>
 <20250417183453.75qm4nt6otdktjij@tomti.i.net-space.pl>
In-Reply-To: <20250417183453.75qm4nt6otdktjij@tomti.i.net-space.pl>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kuu9wIDSgafeOez13MR36PFRnG-JfSMb88VMHmAlvQM_1744915904
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.133.124; envelope-from=sandeen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Eric Sandeen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Sandeen <sandeen@redhat.com>, grub-devel@gnu.org,
 linux-xfs@vger.kernel.org, Anthony Iliopoulos <ailiop@suse.com>,
 Marta Lewandowska <mlewando@redhat.com>, Jon DeVree <nuxi@vault24.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gNC8xNy8yNSAxOjM0IFBNLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gVHVlLCBBcHIgMTUs
IDIwMjUgYXQgMDg6MDg6MTJQTSAtMDUwMCwgRXJpYyBTYW5kZWVuIHZpYSBHcnViLWRldmVsIHdy
b3RlOgo+PiBDYW4gSSBicmliZSBzb21lb25lIHRvIG1lcmdlIHRoaXMgZml4LCBwZXJoYXBzPyA7
KQo+Pgo+PiBPbiAzLzI3LzI1IDI6NDggUE0sIEVyaWMgU2FuZGVlbiB3cm90ZToKPj4+IEdydWIg
Zm9sa3MsIHBpbmcgb24gdGhpcz8gSXQgaGFzIDIgcmV2aWV3cyBhbmQgdGVzdGluZyBidXQgSSBk
b24ndCBzZWUgaXQKPj4+IG1lcmdlZCB5ZXQuCj4gCj4gSHVoISBUaGlzIHNvbWVob3cgZmFsbGVu
IHRocm91Z2ggdGhlIGNyYWNrcy4gU29ycnkgYWJvdXQgdGhhdC4uLgo+IAo+IFJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IERhbmllbAo+IAoK
VGhhbmtzIERhbmllbCEKCi1FcmljCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
