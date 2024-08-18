Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2F69FC52D7C
	for <grub-devel@archiver.kernel.org>; Sun, 18 Aug 2024 16:21:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfieh-0005rA-Ga; Sun, 18 Aug 2024 12:21:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfied-0005qs-2q
 for grub-devel@gnu.org; Sun, 18 Aug 2024 12:21:20 -0400
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfiea-0003v9-Qj
 for grub-devel@gnu.org; Sun, 18 Aug 2024 12:21:18 -0400
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-70938328a0aso1845554a34.1
 for <grub-devel@gnu.org>; Sun, 18 Aug 2024 09:21:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723998074; x=1724602874; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ppR6RH2APQHDUsDYOhqLAV9mx6ahkNSuRoqkAAPo0/c=;
 b=i+dfLE4hi7c0ibnud85uQ7L5SwlSGMLFf1P+AMYrCVXzxfJ/fbWj7zU2Fkm7XSO+Id
 h1XENS27DsQRjtWpmlGsEveR1AN2lgX9rZ2dxUS8foicks9F3YCQ0tMTyKfRxIz8q65K
 3ATMxdvzr90NRibvbMc/3sC8hJJNhnlS9T2TyuAVyz0jcaztHsznnTxivn6mE/IoAxHK
 LgWhe27PioRaTHqXUl6Dj+BFLTocTTmEais5abAVcB9GvmU40oWO6xCHVMba6m+zbHAN
 mKG6QXC0TTHKv4dwvKW7kGCslHupijzXD8I8kzbxCM42yn/jvqN6CGTXfCQJPjWFoPMI
 0TBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723998074; x=1724602874;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ppR6RH2APQHDUsDYOhqLAV9mx6ahkNSuRoqkAAPo0/c=;
 b=g52O/Jk8P0lcDoN8pa5D4/OIqrs887PW0Z6AQteE3lqjMajP25eUIyNzSrKztwGZFb
 XtxpZ9On4lZ6+Mfzp6VaIwZ/L9vZgTrcGP9yrYTJenisBmsGxWHhZvMhbvgOaBG8AImz
 FtrRDUuSwW0rKcqCt1YW2dhH1458nKS9fOL7xZ3tUjvMDunDCfMBS/wZVvucYqGR5ALm
 T/bS7CWErQ6yFR/e2RRD/uJ8wGrskCnw3kQlTFFIGR8KL+sulv4djDW4tlA9GwVmA25L
 /hMBgulfjCGy8biuAH0YRlFq3tCLxmST+9t3cvURLk6FTybqhBOjpaabyJbkU08ECDeQ
 dRog==
X-Gm-Message-State: AOJu0YwB9exILBjJHfUEMNAzignUz6b9DgypwOk0dZWHrrc4WcH82oRi
 gOGWfYsm1oH3Cazy6ktYHHW2Moqx3pyFjGU1/+xI3Nasx6h/U0HZUHYiPQ0O
X-Google-Smtp-Source: AGHT+IGXnF+dJtpopCJLNdO5lyT9zTgGqOuWfo2FYJ3H4/mYdBDOaHEWkGWGUYHBizzi10pw7A79EA==
X-Received: by 2002:a05:6830:2816:b0:709:450b:a3aa with SMTP id
 46e09a7af769-70cac8a3db7mr11162151a34.21.1723998074028; 
 Sun, 18 Aug 2024 09:21:14 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-214.cgn.imoncommunications.net. [204.144.197.214])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4536a04e676sm33694161cf.67.2024.08.18.09.21.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 Aug 2024 09:21:13 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] docs: Small Fixes for Network, Secure Boot, PXE
Date: Sun, 18 Aug 2024 11:20:44 -0500
Message-Id: <20240818162045.4318-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=adhamilt@gmail.com; helo=mail-ot1-x32c.google.com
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

Q3VycmVudGx5IHRoZSBHUlVCIE1hbnVhbCBoYXMgYSBmZXcgc21hbGwgaXNzdWVzIGNhcHR1cmVk
IGluIGJ1ZyAKcmVwb3J0cyAoNTQ0ODAsIDYyMDA0LCBhbmQgNjUxNTIpLiBUaGVzZSBhcmUgcmVs
YXRlZCB0byBpc3N1ZXMgaW4KZG9jdW1lbnRhdGlvbiBmb3IgZW52aXJvbm1lbnQgdmFyaWFibGVz
ICJweGVfZGVmYXVsdF9zZXJ2ZXIiLAoicHhlX2RlZmF1bHRfZ2F0ZXdheSI7IGluY29ycmVjdCBz
dGF0ZW1lbnQgdGhhdCAiY2hhaW5sb2FkZXIiIGRvZXMKbm90IHN1cHBvcnQgc2VjdXJlIGJvb3Q7
IGFuZCBhbiBpc3N1ZSBpbiBuZXR3b3JrIGJvb3QgZG9jdW1lbnRhdGlvbgpmb3IgdGhlIHNlYXJj
aGVkIGdydWIuY2ZnIG5hbWUuCgpUaGVzZSBpc3N1ZXMgaGF2ZSBiZWVuIHVwZGF0ZWQgaW4gdGhl
IGdydWIgbWFudWFsIChncnViLnRleGkpLgoKRnJvbSB1c2VyIHBlcnNwZWN0aXZlLCB0aGlzIHBh
dGNoIGltcHJvdmUgLyBjb3JyZWN0IC8gY2xhcmlmeQpkb2N1bWVudGF0aW9uIGFyb3VuZCBQWEUs
IFNlY3VyZSBCb290LCBhbmQgTmV0d29yayBib290aW5nLgoKQW5kcmV3IEhhbWlsdG9uICgxKToK
ICBDb3JyZWN0IGRvY3VtZW50YXRpb24gZm9yIHB4ZV9kZWZhdWx0X3NlcnZlciwgcHhlX2RlZmF1
bHRfZ2F0d2F5LCBhbmQKICAgIHB4ZV9ibGtzaXplLiBPbmx5IHB4ZV9kZWZhdWx0X3NlcnZlciBp
cyBhY3R1YWxseSB1c2VkIChhbGlhcyBmb3IKICAgIG5ldF9kZWZhdWx0X3NlcnZlcikgc28gY2Fw
dHVyZSB0aGlzLCBhbmQgcmVtb3ZlIHRoZSBvdGhlciB0d28uCiAgICBDb3JyZWN0IGRvY3VtZW50
YXRpb24gZm9yIHNlY3VyZSBib290IHdpdGggVUVGSSB0byByZW1vdmUgc3RhdGVtZW50CiAgICB0
aGF0IGNoYWlubG9hZGVyIGRvZXMgbm90IHdvcmsgd2l0aCBzZWN1cmUgYm9vdCwgYXMgdGhpcyB3
YXMgYWRkZWQKICAgIGJ5IGEgcHJldmlvdXMgR1JVQiB1cGRhdGUuIENvcnJlY3QgdGhlIGRvY3Vt
ZW50YXRpb24gZm9yIHRoZQogICAgZ3J1Yi5jZmcgc2VhcmNoaW5nIHZpYSBuZXR3b3JrIHRoYXQg
d2lsbCBiZSBkb25lIGJhc2VkIG9uIGEgZ2l2ZW4KICAgIE1BQyBhZGRyZXNzICh3YXMgbWlzc2lu
ZyB0aGUgRXRoZXJuZXQgVHlwZSAtIDAxKS4KCiBkb2NzL2dydWIudGV4aSB8IDM1ICsrKysrKysr
KysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9u
cygrKSwgMjMgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IGI1M2VjMDZhMWQ2ZjIyZmZjMTEz
OWNiZmMwZjI5MmU0Y2EyZGE5Y2QKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
