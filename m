Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9981FCFA441
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 18:58:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM9qD-0001AE-58; Thu, 20 Nov 2025 13:57:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qB-0001A4-FL
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:11 -0500
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9q9-0002pe-Jx
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:10 -0500
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-8b2dec4d115so113776285a.0
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 10:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763665028;
 x=1764269828; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=MjoNULWDXv3tOdF4iC6KSchyduboWE8dQkam6ZZqdVM=;
 b=y4Lr2vh9h0vJWrgT8HBHCVksoHrh45UokQLOqro8RN6JXe0slWcLL6ROuvap88FWWN
 J8GAjZOhrw2GjLki2NikbTbmSzOoM87+VjZ7qybvS0vC/57WaOW1YDAmlJMMfhmwIkWh
 0NOKVeG1+9BaAI44PqX3wciZVZwxq6ae5F8DoojdGPQid6u6SCMDIerqtrePmjKRu/IK
 6l2zzxChcaGWVANKPJnMrLWBkl+U/KakbV0DoQF+lPSmF3M+VrhmY1nCMFyR5uFFdXL8
 JHkNehr926AhTqFZyZwltJZQTEUXfbEoCmMv+8Oko8zLgflV48sjoMfDoOZPPItXm28w
 gHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763665028; x=1764269828;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MjoNULWDXv3tOdF4iC6KSchyduboWE8dQkam6ZZqdVM=;
 b=GreTdN7ovZR6sARHxuWxSmQDsRwtlqx91EQS1uE4leEnzoXvmpng+AyhOkLcDp/EHl
 dGeeLvSHQoIff0dNnFtC5bLa4iKtxCH1AQSH+dulEcZzKZZVbr0fIWEOJvw8Gef3My1c
 B+m0HNwRsWK3WLk5aTT7NyJbhKwUJDzNvPR8egx477jBoE9VkkrcThp+yPuhzappE+rQ
 uIPa5x5DVtvhqtCmlDcrrkQdi/DxSs5eX5suwaq9YAWiPt4goHs3ii5zMTTdVA1I6eRY
 sjTiCrKskOi4spS+fmGAwJeyXtcImXDzQpuYCiaMg1U7wrD14zEBnKUr1UlgmWgoJOE+
 YujA==
X-Gm-Message-State: AOJu0YzOanbqTAIJZNUtq1jM7P5dfhe0C+ySJbFOj2OH/UBakEwiczh6
 Yo6Ivmta9uP7dUwCwCpqt7rnO9GJ9pStd4RiJ7cb6UHuxI33lyPa3UOdC3L7D0puORB+hYhOnMQ
 EN98=
X-Gm-Gg: ASbGncvdipWaJelJawxWERU5d0KchLnBQgKnotGRBJm0lN9xfhHNZmVvx55J05XQlya
 Ur33GDEsgUoqMSRtkY4FJJLnhj+mwbMo3D4Jy99Pow6tGPoi9aexWr4pO8stekuQBQ0f7NoGMhH
 mggK+cVFdgRO9kCPJAJuThfSwqs1uBmS4tDT82wT6ExTeDkAxWI5MOf8JKVOFvOf/uMl1AC4je3
 JHfWFhVnIiJ2UAn0RuviuHU46BKS9JRwTkl/iydB+ya+38FAc2RIhJ3CsnshoHS3nm7t97aEuUX
 KjgStjIcydXVopozIzENZvPH3VHI+dg6mcX/Z0oonh9jc7o6lTROJD5ozyiHRuj4i1O/f5BR71i
 Dcm8nyTrtYFya2lJRL045gGdYwpH4jpXhWjzNVROXNQ7SXpxoQEg3aQlXEnLz98Qvvyg2Z4ygqS
 H0vzcONhB0kOSXS0VzCvkK8+rV3BPK6GrFJjc=
X-Google-Smtp-Source: AGHT+IHRf9jBIywIbXnTROe9wlHglUVgciXT6Mk5eaGu/r+a0ttzwBtJgnklcz7OnONZfjNnLzpXNg==
X-Received: by 2002:a05:620a:4052:b0:8b2:ef2a:e885 with SMTP id
 af79cd13be357-8b3274abe6cmr624413185a.76.1763665027567; 
 Thu, 20 Nov 2025 10:57:07 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b3294336besm206009085a.19.2025.11.20.10.57.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 10:57:07 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 0/4] Improve generating of LINGUAS
Date: Thu, 20 Nov 2025 12:56:44 -0600
Message-Id: <cover.1763664648.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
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

SSd2ZSBzZWVuIHNldmVyYWwgdGltZXMgYW5kIGJlbGlldmUgdGhhdCBxdWl0ZSBvZnRlbiBwZW9w
bGUgYnVpbGRpbmcgR1JVQgpmb3JnZXQgdG8gcnVuIGxpbmd1YXMuc2ggdG8gZG93bmxvYWQgYW5k
IHNldHVwIHRoZSBidWlsZCBmb3IgdGhlIGV4dGVybmFsCnRyYW5zbGF0aW9ucy4gU28gbWFrZSBz
ZXR0aW5nIHVwIExJTkdVQVMgaGFwcGVuIGJ5IGRlZmF1bHQgd2hlbiBydW5uaW5nCmJvb3RzdHJh
cC4gSWYgYSB1c2VyIGRvZXMgbm90IHdhbnQgdG8gc2V0dXAgTElOR1VBUyBpdCBjYW4gYmUgc2tp
cHBlZCBieQpydW5uaW5nIGJvb3RzdHJhcCB3aXRoIHRoZSBleGlzdGluZyAtLXNraXAtcG8gYXJn
dW1lbnQuIEluIGZhY3QsIGJvb3RzdHJhcAphbHJlYWR5IGhhcyBmdW5jdGlvbmFsaXR5IHRoYXQg
YXV0b21hdGljYWxseSBkb3dubG9hZHMgYSBwcm9qZWN0cyB0cmFuc2xhdGlvbnMsCnNvIHN3aXRj
aCB0byB1c2luZyB0aGF0IGluIHBhdGNoICMyLiBBbHNvIGl0IGlzIG5lZWRlZCB0byBydW4gc29t
ZSBleHRyYSBjb2RlCmJlY2F1c2UgYm9vdHN0cmFwIHdpbGwgbm90IGFkZCBHUlVCJ3MgYXV0b2dl
bmVyYXRlZCBsYW5ndWFnZXMuIEluIHBhdGNoICMzCnNpbXBsaWZ5IHRoZSBMSU5HVUFTIGdlbmVy
YXRpb24gYW5kIHBhdGNoICM0IGZpeGVzIGEgY291cGxlIGlzc3VlcyBpbiB0aGUKSU5TVEFMTCB0
aGF0IGlzIGRlcGVuZGVudCBvbiBwYXRjaCAjMS4KCnY0OgogKiBMaXN0IHdnZXQgYXMgYSBzb2Z0
IHJlcXVpcmVtZW50IGluIElOU1RBTEwKCnYzOgogKiBGaXggYW4gaXNzdWUgd2hlcmUgYmFzZW5h
bWUgY291bGQgYmUgY2FsbGVkIGJ5IHhhcmdzIHdpdGggbm8gYXJndW1lbnRzCgp2MjoKICogVGhl
cmUgd2Fzbid0IGludGVudGlvbmFsbHkgYSB2MSwgYnV0IEkgYWNjaWRlbnRhbGx5IGNyZWF0ZWQg
YSBwYXRjaAogICBzZXJpZXMsIGFuZCB0aGVuIEkgcmVhbGl6ZWQgdGhhdCBwYXRjaCAjMiBkZXBl
bmRzIG9uIHBhdGNoICMxLgoKR2xlbm4KCkdsZW5uIFdhc2hidXJuICg0KToKICBib290c3RyYXA6
IFJ1biBsaW5ndWFzLnNoIGluIGJvb3RzdHJhcCBlcGlsb2d1ZQogIGJvb3RzdHJhcDogTWlncmF0
ZSBsaW5ndWFzLnNoIGludG8gYm9vdHN0cmFwLmNvbmYKICBib290c3RyYXA6IENvbmRlbnNlIGFu
ZCBzaW1wbGlmeSBMSU5HVUFTIGdlbmVyYXRpb24KICBJTlNUQUxMOiBGaXggYSBncmFtbWF0aWNh
bCBlcnJvcgoKIElOU1RBTEwgICAgICAgIHwgMjYgKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0K
IGJvb3RzdHJhcC5jb25mIHwgMjEgKysrKysrKysrKysrKysrKysrKy0tCiAyIGZpbGVzIGNoYW5n
ZWQsIDMxIGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQoKUmFuZ2UtZGlmZiBhZ2FpbnN0
IHYzOgoxOiAgMjBkMjdhZWQ1NzJhID0gMTogIDIwZDI3YWVkNTcyYSBib290c3RyYXA6IFJ1biBs
aW5ndWFzLnNoIGluIGJvb3RzdHJhcCBlcGlsb2d1ZQoyOiAgNmI2ZmVkMGJlYmEzID0gMjogIDZi
NmZlZDBiZWJhMyBib290c3RyYXA6IE1pZ3JhdGUgbGluZ3Vhcy5zaCBpbnRvIGJvb3RzdHJhcC5j
b25mCjM6ICAzNjc4YmQ2OGM0YjYgISAzOiAgOTY2ZDI0MDY3Zjk3IGJvb3RzdHJhcDogQ29uZGVu
c2UgYW5kIHNpbXBsaWZ5IExJTkdVQVMgZ2VuZXJhdGlvbgogICAgQEAgQ29tbWl0IG1lc3NhZ2UK
ICAgICAgICAgVXNlIGV4aXN0aW5nIExJTkdVQVMgY3JlYXRlZCBieSBib290c3RyYXAgaW5zdGVh
ZCBvZiBmaW5kaW5nIHBvIGZpbGVzCiAgICAgICAgIGFnYWluLgogICAgIAogICAgKyAgICBBZGQg
d2dldCBhcyBhIHNvZnQgcmVxdWlyZW1lbnQgbm93IHRoYXQgd2UgYXJlIHVzaW5nIGJvb3RzdHJh
cCdzIGNvZGUKICAgICsgICAgZm9yIHVwZGF0aW5nIHRyYW5zbGF0aW9uIGZpbGVzLiBUaGlzIHNo
b3VsZCBvbmx5IGJlIG5lZWRlZCBpZiB1cGRhdGVkCiAgICArICAgIHRyYW5zbGF0aW9ucyBhcmUg
ZGVzaXJlZCwgd2hpY2ggaXMgdGhlIGRlZmF1bHQuIFRoZXJlIHNob3VsZCBiZSBvbGRlcgogICAg
KyAgICB0cmFuc2xhdGlvbiBmaWxlcyBhbHJlYWR5LCBhbmQgd2dldCBpcyBub3QgbmVjZXNzYXJ5
IGlmIHRob3NlIHdpbGwKICAgICsgICAgc3VmZmljZS4KICAgICsKICAgICsgIyMgSU5TVEFMTCAj
IwogICAgK0BAIElOU1RBTEw6IGNvbmZpZ3VyaW5nIHRoZSBHUlVCLgogICAgKyAqIEZsZXggMi41
LjM1IG9yIGxhdGVyCiAgICArICogcGtnLWNvbmZpZwogICAgKyAqIEdOVSBwYXRjaAogICAgKysq
IHdnZXQgKGZvciBkb3dubG9hZGluZyB1cGRhdGVkIHRyYW5zbGF0aW9ucykKICAgICsgKiBPdGhl
ciBzdGFuZGFyZCBHTlUvVW5peCB0b29scwogICAgKyAqIGEgbGliYyB3aXRoIGxhcmdlIGZpbGUg
c3VwcG9ydCAoZS5nLiBnbGliYyAyLjEgb3IgbGF0ZXIpCiAgICArIAogICAgKwogICAgICAjIyBi
b290c3RyYXAuY29uZiAjIwogICAgIEBAIGJvb3RzdHJhcC5jb25mOiBib290c3RyYXBfZXBpbG9n
dWUgKCkgewogICAgICAgICAgIyBsYW5ndWFnZXMuCjQ6ICBjNzRjMDFkNmZkODUgPSA0OiAgZmUx
NWJiMWEwNWJmIElOU1RBTEw6IEZpeCBhIGdyYW1tYXRpY2FsIGVycm9yCi0tIAoyLjM0LjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
