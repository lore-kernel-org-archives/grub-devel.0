Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D159AC282C6
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 16:54:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toma3-0006wl-Md; Sun, 02 Mar 2025 11:54:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1toma1-0006v4-1f
 for grub-devel@gnu.org; Sun, 02 Mar 2025 11:54:18 -0500
Received: from mail-il1-x129.google.com ([2607:f8b0:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tomZz-0007Z5-Fh
 for grub-devel@gnu.org; Sun, 02 Mar 2025 11:54:16 -0500
Received: by mail-il1-x129.google.com with SMTP id
 e9e14a558f8ab-3cf82bd380bso33974865ab.0
 for <grub-devel@gnu.org>; Sun, 02 Mar 2025 08:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740934454; x=1741539254; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=poINbROeaPYO4o7BblCAPhGWwTiPi2eklNMWiG1TnEU=;
 b=WCRRnLq2op1FJmormVQjpQ35WtFw5XDG1EpD7n0sD87uSnGB5oZ7uEV96s0ry6tyBG
 JQ4k0mpmLDe2UvBMeAvsEUCFXsyU1XnsrNz/de+a8OHrjIqwKn0syQlb6Bs2zX7m10g7
 rY20AYNj3VpkgVdOuatBc3kHcZS++RZ1VhIi1jImhabfryiJpBSnBw4C5PUfWxZldnTY
 c8oBa39r8anFV5SoJP9rRwpsm4ZlZmSNZbg+eyYGNkIBfD8K5OaA3WRt358+bJEDmtSA
 zV9ZlcTOYJWSs23A4ntzIWbQ+8o+rfRNL6UlLDD4xDyhOJpn0bgazVRepcUe9unbpH3R
 +i8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740934454; x=1741539254;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=poINbROeaPYO4o7BblCAPhGWwTiPi2eklNMWiG1TnEU=;
 b=vJkK9TzbjHHbko22FQDuKcusizEwxSgpIaN/C3nh+Q6SOrVPNuSrQofRhmlDKlJBXB
 ILlbqBy1ouDYVn24KKkzdiX4+CXNrMH9do7a2laNPjLUuxxgoy66hQ/cYOAWcgDePJoP
 0U08hVTd/TaJe+XGbjAQAuiw+XQTbDeb1bL/DckPBRWZMgg5hDQNRCeLhwbEQAWJ9VhN
 AkhKwQxHu/OCL8UhfIz/noaQGm6HXZFTtrG70c3MZAninOwFNvP2MsWbG8WuGtqwb6ya
 doZlZp9qYEr9t3EGrXvycOqox19aSTQ8LSG/g+5WO+VnnyMt6zkkjHBPN3/GSzAwbw+h
 V8pA==
X-Gm-Message-State: AOJu0Yzxp5LIkOi4CJim6l1A06Sat3KR6M57wneBh/uecDdTeTJsmUUD
 cZ5W84yJrWroGq16wvBATJppvk/DAIZOHp4rCYshPKwOMDmlI7qzZ5G8sQxF
X-Gm-Gg: ASbGncv4AELNybxEy6Uw0Bjap/RM70bXyJPsx+O8a8sd5A300DLELkiQuftEcGOstVg
 TXZ5opV24VJvYjkPNe1N+8VNF1OdTtdq6IkQKKq3DtzluJzwThrcM0B1VT7MN4IdHmCn7BMNlol
 ucEDwhHjmKstjFyDVl9w0ZxJIqfYKXrGuP+6LeCKfOE3RJ7VRBC4QzHdRUPbP48WYkbzgot1gIV
 E5l09w1U2L8fciMWr4NH5vRMHsc9UUGGV5fAm1pREOEdjWfRkIA3tyrNbfXo4uNlKMYaTuiaFUF
 O9+p4axHNQqwqG/hZZNjgTohWsiJBC6sILOAOBApIeVqk6ju9M904z05i9Fj2pChSGgypuLWQWH
 0EVaeR7/LpvzkXDD//l8J41F7Lv54VA9CRYXgI6I5qQTZ
X-Google-Smtp-Source: AGHT+IE/KmdUtXFxk4btirXvs2c3jXkGQqRVxZitD2Od0FSt8L8UFzMN1XdYGblhSunPGFqflkYZHQ==
X-Received: by 2002:a05:6e02:180f:b0:3d3:de8a:630e with SMTP id
 e9e14a558f8ab-3d3e6f9b14fmr104147055ab.16.1740934453890; 
 Sun, 02 Mar 2025 08:54:13 -0800 (PST)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3d3dee67efcsm20232865ab.30.2025.03.02.08.54.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 02 Mar 2025 08:54:12 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, glin@suse.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] lib: Fix clang Build - Remove Duplicate Typedef in TSS
Date: Sun,  2 Mar 2025 10:54:04 -0600
Message-Id: <20250302165404.93711-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250302165404.93711-1-adhamilt@gmail.com>
References: <20250302165404.93711-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::129;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x129.google.com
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

dHNzMl9zdHJ1Y3RzLmggY29udGFpbnMgYSBkdXBsaWNhdGUgdHlwZWRlZiBhcyBmb2xsb3dzOgp0
eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX1NDSEVNRV9LREYyX3Q7CgpUaGlzIGNhdXNl
cyBhIGJ1aWxkIGZhaWx1cmUgd2hlbiBjb21waWxpbmcgd2l0aCBjbGFuZy4KUmVtb3ZlIHRoZSBk
dXBsaWNhdGUgdHlwZWRlZiB3aGljaCBhbGxvd3Mgc3VjY2Vzc2Z1bGx5CmJ1aWxkaW5nIEdSVUIg
d2l0aCBjbGFuZy4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21h
aWwuY29tPgotLS0KIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaCB8IDEgLQogMSBm
aWxlIGNoYW5nZWQsIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3Rz
czIvdHNzMl9zdHJ1Y3RzLmggYi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKaW5k
ZXggZTUzOTBhYjU2Li4yZWVmYmE4N2MgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvdHNzMi90
c3MyX3N0cnVjdHMuaAorKysgYi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKQEAg
LTI3NSw3ICsyNzUsNiBAQCB0eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX0VOQ19TQ0hF
TUVfT0FFUF90OwogdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hFTUVfS0RGMl90
OwogdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hFTUVfTUdGMV90OwogdHlwZWRl
ZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hFTUVfS0RGMV9TUDgwMF81NkFfdDsKLXR5cGVk
ZWYgVFBNU19TQ0hFTUVfSEFTSF90IFRQTVNfU0NIRU1FX0tERjJfdDsKIHR5cGVkZWYgVFBNU19T
Q0hFTUVfSEFTSF90IFRQTVNfU0NIRU1FX0tERjFfU1A4MDBfMTA4X3Q7CiAKIC8qIFRQTVNfU0NI
RU1FX0hNQUMgVHlwZSAqLwotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
