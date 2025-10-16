Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DDC81CCD194
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 07:08:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9I63-0003lH-GZ; Thu, 16 Oct 2025 03:08:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@gmail.com>)
 id 1v9I60-0003kr-58
 for grub-devel@gnu.org; Thu, 16 Oct 2025 03:08:21 -0400
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <safinaskar@gmail.com>)
 id 1v9I5v-0000bQ-Is
 for grub-devel@gnu.org; Thu, 16 Oct 2025 03:08:18 -0400
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-63605f6f64eso329124d50.1
 for <grub-devel@gnu.org>; Thu, 16 Oct 2025 00:08:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760598492; x=1761203292; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uZ8FxONCdnjRcSAJdUWOl+dNQiXOTSwgQhbh5QFqHK4=;
 b=OCKYm84RIRwj/ISztvT+gZBYcRPJiw5dheJsC7OzkRsl8s/u6lIaGPE719v2GDZBME
 p7fvn51mDhmHi956d1c3Gsy0vN3DJqWse7vQgaKmI1ZZYVDHVfD2BitWjwkYViC+x7aT
 g8VTgyHDRI9T5nAh7UkHFmm0IQnnE6WvhVVblZR6+QB3FBamEO6t/IzXK0ZfCBK8/y2O
 ph9m/gvJ3hwMjwO878GETEiMUWv9Q6iv2okmOFaddHzi0yZwO0pbe9NNgfehTE1VcVT/
 kSntttCK83j2CjMcp74D5wN3ej3fLpDoOtQ44KRt8CPFSBVW9iRKqeAnxqVsHAMeu/ro
 EodA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760598492; x=1761203292;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=uZ8FxONCdnjRcSAJdUWOl+dNQiXOTSwgQhbh5QFqHK4=;
 b=MCmR/yVQJAd1k8R9iaO7bo3Rh6FEXPyaQkM7TGGgQYN7LfP6eqHNILRU0/0ooH4Kbx
 F/lIaDH8kx8qZKikeLxUiiHG7kvjWCkmvA9S7jOVsvyKNSlqDfAoFYdzKADxoj3lL5nU
 3pM+zGUEgyDVT9xcMaY3Nkk3fzqIAkghayHJ/8AdKDL33Bud+YzraioqRHLLvrNVzmG1
 3afvluarxyltlIWlxTI/B5f63G9Dn9A7N5zp5J4akuhFKsYZ+YzCvEtEByv6NzPuQLUY
 O0oBluQAja3Tn2mRQ7QGI45n3yStC7cPCm6afWaQEBgtRYKXHa9qt+kw28DvOO7z3g2M
 uLSQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCU/2B+7EzTQSl7qtzoXjFKhTZ72hqOu7GjuXwF2kylEVhoHhnAsRTlW4d7P9qIe+5QBVlaUgwrUkKDQ@gnu.org
X-Gm-Message-State: AOJu0YzfNnnOQ5ABqijhasBtO6nYpc1FUh1VsBnXCdTdNo6JwpS6h8MZ
 B2SbfFX+moKrDTLH6FoioctX93gN/SYpvu3qSCyrHIfCsFFHJmVR+sOcO6haE2vOcccjFjkyBWf
 W64jYSnW+Kk0HbaGIt7l27YXxgQZMJts=
X-Gm-Gg: ASbGncvZ65MoMvDGcv7DMfSxJKmr8Q82FQCznb7g5IUNjNdsnhdmfQKhCTwpJRRqXDb
 QWMZSJlsGfE86tNVwrJb6btnBXz5V0tk3c856cVgthhygs5CqaTHsQYJIFZXdl46cHw2EI5Td0E
 oY4tz7sHONISOk4TFpxrT2kfzz/WzxHvwnrKzpMrSelOT0FlkElRShu+HLwlTs/ql08N8MnNvF6
 PCESfNaZ5TlxX8ni6Whqp4wFgiyivGWvTOdTMmJnS9WL7ez5buVWJSXFUkxNMDhVrutcQya0yE=
X-Google-Smtp-Source: AGHT+IFMh9bMf4UPG1Wrk1kDdcQyKQ1xxh6y+aks5Hi1gx4xkgzMWuDAxBa/9n6tTnYJd9hSQVvo5wWfttmzUJBE754=
X-Received: by 2002:a53:ebc5:0:b0:635:4ecd:759f with SMTP id
 956f58d0204a3-63ccb8dadc5mr23046116d50.45.1760598492406; Thu, 16 Oct 2025
 00:08:12 -0700 (PDT)
MIME-Version: 1.0
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
 <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
 <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
 <3boqeafidphhrxmbzc7ojp6a4ezwdcoxphjcwpaa2jlhgdpwkz@he4xf627vqik>
 <aO/Qhqoa4lclO7F6@tomti.i.net-space.pl>
In-Reply-To: <aO/Qhqoa4lclO7F6@tomti.i.net-space.pl>
From: Askar Safin <safinaskar@gmail.com>
Date: Thu, 16 Oct 2025 10:07:36 +0300
X-Gm-Features: AS18NWCm4sgGAnWzLw-qssSQEgQPGYXb6PRgDuDGl5pX_RlBuhhSTRzfvAEvjvk
Message-ID: <CAPnZJGB_w9ZUjowHHfiPz-UuLWzyk3LDcNu78UpOkov+ugjkxQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Gerd Hoffmann <kraxel@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, 
 Andrew Hamilton <adhamilt@gmail.com>, benh@debian.org, bluca@debian.org,
 kibi@debian.org, safinaskar@zohomail.com, phcoder@gmail.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=safinaskar@gmail.com; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Rml4aW5nIHRoaXMgcHJvYmxlbSBpcyBuZWVkZWQgZm9yIERlYmlhbiB0byBlbmFibGUKQ09ORklH
X0RSTV9TSU1QTEVEUk0gZm9yIGl0cyBrZXJuZWxzICh0aGlzIGlzIGFscmVhZHkgZG9uZSBieSBt
YW55Cm90aGVyIGRpc3Ryb3MpLgooc2VlIHRoaXMgdGhyZWFkOgpodHRwczovL3NhbHNhLmRlYmlh
bi5vcmcva2VybmVsLXRlYW0vbGludXgvLS9tZXJnZV9yZXF1ZXN0cy8xNDUzI25vdGVfNjAzNjAw
CikKU28gSSdtIGFza2luZyB3aWxsIEdSVUIgbWVyZ2UgYXQgbGVhc3QgYSBwYXJ0aWFsIHNvbHV0
aW9uIHRvCnRoaXMgcHJvYmxlbSBpbiByZWFzb25hYmxlIHRpbWU/CgpPbiBXZWQsIE9jdCAxNSwg
MjAyNSBhdCA3OjQ54oCvUE0gRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4g
d3JvdGU6Cj4gQW55d2F5LCB3aHkgY2Fubm90IHlvdSB1c2UgR1JVQl9WSURFT19CQUNLRU5EIGNv
bmZpZyB2YXJpYWJsZT8KCkkgd2FudCBHUlVCIHRvIHdvcmsgYnkgZGVmYXVsdC4gOikKCj4gSWYg
aXQgaXMgbm90IGFjY2VwdGFibGUgcGxlYXNlIHByb3Bvc2UgYSBzb2x1dGlvbiB3aXRob3V0IGRp
c2FibGluZwo+IGRyaXZlcnMgY3VycmVudGx5IGJ1aWxkIGFuZCBwcm92aWRlZCBieSB0aGUgR1JV
Qi4gV2UgYXJlIE9LIHdpdGggbm90CgpUaGVuIG1ha2UgImFsbF92aWRlbyIgZGVwZW5kIG9uICJl
ZmlfKiIgb25seSBvbiBlZmkteDg2XzY0LgoKLS0gCkFza2FyIFNhZmluCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
