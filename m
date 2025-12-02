Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3264CD12688
	for <grub-devel@archiver.kernel.org>; Tue,  2 Dec 2025 23:36:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQZuw-0007NE-Sj; Tue, 02 Dec 2025 18:36:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vQZuv-0007Me-EX
 for grub-devel@gnu.org; Tue, 02 Dec 2025 18:36:21 -0500
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vQZuo-0005LN-QU
 for grub-devel@gnu.org; Tue, 02 Dec 2025 18:36:21 -0500
Received: by mail-qt1-x829.google.com with SMTP id
 d75a77b69052e-4ed6882991aso3087811cf.1
 for <grub-devel@gnu.org>; Tue, 02 Dec 2025 15:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1764718552;
 x=1765323352; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:message-id:subject
 :to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=XSyKtomIOueGrDNCYc11XRRlJ2eihZAptiN+DnNPDTg=;
 b=aGqlWMzroUyylHh4beDqdEdpQm/Ght9y9/KBuEx3b44kMVwKkD4tRUWxKiObU+fE07
 vWp6N/aPFsv5OMw1wTLrvpfcAH4BQl6tcwnuoysNMJb4RlNFQZW18WEITUkFHe9fH2Au
 ZIqerfd9bL8VGl94+Fnzb3nR4vg1DnWI+GN1cikmXjnGATh8vMYg+05EaXtshQ1Bvhdy
 TfkxccyV4fhz4fmkcNXLieklFjX5BEjI8xlnPb9zP6caOnKaEFAgYG+eJakkfqL/Ipls
 oQHN+Yo+wpjhHwP300eezmzK3mWcz4H9rcnulQtntoisUjKuMuf7XTtEc0pW+8Egl3sh
 ITcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1764718552; x=1765323352;
 h=content-transfer-encoding:mime-version:reply-to:message-id:subject
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XSyKtomIOueGrDNCYc11XRRlJ2eihZAptiN+DnNPDTg=;
 b=VEMcFO+PN4bJuq9lz9TaG6reX+VqONHIqTkRy6/tnmJKUleDrMpTry0pUn7W+iDnw/
 Kdk4DZs0XnWyDPA8Qvad2USwnWDcN4VPa9/6ZZwurYYxAyvxoQSSjnv3GwgFH8e/KV4o
 lo8wkyIGxceWzH/o0ycMABxyY6blWRZ0JYjGLk+2Khn21Ye39SGZlJPvgMTw8PgqNGaa
 e7VF8xXgoMjn9qul9ElERL4oqsDvFl9auirSqcDwYsFZWfBM5zJ9Zp/S/QC0aJTpgnnZ
 6ac0OsWT/7idD6IsMgtrOSHlz5OGEk2Nlr25GIlCOlUrsaLAwc5kQR9FeaNSOaSwaAv7
 LYiQ==
X-Gm-Message-State: AOJu0Yya2BA3Li/FTzmHuhvI/DvyVAhfU26DCPfPONZJUypyb+GeYFoa
 uuJYf9NDQcfLPe5VO7RH2ikN/ym76rXh3bARufqxaa/t+KiPsAM1/N9aB9Bb1+7fkzqtS/WbRb/
 2zQ0=
X-Gm-Gg: ASbGnct9Rwgkr61A4uIaSQyfs1e3dDTWPEDfWCa5L2hdX8xiT81jWVAWuWk7VpwYpJI
 hpncyPm6ydzuYqjVamJjECWFwtpH3rCw6J9jOc9VMK9z8n1QDKEdOsf4CTHnbvO2eo6o+fyT+pf
 Nur8HmUnrE0Wto8dMSiiL3W4K6dwzY1HhPxAqSWtF5srM8W6nWXIlCY7gPyrelGN/egvFcLb1dB
 mUrjZWIVKbz6WhKWuY6RM1GTfypfJsNmqRGwpYhbmZZVhH8Qym3/OBD585+wgvbz9sh5FBB2ENY
 GAjEqh40OyPRJS5GlSCoizcbfZXiolEINyb16Cn3pBhPqPDuSlVGxALKnqye/anoS1Xc0pAuOLo
 J+NKmJJXLlCEQ5UVRVSaLisuL0pIGg9a7BU1SzDE8CLXjyXYW7WT9ajQhjoEOpaTcf/74j6gb7a
 e98ME3fET33lYvai2BmuHICqvBfg+dOg==
X-Google-Smtp-Source: AGHT+IHXUoKTHS4eB5CETgtWCwAwnqqMN9/GWA0LDV7i1tAL8CDGFqKkqNimqKf6W9RYof2ma+M8uQ==
X-Received: by 2002:a05:622a:5c6:b0:4ee:24d0:4539 with SMTP id
 d75a77b69052e-4f0088b7da1mr68469841cf.6.1764718551772; 
 Tue, 02 Dec 2025 15:35:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4efd341f290sm103342721cf.21.2025.12.02.15.35.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Dec 2025 15:35:50 -0800 (PST)
Date: Tue, 2 Dec 2025 17:35:42 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, "Vladimir
 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Bootcheck make target
Message-ID: <20251202173542.57607368@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

RGFuaWVsIGFuZCBWbGFkaW1pciwKCkkganVzdCBub3RpY2VkIHRoYXQgdGhlcmUgaXMgYSAiYm9v
dGNoZWNrIiBtYWtlIHRhcmdldCB0byB0ZXN0IHRoZQpib290aW5nIG9mIHZhcmlvdXMga2VybmVs
cy9wYXlsb2FkcyBhbmQgaXQgaXMgbWVudGlvbmVkIGluIHRoZSB1c2VyCmRvY3VtZW50YXRpb25b
MV0uIEl0IGxvb2tzIHVubWFpbnRhaW5lZCwgd2l0aCBubyBjb21taXRzIHRvCmdydWItY29yZS90
ZXN0cy9ib290IHNpbmNlIDIwMTUuIEl0IGFsc28gYXBwZWFycyB0aGF0IGl0IHdhcyB3cml0dGVu
IHRvCmJlIHJ1biBmcm9tIGEgQlNEIGJlY2F1c2UgZm9yIHRoZSBPcGVuQlNEIGJvb3QgdGVzdCB0
aGUgcHJvZ3JhbQoiYnNkbGFiZWwiIGlzIHVzZWQsIHdoaWNoIEkndmUgbm90IGZvdW5kIGZvciBM
aW51eC4gSSB0aGluayBydW5uaW5nIGFuCmVxdWl2YWxlbnQgcGFydGVkIGNvbW1hbmQgc2hvdWxk
IG9idmlhdGUgdGhlIG5lZWQgdG8gdXNlIGJzZGxhYmVsLgoKSSdtIHRyeWluZyB0byBhY3R1YWxs
eSBydW4gdGhlIHRlc3RzLCBidXQgdGhlIGlzc3VlIEknbSBydW5uaW5nIGludG8gaXMKbm90IGhh
dmluZyB0aGUgbmVlZGVkIHBheWxvYWRzLCBzcGVjaWZpY2FsbHkgdGhlICpCU0Qga2VybmVsIGlt
YWdlcy4KVmxhZGltaXIsIGRvIHlvdSByZW1lbWJlciB3aGVyZSB5b3UgZ290IHRoZSB2YXJpb3Vz
IHBheWxvYWRzIGZyb20/IERpZAp5b3UgYnVpbGQgdGhlbSB5b3Vyc2VsZj8gRXh0cmFjdCB0aGVt
IGZyb20gYm9vdGFibGUgaXNvcz8KCkluIGdlbmVyYWwsIEkgdGhpbmsgaXQgd291bGQgYmUgZ3Jl
YXQgdG8gaGF2ZSB0aGUgYm9vdCBjaGVja3MgYXMgcGFydCBvZgp0aGUgQ0kgc3lzdGVtLiBJcyBp
dCB3b3J0aCB0cnlpbmcgdG8gZ2V0IHRoZXNlIHBhcnRpY3VsYXIgdGVzdHMgcnVubmluZwphZ2Fp
bj8KCkdsZW5uCgpbMV0gaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9ncnViL21hbnVhbC9n
cnViL2dydWIuaHRtbCNCb290LXRlc3RzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
