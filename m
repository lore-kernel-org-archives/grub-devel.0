Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2BEC6C47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 03:18:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPwRR-0005dw-39; Tue, 16 Jan 2024 22:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwRP-0005dn-8h
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:18:11 -0500
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwRN-0007gv-5h
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:18:11 -0500
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2cca5d81826so137783951fa.2
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 19:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705461486; x=1706066286; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tJkkWy+p3DvVaDz6hf3g/JEAdpI2+NPmLJuhAC+rz54=;
 b=KZtBQzKL7lDnJV/VfzBjmbcsNh0qgyAwKpoOSUdq3hnGylB6igiXdf97+717sRfwnE
 DN0KdUq7tOue+du1M64szQE6XPQ5SBm0w+lXbPOEr1Kmb9Mm+GLNIu76pCZdaHKc/xR+
 4edx7uzmg5gWYXpiZEzpwrgEgSaJYAJ7EJ+PLoD0u76Hav0EG54iZGt3GfJWUiR2jvRC
 xQNn6nhVXDUVMbul1oycvM6uHbQ5/NE4SXoTsYd1N79zQ+dhheudY37nihF4A8AX36Ty
 9qMruFfwjPS0xUVlrqEHUNAb1Ib+ajLT7If3iYfb9G8V/2y/MX1b3SwftKHcioYT0ayz
 Tctw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705461486; x=1706066286;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tJkkWy+p3DvVaDz6hf3g/JEAdpI2+NPmLJuhAC+rz54=;
 b=I2MfbJUBhlvKmAfgaLS+lZGh8Pk6ZD4rLj0svHGNNNydIdkjfL8Bdw6CIOwtFMlhbv
 VQYYMmT00Oq4s/ree/CWL9+5eMFauAtziNZUGOqUSeSKw9tRjrtqqwba2NodxhaqP5f0
 /4GN6unqO7SV2tlS3W7U0xtT7ITEwJ/XHvGZ7lLpaZBrnNRpZ8POUrhtdUMK8MnDacgh
 igF4qwcxrhh8s7xZ3J06AvV6fGGxkJd/YFbT2G/657sXfNkGoNFJiqFd6Dd+Nz/PmAwW
 /F76rdYX1+oP4YFmyUsURRmssFZ3f0wfFgXx+lddN6RsaWlTS5M5ZoVqomWedFSvlUvT
 ge8g==
X-Gm-Message-State: AOJu0Yx/0WPOHyaAD7f+eotzML4wegvIzYUo3NonjXT6/orFeWDSMl5z
 23y/HkL6qWbCQAIYIB1xUnEdXe1HnaNwCdUu/IAxSCYv9xwnUg==
X-Google-Smtp-Source: AGHT+IHbhmxNABaSaCO5/9Bpygobvyr5I7d3TLSymgyLGmZTC2yWguzT5eaYbG9eWFVduexvmE5AXhXdMndlE2Bv0as=
X-Received: by 2002:a2e:7e02:0:b0:2cd:10be:cf14 with SMTP id
 z2-20020a2e7e02000000b002cd10becf14mr4185483ljc.19.1705461486390; Tue, 16 Jan
 2024 19:18:06 -0800 (PST)
MIME-Version: 1.0
References: <71af3e39-1770-4ee6-a3ae-15334191e42a@plouf.fr.eu.org>
In-Reply-To: <71af3e39-1770-4ee6-a3ae-15334191e42a@plouf.fr.eu.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 06:17:54 +0300
Message-ID: <CAEaD8JPHa=+ghTJBpuZoc0mu8u1EuXSXM_c247Aw1n_T0r7crQ@mail.gmail.com>
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Skip drivemap for Windows 8
 to 19, Server 2012 and later
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

T24gU2F0LCBKYW4gNiwgMjAyNCBhdCA2OjM44oCvUE0gUGFzY2FsIEhhbWJvdXJnIDxwYXNjYWxA
cGxvdWYuZnIuZXUub3JnPiB3cm90ZToKPgo+IElmIFdpbmRvd3MgVmlzdGEsIFNldmVuIGFuZCBT
ZXJ2ZXIgMjAwOCBkbyBub3QgbmVlZCBkcml2ZW1hcCwKPiB0aGVuIGxhdGVyIHZlcnNpb25zIHVz
aW5nIGJvb3RtZ3IgdG9vIHNob3VsZCBub3QgbmVlZCBpdCBlaXRoZXIuCj4KPiBOb3RlOgo+IFRo
aXMgcGF0Y2ggY2hlY2tzIFdpbmRvd3MgdmVyc2lvbnMgdXAgdG8gMTkgYmVjYXVzZSBkaXN0aW5n
dWlzaGluZyAyMAo+IGZyb20gMjAwMCByZXF1aXJlcyBtb3JlIGNvbXBsZXggbG9naWMuIEhvcGVm
dWxseSBXaW5kb3dzIHdpbGwgZHJvcAo+IEJJT1MvbGVnYWN5IGJvb3Qgc3VwcG9ydCBiZWZvcmUg
dmVyc2lvbiAyMC4KRnJhbmtseSBwZW9wbGUgdGhvdWdoIHg4NiB3b3VsZCBiZSBsb25nIGRlYWQg
Ynkgbm93Li4uCgo+ICAgICAgICAgY2FzZSAke0xPTkdOQU1FfSBpbgo+IC0gICAgICAgV2luZG93
c1wgVmlzdGEqfFdpbmRvd3NcIDcqfFdpbmRvd3NcIFNlcnZlclwgMjAwOCopCj4gKyAgICAgICBX
aW5kb3dzXCBWaXN0YSp8V2luZG93c1wgWzc4MV0qfFdpbmRvd3NcIFNlcnZlclwgMjAwOCp8V2lu
ZG93c1wgU2VydmVyXCAyMFsxLTldKikKCldoYXQgaGFwcGVucyB0byBXaW5kb3dzIDEuMDEgPyBP
ciBpcyBpdCBkZXRlY3RlZCBhcyBNUy1ET1M/Ci0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVy
JyBTZXJiaW5lbmtvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
