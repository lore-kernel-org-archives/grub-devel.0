Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09E95CCD187
	for <grub-devel@archiver.kernel.org>; Fri, 10 Oct 2025 22:09:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v7LI1-0008KL-52; Fri, 10 Oct 2025 18:08:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v7LHz-0008K9-OJ
 for grub-devel@gnu.org; Fri, 10 Oct 2025 18:08:39 -0400
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v7LHw-0008EV-OD
 for grub-devel@gnu.org; Fri, 10 Oct 2025 18:08:39 -0400
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-7bb79ad6857so1465744a34.0
 for <grub-devel@gnu.org>; Fri, 10 Oct 2025 15:08:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760134112; x=1760738912; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vyjE05SGsCmSpYb+E3Roksw2OWkrNS6QRIwPcM3CBA4=;
 b=VudoRLsNDlhhMFOjudp7FF8/xWERgVACUv+fuWlkrkELfZH1XDq3y7G3fXyc3HDf7b
 q9EXl+GgvbUaIftfo7Ux4OL2tXAcvf7FfKVkdj8O5svZl6l7pwoZ5C/F7zV9elHL8R9r
 WIM0jAcjfdKXvaHz2xI5xwV8UGTlaZv06uRtGcrXxAtbAtv7pqK2tM0pSmnHKJrqsGX/
 3UxtCedxcy1An7C+24l+2zKlA+Wlw4fijL0OQAq+mVn2PW8cha08nyavBdqKn43fv8Mj
 1YShYey8ncyQwQ8JxsWCYQVq3wE8QEg69LXCu5bW1RWn2vhWW87l6YpJdPFS7nVSVOTb
 FykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760134112; x=1760738912;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vyjE05SGsCmSpYb+E3Roksw2OWkrNS6QRIwPcM3CBA4=;
 b=OLENeZZV6QuelX1QbZJvJGKFXELrBNpBmw79m3sMov+YtVMninueVv8sXLTTJp6bQ/
 Qt3+aHQNY1444/YYebR3fmviO6KQbH40ScKaqttBbJ3YasaAyqVEyagrwEE8CTTgqaDD
 zhQc4PvVHe7tTe4Ke7r7TC1SnNhBqwj2BZI7oC8Rivv+D9KreY8jHvqSpQ4XGuN734vk
 +y5Oi66hKUWy7AQbT/9/14sGSMVpSk8bnIE/kVDxa+fekPkfqeQhe8JBPpqQqhJ03Z4g
 Ta6NIMu6qKj8LmNtY8bMegREQ7/ydW4uIzm2+E7ZGWygFdMhGY8SeoOtH56UuNpwUYbe
 Xmmw==
X-Gm-Message-State: AOJu0YwNVupIxwwFCKkLTjeIYDk4LpDXvmhpx/SkT5lVtnBbCg6cXh5+
 XyYoLFFzJ7ZeNYD0CE003RFAw4BljaGHUVCiRfosHlAem0dYTS2wejv00JhHVYLAjmEBgMK+7Iz
 jEAVMzuB9N5mRrzVDssDXKonjda6GLw4=
X-Gm-Gg: ASbGncsEnmcXpidz9wXi3SxhWg3RJBhJJOK9nqUfppos/p9SRFGEmAWQD8bv2hX7dAr
 d4pExUgsVRSfOUOfwtB76bM6mJeyzUfYx4tLBKuFt4M+yU3O27CnZLJmd9smCTQWNMME2ujdQ5c
 8bJGp+EEnEcPsxMn2U+cKY2osUxGqjT3I+07KZ+z+ndLeTkVplqKNuoLZfAMrDPv/xukiMYGX1b
 pj83z4CNOgMs0i0ahOOZxey1KtJO+QvAmTVljeLJRXoZjWPbWG0KgUkinp2Tylbzx7dAc8=
X-Google-Smtp-Source: AGHT+IEfs4x59FhyErN1uigNHHsluI8ZfygcUicadFGfHnWqjLY0FTgBYa8mGJKXR7Qdj9W2nSzDMQYKyJ6+UCq5VuU=
X-Received: by 2002:a05:6830:6318:b0:745:a2e5:6c9e with SMTP id
 46e09a7af769-7c0df7e4697mr7409212a34.18.1760134112552; Fri, 10 Oct 2025
 15:08:32 -0700 (PDT)
MIME-Version: 1.0
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-3-mchang@suse.com>
In-Reply-To: <20251009071845.318828-3-mchang@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 10 Oct 2025 18:07:56 -0400
X-Gm-Features: AS18NWD0sntc_SSx8R2WG-OPo59Q1KkUegyUuCBItzM4v4piyI49gM1Vc-SNIjk
Message-ID: <CAEg-Je-rAr2rXPfb0e3vjre=mptvuR5uMSpQZ+mEorXZX42QNg@mail.gmail.com>
Subject: Re: [PATCH v4 02/12] tests: add z modifier printf tests
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::32d;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x32d.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgOSwgMjAyNSBhdCAzOjE54oCvQU0gTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPiB3cm90ZToKPgo+IEFkZCB1bml0IHRlc3RzIGZvciAlemQsICV6dSBhbmQgJXp4IHRv
IHZlcmlmeSBzaXplX3QgYW5kIHNzaXplX3QKPiBmb3JtYXR0aW5nIG1hdGNoZXMgc3lzdGVtIHNu
cHJpbnRmLgo+Cj4gU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29t
Pgo+IC0tLQo+ICB0ZXN0cy9wcmludGZfdW5pdF90ZXN0LmMgfCAxMCArKysrKysrKysrCj4gIDEg
ZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCj4KCkxvb2tzIGdvb2QuCgpSZXZpZXdlZC1i
eTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgoKCi0tIArnnJ/lrp/jga/jgYTjgaTj
goLkuIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9uZSB0cnV0aCEKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
