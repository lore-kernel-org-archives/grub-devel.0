Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C164C3ABC9
	for <grub-devel@archiver.kernel.org>; Sat, 17 May 2025 01:27:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG6KN-0004MU-4J; Fri, 16 May 2025 21:27:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uG6KM-0004KW-El
 for grub-devel@gnu.org; Fri, 16 May 2025 21:27:02 -0400
Received: from mail-il1-x136.google.com ([2607:f8b0:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uG6KK-0000U1-So
 for grub-devel@gnu.org; Fri, 16 May 2025 21:27:02 -0400
Received: by mail-il1-x136.google.com with SMTP id
 e9e14a558f8ab-3da785e3f90so13955665ab.2
 for <grub-devel@gnu.org>; Fri, 16 May 2025 18:27:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747445219; x=1748050019; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=owDFqMra7wfmG+kbbGf6TWJbr7LejSBA+kfNYHUZiZk=;
 b=g95KsMR95+0XWfBOBkx+ccGjRueItePGQsqv2pKGDmuai46WF82nCjTfm1on4ByM+l
 isZG6v7r0ccG1Iq9UD1pE2RFVwTioSIiitb6A1b3whAJSPhyTUFl1KackP232z0pISwX
 QfonOP3oApvPbGj+Trkh4Vv7mHnq6hBIkUgxDm87utCOKjx34FHca6S1WCLtJOQR5MzF
 CDzUrkl5z2eqqD4KgfWeHQQ33D2FUMotCadPMu++3Vjfe45VIzPT0Lct2AgWFvDhsGuY
 jhQOo3Pd60M8lsYjy4pBa9COwYne64ZcsC3rcRnsWffSbWFTXu3Bxr3eUNJef/Mj3Ena
 YgCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747445219; x=1748050019;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=owDFqMra7wfmG+kbbGf6TWJbr7LejSBA+kfNYHUZiZk=;
 b=kgvcagzAbkXB5pihPl2pDyx8rETS126G1BhrKXlRof0ARgL059pzviAURcyrjza77d
 LNMm9adE2WTKIsTvOmHAmpqu1YapaQnL3T2C4wgAELmB2PRI/2SkwnO4vqtuDwo5utCO
 EUkO67XMnWPwHtQV9a+NfCpQgLE80DZfM2MUXo/w+n24EE7gxvkqDFq0oQyg5MPVgoDu
 aqom7sHIe+tm1/VYvmzOQyjjQTOc5sHxk4inof5kGrrO4gbkQVN9gG6jNHjWXJcm8qso
 Xrec4bwa2/+oignU5+mQfUHr1mNWJ/1D1sUbaumecN3+7QeHYxFRyHgTUwfxlzqjjCcA
 RjGg==
X-Gm-Message-State: AOJu0YwlMbXCqY9OlPCc70P7jDETpnZmQ6cxH2UY3RtuSGrwEq7k0Zl6
 0Eqc4tY3r+CVLDJXAVxaCrQuVduLcEc9pfomQe5mbYF6I8UVeRML5IeHzQ9x1jT2
X-Gm-Gg: ASbGncsvM6veP/W0838RxkQ+ePz7cv7NwoRezZ00Oww05ue6INm24qh3pkY98YBl9Lq
 naMLV1FIKJ7s4HN6fkSNLQ324wcUP9FGhm6dMa8Pa/HzkwS6CDQQLIXM0+dP/1+HS6iu7mqgbxM
 tczBmvOn1oShg/g/2TTC0OuxBx5vTD9ujMGZ/ljf9ZlPyNutpjkKrDA4Z+sKiwlDs82M8OtvlqV
 kqKC0IjVl/dTEGDZccGWWMNpGGSSfW1TIdfCfbw+2ZS0Oq3kB3e2m+Ohwn1fLVmpvsH4qsQEMjS
 PAHcngfc8WkHdR1K38+FJ5pauWHluSaHmRXEtzrLBCf1mlEWAuKob16V4N1Kz7tG/ITDTfQNsTf
 q14tSgQPL6oshyDFZOEzYDFtGsQ0GoB81VJv2McZLRD0etEmi5WlNxqL/Dq7BLw==
X-Google-Smtp-Source: AGHT+IEHtGnSzjVcGY6MMCChfZNIH6tkBC1Pgnb2p1W/pH+KrDQxzBrRR6TJIo1jpkJYLfzApt1saQ==
X-Received: by 2002:a05:6e02:1f87:b0:3d9:668c:a702 with SMTP id
 e9e14a558f8ab-3db8574a909mr47770065ab.9.1747445218846; 
 Fri, 16 May 2025 18:26:58 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4fbcc3b1c78sm691951173.57.2025.05.16.18.26.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 May 2025 18:26:57 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/3] fs/fshelp: Avoid possible NULL pointer deference
Date: Fri, 16 May 2025 20:26:45 -0500
Message-Id: <20250517012646.73523-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250517012646.73523-1-adhamilt@gmail.com>
References: <20250517012646.73523-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::136;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x136.google.com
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

QXZvaWQgYXR0ZW1wdGluZyB0byBkZWZlcmVyZW5jZSBhIE5VTEwgcG9pbnRlciB0byBjYWxsIHJl
YWRfc3ltbGluayB3aGVuIHRoZSBnaXZlbiBmaWxlc3lzdGVtIGRvZXMgbm90IHByb3ZpZGUgYSBy
ZWFkX3N5bWxpbmsgZnVuY3Rpb24uIFRoaXMgY291bGQgYmUgdHJpZ2dlcmVkIGlmIHRoZSBjYWxs
aW5nIGZpbGVzeXN0ZW0gaGFkIGEgZmlsZSBtYXJrZWQgYXMgYSBzeW1saW5rLgpUaGlzIGFwcGVh
cnMgcG9zc2libGUgZm9yIEhGUyBhbmQgd2FzIG9ic2VydmVkIGR1cmluZyBmdXp6aW5nIG9mIE5U
RlMuCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4K
LS0tCiBncnViLWNvcmUvZnMvZnNoZWxwLmMgfCA1ICsrKystCiAxIGZpbGUgY2hhbmdlZCwgNCBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2Zz
aGVscC5jIGIvZ3J1Yi1jb3JlL2ZzL2ZzaGVscC5jCmluZGV4IGNiNDE5MzRiNC4uYTlkMjRhOTA4
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvZnNoZWxwLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2Zz
aGVscC5jCkBAIC0yMjYsNyArMjI2LDEwIEBAIGZpbmRfZmlsZSAoY2hhciAqY3VycnBhdGgsCiAJ
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9TWU1MSU5LX0xPT1AsCiAJCQkgICAgICAg
Tl8oInRvbyBkZWVwIG5lc3Rpbmcgb2Ygc3ltbGlua3MiKSk7CiAKLQkgIHN5bWxpbmsgPSByZWFk
X3N5bWxpbmsgKGN0eC0+Y3Vycm5vZGUtPm5vZGUpOworCSAgaWYgKHJlYWRfc3ltbGluayAhPSBO
VUxMKQorCSAgICBzeW1saW5rID0gcmVhZF9zeW1saW5rIChjdHgtPmN1cnJub2RlLT5ub2RlKTsK
KwkgIGVsc2UKKwkgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwg
Tl8oInJlYWRfc3ltbGluayBpcyBOVUxMIikpOwogCiAJICBpZiAoIXN5bWxpbmspCiAJICAgIHJl
dHVybiBncnViX2Vycm5vOwotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
