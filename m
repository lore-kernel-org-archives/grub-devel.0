Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9ADB7E7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:04:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN65A-0002fd-TY; Mon, 16 Dec 2024 03:04:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65A-0002fJ-0u
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:00 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN657-0000Db-6m
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:03:58 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-385d7b4da2bso3607499f8f.1
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336234; x=1734941034; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=q3s+UI3bPge1t1NBAA+SohZ5vUaWNLJVXy1TCz1K558=;
 b=Pl4BpRXw8UCEto+kYGpcWE7cB8CWJSEarBAxCqTxWA3jwLCTJ1SKhSBh/yFdWzppsQ
 bqhl1zmY0PFr8XO923xX9LR/pXYjuwroolP4dqELZlH6Fhh7nKmLZNcTK5z605/nOec3
 Kz/8PcYmiFEaYDFdNpQVFBrBXRlhvHep1vo6sclXfO4nlwBzkEarKc3cfR0Ypn86frcG
 ymTIfA6RZk9KcCvNrz+9VS+v94/SbuJXiTzlkDifqHB09Rt5Z22zUnIzM2/42DsXGCzl
 Xgyjo/FtNU9JG3YmZd7+zPW61VkHS68Rxjv4YD9aiSntzUzcSySpCtE43xVgtKmg+ALJ
 3Zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336234; x=1734941034;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=q3s+UI3bPge1t1NBAA+SohZ5vUaWNLJVXy1TCz1K558=;
 b=ErcrP6jphjSI+9WyaAQZH2NlNDbjQ6FIVKaRm1pLP6JeE2HlnPjDZkawer97yF1LdT
 Wt8qat4KR791J6RRO7ohnavbwM6LgogNhjGu1vQYjlnAGKo5CwAyL9QPx2KFYeWmlqyb
 xB0n3ypX4v5ikeVQcYV8XNZy+lxHSKqL9U6nPZR5unjn4lwepAHufvX80C0aM+ZAdGLO
 TovKVIYsYP8a+GesO6vBLsFzGPjCJvEbNaoP/FCAT1mK3q8+jC4Q9WsR3fVURyEUhzQg
 8ULPWOy6OtXXWiyjDlolaAIN+RZkFgaabeUsRT19ijBjyoXS6U8NhR5yB0bkAJzhM5eW
 bLWQ==
X-Gm-Message-State: AOJu0YwqKx3ILfugZSLIHkBkWR04NnWME13GH2ErIY7hvXS5b8nStGc6
 krJE4AUxKgSYBZa1PcjTlHlDABnIjdl6QgQsx27w2KnHUyqBukgcQUDhKtu4y0YKU4OLYckUiCV
 2Xlw=
X-Gm-Gg: ASbGncv+klseRMotL1B1EC/OvOomurFkn7peHxYjakZCMY7vtUlJoWuK234kNBS3wXY
 8xFaTfV2VJrzJGyIopvgcycHFEWV8Nu+Hs1qAXxxLaVQ+Dk3n0v3kDChJilYUWmkceCgdHyiVNK
 BzyhqE7Spu5wEa9TVHGI3tjuUWxfldDusFPZv2P8J/xRJ7QrLHtoYMwkda75c1tvoMHzgBqAYjD
 dIvhcJHiEcq5MmPuUyupVQktZnHqobEUyq1yjx3DwFOY2Wq56a6hwBGFuF+sMy601vxHIqpdiTI
 33/HEd/4yuxzDpcP7Hkiotu89uaomqxMvF1wSiEQ97qw2BmB
X-Google-Smtp-Source: AGHT+IGakS2wAUoDH+V2mYXflfkGvnjhf0PsllOsXBc/Neg4+AL7rNL+5R2aTUErAf/aCYk7ukg/Eg==
X-Received: by 2002:a05:6000:1865:b0:385:f996:1b8e with SMTP id
 ffacd0b85a97d-38880ad90dfmr10607031f8f.16.1734336234273; 
 Mon, 16 Dec 2024 00:03:54 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72918bb3a6dsm4136372b3a.136.2024.12.16.00.03.53
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:03:53 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 04/10] grub.texi: Add net_dhcp6 document
Date: Mon, 16 Dec 2024 16:03:33 +0800
Message-ID: <20241216080339.444308-5-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20241216080339.444308-1-mchang@suse.com>
References: <20241216080339.444308-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIGdydWIgZG9jdW1lbnRhdGlvbiBmb3IgbmV0X2RoY3A2IGNvbW1hbmQuCgpTaWduZWQt
b2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEtl
biBMaW4gPGtlbi5saW5AaHBlLmNvbT4KU2lnbmVkLW9mZi1ieTogUm9iYmllIEhhcndvb2QgPHJo
YXJ3b29kQHJlZGhhdC5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAzMCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspCgpkaWZm
IC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAyMDBlNzQ3YWYu
LjUwYTc3OWQxMSAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRl
eGkKQEAgLTUyMDcsNiArNTIwNywxMiBAQCBUaGlzIGluY2x1ZGVzIHRoZSBmb2xsb3dpbmcgY29t
bWFuZHM6CiBAaXRlbQogQGNvbW1hbmR7bmV0X2RoY3B9IC0gQHB4cmVme25ldF9kaGNwfQogCitA
aXRlbQorQGNvbW1hbmR7bmV0X2Jvb3RwNn0gLSBAcHhyZWZ7bmV0X2Jvb3RwNn0KKworQGl0ZW0K
K0Bjb21tYW5ke25ldF9kaGNwNn0gLSBAcHhyZWZ7bmV0X2RoY3A2fQorCiBAaXRlbQogQGNvbW1h
bmR7bmV0X2dldF9kaGNwX29wdGlvbn0gLSBAcHhyZWZ7bmV0X2dldF9kaGNwX29wdGlvbn0KIApA
QCAtODE0MSwxMCArODE0NywxMiBAQCBOb3RlOiBUaGUgY29tbWFuZCBpcyBub3QgYWxsb3dlZCB3
aGVuIGxvY2tkb3duIGlzIGVuZm9yY2VkIChAcHhyZWZ7TG9ja2Rvd259KS4KICogbmV0X2FkZF9k
bnM6OiAgICAgICAgICAgICAgICAgQWRkIGEgRE5TIHNlcnZlcgogKiBuZXRfYWRkX3JvdXRlOjog
ICAgICAgICAgICAgICBBZGQgcm91dGluZyBlbnRyeQogKiBuZXRfYm9vdHA6OiAgICAgICAgICAg
ICAgICAgICBQZXJmb3JtIGEgYm9vdHAvREhDUCBhdXRvY29uZmlndXJhdGlvbgorKiBuZXRfYm9v
dHA2OjogICAgICAgICAgICAgICAgICBQZXJmb3JtIGEgREhDUHY2IGF1dG9jb25maWd1cmF0aW9u
CiAqIG5ldF9kZWxfYWRkcjo6ICAgICAgICAgICAgICAgIFJlbW92ZSBJUCBhZGRyZXNzIGZyb20g
aW50ZXJmYWNlCiAqIG5ldF9kZWxfZG5zOjogICAgICAgICAgICAgICAgIFJlbW92ZSBhIEROUyBz
ZXJ2ZXIKICogbmV0X2RlbF9yb3V0ZTo6ICAgICAgICAgICAgICAgUmVtb3ZlIGEgcm91dGUgZW50
cnkKICogbmV0X2RoY3A6OiAgICAgICAgICAgICAgICAgICAgUGVyZm9ybSBhIERIQ1AgYXV0b2Nv
bmZpZ3VyYXRpb24KKyogbmV0X2RoY3A2OjogICAgICAgICAgICAgICAgICAgUGVyZm9ybSBhIERI
Q1B2NiBhdXRvY29uZmlndXJhdGlvbgogKiBuZXRfZ2V0X2RoY3Bfb3B0aW9uOjogICAgICAgICBS
ZXRyaWV2ZSBESENQIG9wdGlvbnMKICogbmV0X2lwdjZfYXV0b2NvbmY6OiAgICAgICAgICAgUGVy
Zm9ybSBJUHY2IGF1dG9jb25maWd1cmF0aW9uCiAqIG5ldF9sc19hZGRyOjogICAgICAgICAgICAg
ICAgIExpc3QgaW50ZXJmYWNlcwpAQCAtODE5OSw2ICs4MjA3LDE3IEBAIGNvbW1hbmQgKEBweHJl
ZntuZXRfZGhjcH0pLgogQGVuZCBkZWZmbgogCiAKK0Bub2RlIG5ldF9ib290cDYKK0BzdWJzZWN0
aW9uIG5ldF9ib290cDYKKworQGRlZmZuIENvbW1hbmQgbmV0X2Jvb3RwNiBbQHZhcntjYXJkfV0K
K0FsaWFzIGZvciBuZXRfZGhjcDYsIGZvciBjb21wYXRpYmlsaXR5IHdpdGggb2xkZXIgdmVyc2lv
biBvZiB0aGUgZG93bnN0cmVhbQorcGF0Y2ggc2V0LiBJdCB3aWxsIHBlcmZvcm0gdGhlIHNhbWUg
REhDUHY2IGhhbmRzaGFrZSB3aXRoIHRoZSBuZXRfZGhjcDYgY29tbWFuZAorKEBweHJlZntuZXRf
ZGhjcDZ9KS4KKworQGVuZCBkZWZmbgorCisKIEBub2RlIG5ldF9kZWxfYWRkcgogQHN1YnNlY3Rp
b24gbmV0X2RlbF9hZGRyCiAKQEAgLTgyNzgsNiArODI5NywxNyBAQCBhcmUgY29udmVydGVkIHRv
IHN0cmluZyByZXByZXNlbnRhdGlvbi4KIEBlbmQgZGVmZm4KIAogCitAbm9kZSBuZXRfZGhjcDYK
K0BzdWJzZWN0aW9uIG5ldF9kaGNwNgorCitAZGVmZm4gQ29tbWFuZCBuZXRfZGhjcDYgW0B2YXJ7
Y2FyZH1dCitQZXJmb3JtIGNvbmZpZ3VyYXRpb24gb2YgQHZhcntjYXJkfSB1c2luZyBESENQdjYg
cHJvdG9jb2wuIElmIG5vIGNhcmQgbmFtZSBpcworc3BlY2lmaWVkLCB0cnkgdG8gY29uZmlndXJl
IGFsbCBleGlzdGluZyBjYXJkcy4gSWYgY29uZmlndXJhdGlvbiB3YXMKK3N1Y2Nlc3NmdWwsIGlu
dGVyZmFjZSB3aXRoIG5hbWUgQHZhcntjYXJkfUBzYW1wezpkaGNwNn0gYW5kIGNvbmZpZ3VyZWQg
YWRkcmVzcworaXMgYWRkZWQgdG8gQHZhcntjYXJkfS4KK0BlbmQgZGVmZm4KKworCiBAbm9kZSBu
ZXRfaXB2Nl9hdXRvY29uZgogQHN1YnNlY3Rpb24gbmV0X2lwdjZfYXV0b2NvbmYKIAotLSAKMi40
Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
