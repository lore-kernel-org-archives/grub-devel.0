Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D4AECF58D5
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 19:50:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLoBY-0007AE-Jt; Wed, 19 Nov 2025 14:49:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBW-00079R-Q5
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:46 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBV-0000Fc-BX
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:46 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-641677916b5so135293a12.0
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 11:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763581783;
 x=1764186583; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Uba4zdarlZauuUi9UNWpRBAjdx11AtoroPnegLPAvvs=;
 b=NA2MzPmAh3y5/A3YueaIMF1jKlGgDS0500LnrC0oWs0ID1L5GdaQeXjhwLZiwwcq3A
 I/4Sj4b+pX+TnchRo++RukbGHYmY6D7As2fqVVmbYGaQL4qa8IRm0aib+6zG02W/YKsu
 cuNw+fFZip2gC4xLGjw47BD232TnPISPHKfydeYZrl7O0oskR1PzXlKacrrVX0PkMcmS
 IJVjAEEsG636hNErXfIuuu5HMlqe/eVi8xQWSIDI49+F98wats3XerQgi1RUn3J2hA7z
 XWcj51wVfkF/r/++CNja95LiFFVDaxsA7Vf58H9lfBWbCszbhCMpNuX0EEjpY8F35tOf
 ryKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763581783; x=1764186583;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Uba4zdarlZauuUi9UNWpRBAjdx11AtoroPnegLPAvvs=;
 b=Xu+PKR/4PeZnb0zUVLXwm0CxQEeWC46Y7Olrb1NdrKDmCvb2WZu/KDixqvN9SfU9Jh
 31VtyOh1mCFucd9nP1kdoVuRowayikvTwdvx8H1f/bL+XvOHngBLhZnpSMOAxFshnozG
 yEw+3Qq4rZK10zpElOHaw0FA9EEAO3Bs+ux9i3awn/Y9izlnVqXs7YbUreLw4WboFGg7
 zgGgUOxZUo5PcRmQBDQ+TBg2jDPPOoolrxZotrYHKuQHYQUoYyhIw27O1MM7D4zBWk6j
 P5LYw6S52FoGQsBN1b+ABbHLiJW15indI6708oE+2jrIBUrFWk30MS3G19D89FZauvP8
 l6xA==
X-Gm-Message-State: AOJu0YxOJmuRL02WJGASHRmUrbdth2I+yulPyxI35KePica6+MIsGRha
 bSSC/cBIZxQ2oH17J2GLTCR+HdCZ7AfCZJUopBVFuN2OGfL3hfYo4fRzsCp+PgOcahTiMeO037Z
 f6nht3A==
X-Gm-Gg: ASbGncsTouC+Y2QhAYUYVJ+pMs9iB6cigb1d44KYT8H84nyrrFGefirVVPY3Yyud3KD
 UEVR8NDP6C3rnqfhLU4zGf0t07rsoLgyjb3CEio2UDj1l3R9wUA4pYP0aeWGFDROR6W/fHAFPPb
 f0+elWWAqr3vDVWB50MPvtfW/FuZbNoLobnVUyRKXKseaYBUrbxZv5ZtulrqY95M9aCerRRVZCX
 M+ysr6ChbgSQFyueaqF8stSkN8/I9ZN7/lD3rTAc5ji/HXF3gxNOBOc5VYrC+BWyBZQQlLjzf5R
 jE0Pj5rglGiPt/EfQNvyq7i6kTzl5t/42TPaGUUPkJ5xoAhsPw52D0jokIoeQdH4t0SqZfWP57b
 idaKfqOtjcsiUjmNIktC8U7UFOHdWll+Yk8Kw3AiDyRD4w5prUUl+lzVhVbdfDOablhtlDf24kB
 GnoCstUqjo2fzWW8DHshg1DckSq8PqchmQxAnBQGxPLgMeTxFpNH5rUS+h
X-Google-Smtp-Source: AGHT+IGIkH660OVVDxmP8NNF5WI/OOKJJLIybCJHf7W7GAcZhG8kRbDM/fJb7AMbGAmK9ZFjY7cPCg==
X-Received: by 2002:a17:907:9687:b0:b71:cec2:d54 with SMTP id
 a640c23a62f3a-b7654f9e6a7mr35745366b.57.1763581783530; 
 Wed, 19 Nov 2025 11:49:43 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-645363c56a4sm358343a12.15.2025.11.19.11.49.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 11:49:43 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 2/4] bootstrap: Migrate linguas.sh into bootstrap.conf
Date: Wed, 19 Nov 2025 13:49:19 -0600
Message-Id: <6b6fed0beba3687551c7cba49a1d4a5a7679cf10.1763581254.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763581254.git.development@efficientek.com>
References: <cover.1763581254.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=development@efficientek.com; helo=mail-ed1-x52e.google.com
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

Qm9vdHN0cmFwIGhhcyBpbmZydXN0cnVjdHVyZSBmb3IgZG93bmxvYWRpbmcvdXBkYXRpbmcgcHJv
amVjdCBwbyBmaWxlcwphbmQgZ2VuZXJhdGluZyB0aGUgTElOR1VBUyBmaWxlLiBJdCB1c2VzIHdn
ZXQgaW5zdGVhZCBvZiByc3luYywgYnV0CnByb3ZpZGVzIHRoZSBzYW1lIGZ1bmN0aW9uYWxpdHks
IG5hbWVseSB0aGF0IG9ubHkgcG8gZmlsZXMgdGhhdCBoYXZlIGEKbW9kaWZpY2F0aW9uIGRhdGUg
YmVmb3JlIHRoZSBjb3JyZXNwb25kaW5nIG9uZSBvbiB0aGUgc2VydmVyIHdpbGwgZ2V0CnJlZG93
bmxvYWRlZC4gQm9vdHN0cmFwIGNyZWF0ZXMgYSBwcmlzdGluZSBjb3B5IG9mIHRoZSBwbyBmaWxl
cyBpbgpwby8ucmVmZXJlbmNlLCBzbyB1cGRhdGUgLmdpdGlnbm9yZSB0byBpZ25vcmUgdGhhdCBk
aXJlY3RvcnkuCgpCb290c3RyYXAgYWxzbyBjcmVhdGVzIHRoZSBwby9MSU5HVUFTIGZpbGUsIGJ1
dCBpdCBkb2VzIG5vdCBrbm93IHRvIGFkZAppbiBHUlVCJ3MgYXV0b2dlbmVyYXRlZCBwbyBmaWxl
cy4gU28gbW92ZSB0aGF0IGNvZGUgZnJvbSBsaW5ndWFzLnNoIGludG8KdGhlIGJvb3RzdHJhcCBl
cGlsb2d1ZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZp
Y2llbnRlay5jb20+Ci0tLQogYm9vdHN0cmFwLmNvbmYgfCAyNCArKysrKysrKysrKysrKysrKyst
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2Jvb3RzdHJhcC5jb25mIGIvYm9vdHN0cmFwLmNvbmYKaW5kZXggZTg5NDY2
NmZkMjUyLi43OWQ0MjQ4Yzg0YWEgMTAwNjQ0Ci0tLSBhL2Jvb3RzdHJhcC5jb25mCisrKyBiL2Jv
b3RzdHJhcC5jb25mCkBAIC02Myw4ICs2Myw2IEBAIGNoZWNrb3V0X29ubHlfZmlsZT0KIGNvcHk9
dHJ1ZQogdmNfaWdub3JlPQogCi1TS0lQX1BPPW4KLQogIyBCdWlsZCBwcmVyZXF1aXNpdGVzCiBi
dWlsZHJlcT0iXAogYXV0b2NvbmYgICAyLjY0CkBAIC0xMDksOSArMTA3LDIzIEBAIGJvb3RzdHJh
cF9wb3N0X2ltcG9ydF9ob29rICgpIHsKIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7CiAgIG12IElO
U1RBTEwuZ3J1YiBJTlNUQUxMCiAKLSAgIyBVcGRhdGUgdHJhbnNsYXRpb24gZmlsZXMgYW5kIGNy
ZWF0ZSBMSU5HVUFTIGZpbGUgdXNlZCB0byBkZXRlcm1pbmUKLSAgIyB0aGUgc2V0IG9mIGxhbmd1
YWdlcyB1c2VkIHRvIHRyYW5zbGF0ZS4KLSAgaWYgWyAieCRTS0lQX1BPIiA9ICJ4biIgXTsgdGhl
bgotICAgIC4vbGluZ3Vhcy5zaAorICBpZiBbICJ4JFNLSVBfUE8iID0gIngiIF07IHRoZW4KKyAg
ICAjIEdlbmVyYXRlIExJTkdVQVMgd2l0aCBhbGwgc3VwcG9ydGVkIGxhbmd1YWdlcy4gQm9vdHN0
cmFwIHdpbGwKKyAgICAjIGdlbmVyYXRlIGEgTElOR1VBUywgYnV0IGl0IHdpbGwgbm90IGNvbnRh
aW4gdGhlIGF1dG9nZW5lcmF0ZWQKKyAgICAjIGxhbmd1YWdlcy4KKyAgICBhdXRvZ2VuZXJhdGVk
PSJlbkBxdW90IGVuQGhlYnJldyBkZUBoZWJyZXcgZW5AY3lyaWxsaWMgZW5AZ3JlZWsgZW5AYXJh
YmljIGVuQHBpZ2xhdGluIGRlX0NIIgorCisgICAgZm9yIHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRv
CisgICAgICBybSAtZiAicG8vJHgucG8iOworICAgIGRvbmUKKworICAgICgKKyAgICAgICgKKyAg
ICAgICAgY2QgcG8gJiYgbHMgKi5wb3wgY3V0IC1kLiAtZjEKKyAgICAgICAgZm9yIHggaW4gJGF1
dG9nZW5lcmF0ZWQ7IGRvCisgICAgICAgICAgICBlY2hvICIkeCI7CisgICAgICAgIGRvbmUKKyAg
ICAgICkgfCBzb3J0IHwgdW5pcSB8IHhhcmdzCisgICAgKSA+cG8vTElOR1VBUwogICBmaQogfQot
LSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
