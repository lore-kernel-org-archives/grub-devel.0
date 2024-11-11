Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C6E0D5E140
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:47:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP7X-0004GI-Jr; Mon, 11 Nov 2024 02:45:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP75-0004Cb-Lk
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:31 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP73-0006Y2-Ph
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:31 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-37d41894a32so2353339f8f.1
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311128; x=1731915928; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aLMo624j3IX5vyrwdruPaDHZx9qTnuANuAXvSaHHIbM=;
 b=M3MC1P/1sJr9NCTFJLWR81KjAH64AnTdfvz6Of+bIaRsK/1+orJGoWsLsPbYfYT8bp
 adHhHxVGUqvKv5Mvrew0edK5bJjeGVrZc39NRbrA/SiPsKeWhrcF8BDjGJXFkAKy0HGd
 0eVRGoMDPctOq2xacsiMpwzLw7P4WfiGEj+ONuhY/Ta7lHYa2Gwg2WgN7U/0+5tbKPSo
 Yh/lpjRtoWpyEvIhKBRkQqKaonSeZa0g0bqdIbdkgvRGAofIEioT0Stmn83uo5YTF4yi
 7Tg7JspzSpyf/KJnSvlhF9sp/Zh9slWF1mQXGUlNhCOITjgrgo3wHrdmNaR7uZyYrOLb
 m95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311128; x=1731915928;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aLMo624j3IX5vyrwdruPaDHZx9qTnuANuAXvSaHHIbM=;
 b=qLXO2TX6wdCRkEGjWYfOuxQQIPMig4Uw9Ck4a2c7WO+qD/GX7hrDM3qQ0FKd3o8A80
 Sdvsc9w9k54lv24V8EPtcAubDQT8exJVrMXVBKWwhwhppER8is9rC/iSQBJFW9WLUL92
 d4zBv3HXwMs1RsUu5XL+L+Pm9OTuvo+RKe/gP0OoW4UEBeL6Z1X1WbsPWSxvgasLo1Ai
 RkoC5eUr5EFhat4Azw8puFZ8Zhn2+Fly512Y789/Ijr1pxBsIJZ+VXzI7qvP+gUJmZpW
 u9doDgwVa0eSYXL7X0I9jiSH9NQMzrErSBkH8zvJNUMVbKXM8w4/yM4byIIS4OEkfP6F
 fjaw==
X-Gm-Message-State: AOJu0YyV862c3i3I1oY3vda9s3bUsmDrYt1vQhzJRfhhTRydyFPlSx2w
 7oSRhrsuc6v64NOEE936JZhKaSveSYjOVeKOq6QgGv6L8D/Cqh7MDNhxb+ue3SZOCs8PJWAwmYI
 v
X-Google-Smtp-Source: AGHT+IFZcD12AOSJfj8ygj/Yf3dlihze6n6IUk1zjsufG7c9zlGq9B0GGnlvwDW5LKP7WisDci/WfA==
X-Received: by 2002:a5d:47a4:0:b0:381:edc5:b8a7 with SMTP id
 ffacd0b85a97d-381f0ef964amr9737961f8f.0.1731311128021; 
 Sun, 10 Nov 2024 23:45:28 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-724078ce2d0sm8420272b3a.89.2024.11.10.23.45.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:45:27 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 05/33] libtasn1: replace strcat() with _asn1_str_cat()
Date: Mon, 11 Nov 2024 15:44:39 +0800
Message-ID: <20241111074508.32285-6-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=glin@suse.com; helo=mail-wr1-x429.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

c3RyY2F0KCkgaXMgbm90IGF2YWlsYWJsZSBpbiBHUlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBz
dHJjYXQoKSBhbmQKX2FzbjFfc3RyY2F0KCkgd2l0aCB0aGUgYm91bmRzLWNoZWNraW5nIF9hc24x
X3N0cl9jYXQoKS4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
PgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogLi4ubjEtcmVwbGFjZS1z
dHJjYXQtd2l0aC1fYXNuMV9zdHJfY2F0LnBhdGNoIHwgNzEgKysrKysrKysrKysrKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDcxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnVi
LWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13
aXRoLV9hc24xX3N0cl9jYXQucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRoLV9hc24xX3N0cl9j
YXQucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1y
ZXBsYWNlLXN0cmNhdC13aXRoLV9hc24xX3N0cl9jYXQucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwLi5kOTJhZTE1ODYKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNv
cmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRo
LV9hc24xX3N0cl9jYXQucGF0Y2gKQEAgLTAsMCArMSw3MSBAQAorRnJvbSBiNWVmYTcwNzYxOWZk
ZTE5MjFhM2NiZDgzZjRlZTk1YTdkOTk1ZmEwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitEYXRlOiBUdWUsIDIwIEF1ZyAyMDI0IDE2OjI2
OjQ1ICswODAwCitTdWJqZWN0OiBbUEFUQ0ggMDMvMTNdIGxpYnRhc24xOiByZXBsYWNlIHN0cmNh
dCgpIHdpdGggX2FzbjFfc3RyX2NhdCgpCisKK3N0cmNhdCgpIGlzIG5vdCBhdmFpbGFibGUgaW4g
R1JVQi4gVGhpcyBjb21taXQgcmVwbGFjZXMgc3RyY2F0KCkgYW5kCitfYXNuMV9zdHJjYXQoKSB3
aXRoIHRoZSBib3VuZHMtY2hlY2tpbmcgX2FzbjFfc3RyX2NhdCgpLgorCitTaWduZWQtb2ZmLWJ5
OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KK1NpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgorUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CistLS0KKyBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2RlY29k
aW5nLmMgfCA4ICsrKystLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9lbGVt
ZW50LmMgIHwgMiArLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvaW50LmggICAg
ICB8IDEgLQorIDMgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygt
KQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9kZWNvZGlu
Zy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9kZWNvZGluZy5jCitpbmRleCBi
ZjljYjEzYWMuLjUxODU5ZmUzNiAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEt
Z3J1Yi9saWIvZGVjb2RpbmcuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
Yi9kZWNvZGluZy5jCitAQCAtMjAxNiw4ICsyMDE2LDggQEAgYXNuMV9leHBhbmRfb2N0ZXRfc3Ry
aW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMsIGFzbjFfbm9kZSAqIGVsZW1lbnQsCisg
CSAgKHAyLT50eXBlICYgQ09OU1RfQVNTSUdOKSkKKyAJeworIAkgIHN0cmNweSAobmFtZSwgZGVm
aW5pdGlvbnMtPm5hbWUpOworLQkgIHN0cmNhdCAobmFtZSwgIi4iKTsKKy0JICBzdHJjYXQgKG5h
bWUsIHAyLT5uYW1lKTsKKysJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUpLCAi
LiIpOworKwkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSksIHAyLT5uYW1lKTsK
KyAKKyAJICBsZW4gPSBzaXplb2YgKHZhbHVlKTsKKyAJICByZXN1bHQgPSBhc24xX3JlYWRfdmFs
dWUgKGRlZmluaXRpb25zLCBuYW1lLCB2YWx1ZSwgJmxlbik7CitAQCAtMjAzNCw4ICsyMDM0LDgg
QEAgYXNuMV9leHBhbmRfb2N0ZXRfc3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMs
IGFzbjFfbm9kZSAqIGVsZW1lbnQsCisgCSAgICAgIGlmIChwMikKKyAJCXsKKyAJCSAgc3RyY3B5
IChuYW1lLCBkZWZpbml0aW9ucy0+bmFtZSk7CistCQkgIHN0cmNhdCAobmFtZSwgIi4iKTsKKy0J
CSAgc3RyY2F0IChuYW1lLCBwMi0+bmFtZSk7CisrCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNp
emVvZiAobmFtZSksICIuIik7CisrCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFt
ZSksIHAyLT5uYW1lKTsKKyAKKyAJCSAgcmVzdWx0ID0gYXNuMV9jcmVhdGVfZWxlbWVudCAoZGVm
aW5pdGlvbnMsIG5hbWUsICZhdXgpOworIAkJICBpZiAocmVzdWx0ID09IEFTTjFfU1VDQ0VTUykK
K2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1lbnQuYyBi
L2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZWxlbWVudC5jCitpbmRleCBiYzRjM2M4
ZDcuLjg2OTRmZWNiOSAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9s
aWIvZWxlbWVudC5jCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1l
bnQuYworQEAgLTY4OCw3ICs2ODgsNyBAQCBhc24xX3dyaXRlX3ZhbHVlIChhc24xX25vZGUgbm9k
ZV9yb290LCBjb25zdCBjaGFyICpuYW1lLAorICAgICAgICAgICAgICAgICByZXR1cm4gQVNOMV9N
RU1fRVJST1I7IFwKKyAgICAgICAgIH0gZWxzZSB7IFwKKyAgICAgICAgICAgICAgICAgLyogdGhp
cyBzdHJjYXQgaXMgY2hlY2tlZCAqLyBcCistICAgICAgICAgICAgICAgIGlmIChwdHIpIF9hc24x
X3N0cmNhdCAocHRyLCBkYXRhKTsgXAorKyAgICAgICAgICAgICAgICBpZiAocHRyKSBfYXNuMV9z
dHJfY2F0ICgoY2hhciAqKXB0ciwgcHRyX3NpemUsIChjb25zdCBjaGFyICopZGF0YSk7IFwKKyAg
ICAgICAgIH0KKyAKKyAvKioKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdy
dWIvbGliL2ludC5oIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9pbnQuaAoraW5k
ZXggZDk0ZDUxYzhjLi5jYWRkODBkZjYgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLWdydWIvbGliL2ludC5oCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGli
L2ludC5oCitAQCAtMTE1LDcgKzExNSw2IEBAIGV4dGVybiBjb25zdCB0YWdfYW5kX2NsYXNzX3N0
IF9hc24xX3RhZ3NbXTsKKyAjIGRlZmluZSBfYXNuMV9zdHJ0b3VsKG4sZSxiKSBzdHJ0b3VsKChj
b25zdCBjaGFyICopIG4sIGUsIGIpCisgIyBkZWZpbmUgX2FzbjFfc3RyY21wKGEsYikgc3RyY21w
KChjb25zdCBjaGFyICopYSwgKGNvbnN0IGNoYXIgKiliKQorICMgZGVmaW5lIF9hc24xX3N0cmNw
eShhLGIpIHN0cmNweSgoY2hhciAqKWEsIChjb25zdCBjaGFyICopYikKKy0jIGRlZmluZSBfYXNu
MV9zdHJjYXQoYSxiKSBzdHJjYXQoKGNoYXIgKilhLCAoY29uc3QgY2hhciAqKWIpCisgCisgIyBp
ZiBTSVpFT0ZfVU5TSUdORURfTE9OR19JTlQgPT0gOAorICMgIGRlZmluZSBfYXNuMV9zdHJ0b3U2
NChuLGUsYikgc3RydG91bCgoY29uc3QgY2hhciAqKSBuLCBlLCBiKQorLS0gCisyLjQzLjAKKwot
LSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
