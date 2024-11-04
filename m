Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67F0FD111B7
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 07:34:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7raK-0006a4-7U; Mon, 04 Nov 2024 02:33:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZk-0006J1-VC
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:37 -0500
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZg-0006WE-QB
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:35 -0500
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2feeb1e8edfso16095961fa.1
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 23:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730705551; x=1731310351; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aLMo624j3IX5vyrwdruPaDHZx9qTnuANuAXvSaHHIbM=;
 b=K1Ysi4K1rPtemmEB0xzDVxWkEqV49p57GPIOT6kl0PGOL9IO+SnQH+LXA+HO/G4KMe
 LFlSiNSjfT8yp104jaGqrzSxeDdigi2J7AIuJyc+OJWmrkFZmnNBM/NLU3Ffs/ItApE6
 V8FqFj/tf4udxfYmHimAJZDdCgApS6/uV9cNeEpb++ara+wxPR4YL9vzOxfyxstekNT6
 rHYZ103tS9oI+CarYgTeeM7kQxTQvemmwaQsqHouPT5NknJSytYzW2m0Z174P4rY3kQq
 XTXz3OST5les2/Mgu+paUXGvqZJc2d89WdHh08FtpHky2TwEwcrgRhNsnMREwg6sVuXo
 hWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730705551; x=1731310351;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aLMo624j3IX5vyrwdruPaDHZx9qTnuANuAXvSaHHIbM=;
 b=QDNcKMZu+37Tma5aLN44BDx7DP4/jGSlnpqYo+CngjfQCtvM9+hwj/6yc3gZ6lj7C9
 K1TTRTHsnD72TmrlUv9tETjdDD+GU1f61goAHCXX6u00ox0uuv+MoZhtYLj56U2niksP
 pmCzaZfjVqZxNEbXsmDlO5V8bc0JznCQvgy/URje3CbVGj160cpKwMVoTvDxHtvEYf9A
 kg9yWvi81wKAAgvWc+gs7ftpmR/BLyTr2yzI2tIHArNYZIuXrd680XNy9y5Z9YtMmwH0
 BuYBiOcFoeEx4kcz0mDQNP/WKcDWpi8vQkJuC8ll3hAOblMd6rsO0YTQzxhwzO5ABopa
 RIUA==
X-Gm-Message-State: AOJu0Yyy7nMMIOONci1mJIkF0NmHjU7+5dZnnJLW5Og15Z9q+KGGNTYg
 d5C/TGWLu/9w5uKAEyWkmhDnktKqOOVSxILY8g09BA9kmnoq4vpRGJv0zvifuS4wfApscWqOOPk
 K
X-Google-Smtp-Source: AGHT+IEj7bPYu6F1XVsEVUMgfTfJa6z64yNPhOT4XvyLL89Uq4aBEtVBjxf9NEIxMxstl5sB6b6K5Q==
X-Received: by 2002:a2e:b88e:0:b0:2fb:3960:9671 with SMTP id
 38308e7fff4ca-2fedb7a2aaemr80271841fa.15.1730705550740; 
 Sun, 03 Nov 2024 23:32:30 -0800 (PST)
Received: from localhost (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-720bc2c49e3sm6762459b3a.111.2024.11.03.23.32.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Nov 2024 23:32:30 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v21 05/33] libtasn1: replace strcat() with _asn1_str_cat()
Date: Mon,  4 Nov 2024 15:31:38 +0800
Message-ID: <20241104073208.8692-6-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241104073208.8692-1-glin@suse.com>
References: <20241104073208.8692-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=glin@suse.com; helo=mail-lj1-x230.google.com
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
