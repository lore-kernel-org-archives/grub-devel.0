Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19FAEEE0AEE
	for <grub-devel@archiver.kernel.org>; Sat,  7 Feb 2026 19:10:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vonhM-0004TC-FK; Sat, 07 Feb 2026 14:10:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@gmail.com>)
 id 1vonhJ-0004Sj-V9
 for grub-devel@gnu.org; Sat, 07 Feb 2026 14:10:26 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <safinaskar@gmail.com>)
 id 1vonhI-0007WC-7z
 for grub-devel@gnu.org; Sat, 07 Feb 2026 14:10:25 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4362507f0feso1378022f8f.0
 for <grub-devel@gnu.org>; Sat, 07 Feb 2026 11:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770491417; x=1771096217; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=N5lT59y0snHPx+p5YZ0zQCc+qDRA7Z1nbxWhkcVkXHQ=;
 b=Dg+CzZ/rS/LRvMmCzHZFyXOfVABz4jL8jyVJsir7y1UqcCazEAkf9sWnpgxAZE6E/I
 urvfZ43NPHghSIMWrMc2fdA1aFpVG02t+MkSWKynxGJYBBqoAZksNvXfyMPk2R7Jgohq
 Okd5rnu6gEeF73v15VWB1wHyRgczljCbkEPEke5FRZkR6UdHbEmI5kk3HtUwEShtsXw/
 Iy16X75WYLXLpMA0czqb9/CdeEX+sLOkEGTAJdRhVfEZw/wVXiuIsiwKFzosuBSbSr5C
 SHPniXHhkcIdd0j6+d28wRcSaS30Y5sFF9CjykbJPbEjBLMEh5499YRMU1zT6aPLmjGK
 /clw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770491417; x=1771096217;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=N5lT59y0snHPx+p5YZ0zQCc+qDRA7Z1nbxWhkcVkXHQ=;
 b=DJH1h+5k31mvM/ItYLpINIIfNcJVr04HNTbaC5FQqfI3jNki9B/tzEz1vc5fF54+NA
 gLodGNQICALvclyi3si8261g6VguUMQ3Z1843/5ak6BFUfC3rilN3mOvaC+k7BqDFQiQ
 I7pnIi1u2lJbLSWjVMlO64T7GsyeCoubFlMmFDHpgI7Qe6ieO7AJ4S/E7aFquB2TTuN5
 6uEcxvM4fcIdLsC10jJLiYg4AUA+kOqJd/vowCy65I1uUnrVSnT2zgLDXicQOO6zzE7H
 n+JoSMKOaL3ndxodUvIf4wXF/EniwICoKfodPDoR+elDKuP4gPjhlouO3fjze9AzT3sn
 ms8g==
X-Forwarded-Encrypted: i=1;
 AJvYcCUkS0dupWOGLP0RuD1O5AVp/JMAgxEOwi5qGXkaJSFMFs/UwFGyaUqX1XWf0RtZ0ZBV60E4b2mRjsN0@gnu.org
X-Gm-Message-State: AOJu0YyJAdNQ+wYDkow6fQ2TWyK49Zd5vkhRpXaPYR5CTOgOlNCLkDX2
 ///jUWX9zsZMjLSBdorq8PWiBJtuLu78a0MxGz0jwFELA/vtIIYkDvdq0xsczA==
X-Gm-Gg: AZuq6aK1PIOzZc0tywA1CPPznVvGmtupgDyNkDq5RNU0aiEzbfRvO0vH2HjCjl7OAKA
 YQPMYn7Lb5lqaEc4X8YgYrQjSEPe4oZ2ZzXtKJYaI618kfi/MZQf93c2Sap4nTqVpM1lU1tmr0G
 ZL54/X8MrArttMjimhPI1s8G9ID4lsn6DENWYjb13/o3Md1DpT9sdiVjR22nuHsWqF/E4j1wns1
 RuoROTyOvBYJe6pdh7G6MVMYh6yy9GN8jH6m1XA2IwcNifeuy4CBUODKrXYJWGSlPYVcouVYonD
 Xfcc63arTbmf1nAYJibQj7L8L14ldKEq7RbYGw8G9PxY3/OxuLNi5ZdGLZkEWKkDvxa/PogCaHr
 i69EG4hLBoEPj4/EL3ws0/QyKwg5euvPQz4ahEE7j5wqxMi0vq6/EM4ptbuHMCEyPbvnxbAILFL
 wMsLHeQ4f4nXTP5oyKXQ==
X-Received: by 2002:a05:6000:2601:b0:436:7ab:9290 with SMTP id
 ffacd0b85a97d-4362933cacfmr9426403f8f.1.1770491417209; 
 Sat, 07 Feb 2026 11:10:17 -0800 (PST)
Received: from localhost ([212.73.77.104]) by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-436296b25casm15157211f8f.4.2026.02.07.11.10.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 07 Feb 2026 11:10:16 -0800 (PST)
From: Askar Safin <safinaskar@gmail.com>
To: adhamilt@gmail.com
Cc: benh@debian.org, bluca@debian.org, daniel.kiper@oracle.com,
 grub-devel@gnu.org, kibi@debian.org, Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v2 0/1] Update 00_header to load efi video on EFI platforms
Date: Sat,  7 Feb 2026 22:10:06 +0300
Message-ID: <20260207191006.1102784-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20251107002433.42648-1-adhamilt@gmail.com>
References: <20251107002433.42648-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=safinaskar@gmail.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SORTED_RECIPS=2.499, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

QW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ogo+IFRoaXMgaXMgYSBuZXcgYXR0
ZW1wdCB0byBmaXggdGhlIGlzc3VlIHdpdGggdmlkZW8gY29ycnVwdGlvbiB0aGF0IGNhbgo+IG9j
Y3VyIGluIHNvbWUgY2FzZXMgb24gRUZJIHdoZW4gYWxsX3ZpZGVvIGlzIGxvYWRlZC4gUHJldmlv
dXNseSwgdGhlCgpUaGFuayB5b3UgZm9yIHRoZSBwYXRjaCEKCkl0IGluZGVlZCBzb2x2ZWQgbXkg
aW1taWRpYXRlIHByb2JsZW0uCgpCdXQgSSBzdGlsbCBiZWxpZXZlIHRoYXQgaWRlYWxseSB3ZSBz
aG91bGQgZG8gc29tZSBtb3JlIGZ1bmRhbWVudGFsIGZpeC4KCklkZWFsbHkgd2hhdGV2ZXIgR2Vy
ZCBIb2ZmbWFubiBwcm9wb3NlZCBoZXJlOgpodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRl
dmVsLzNib3FlYWZpZHBoaHJ4bWJ6YzdvanA2YTRlendkY294cGhqY3dwYWEyamxoZ2Rwd2t6QGhl
NHhmNjI3dnFpay8KPiBBbHRlcm5hdGl2ZWx5IHlvdSBjYW4gY2hlY2sgZm9yIGNvbmZsaWN0cy4g
IENoZWNrIHdoaWNoIHBoeXNpY2FsIGRldmljZQo+IGJhY2tzIGVmaV9nb3AsIGJsb2NrIHRoYXQg
ZnJvbSBiZWluZyB1c2VkIGJ5IGdydWIgZHJpdmVycy4gIFNhbWUgZm9yCj4gYWxsIG90aGVyIGRl
dmljZSB0eXBlcy4KCj4gVGhlIGxhdHRlciB3b3VsZCBoYW5kbGUgdGhlIGNvcm5lciBjYXNlIHRo
YXQgdGhlcmUgaXMgaGFyZHdhcmUgd2hpY2ggaXMKPiAoYSkgc3VwcG9ydGVkIGJ5IGdydWIsIGFu
ZCAoYikgbm90IHN1cHBvcnRlZCBieSB0aGUgZmlybXdhcmUsIGFuZCAoYykKPiBlc3NlbnRpYWwg
dG8gYm9vdCB0aGUgc3lzdGVtLiAgTm90IHN1cmUgaG93IHJlbGV2YW50IHRoYXQgaXMgaW4KPiBw
cmFjdGljZSwgbW9zdCBFRkkgZmlybXdhcmUgSSd2ZSBzZWVuIHJlY2VudGx5IGlzIHByZXR0eSBj
b21wbGV0ZSB3aGVuCj4gaXQgY29tZXMgdG8gaGFyZHdhcmUgc3VwcG9ydC4gIE5JQyBkcml2ZXJz
IGFyZSBtaXNzaW5nIHNvbWV0aW1lcywgaVBYRQo+IHRvIHRoZSByZXNjdWUgOykKClNvIEkgd2ls
bCBrZWVwIGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzL2luZGV4LnBocD82NjIwMCBvcGVu
ZWQuCgpQbGVhc2UsIENDIG1lIHdoZW4gYW5zd2VyaW5nLCBJJ20gbm90IHN1YnNjcmliZWQuCgot
LSAKQXNrYXIgU2FmaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
