Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8237CAC5A7
	for <grub-devel@archiver.kernel.org>; Thu, 25 Sep 2025 14:00:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1mW5-0007v1-LU; Thu, 25 Sep 2025 10:00:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nagy.elemer.karoly@gmail.com>)
 id 1v1mW2-0007rS-IL
 for grub-devel@gnu.org; Thu, 25 Sep 2025 10:00:10 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nagy.elemer.karoly@gmail.com>)
 id 1v1mVB-0003hh-Tg
 for grub-devel@gnu.org; Thu, 25 Sep 2025 10:00:10 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b2ef8e00becso204386066b.0
 for <grub-devel@gnu.org>; Thu, 25 Sep 2025 06:59:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758808750; x=1759413550; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=0nzhq3duaWVye73LU3EclOpmGKVBJQCIdYqiqlFixKo=;
 b=aDsMFAlzt0jpmv7Zst70Twysqz4erkMSZ5zTzbKFv1bMi/tLRQASuSTRwsxi806pvA
 dBIqmuIieogvyjwAJiQHuDf7fLd4DmJYtBcgLAmD1CgkLxX757yW3IYPazLsN8FTE2bP
 yo8kzcdxd9ONEhlJvjXhBjkFbVfdkd9D+hfhPpavs5ktQ8F2TeFarkAHFry5gcShkBR4
 7ozGGszdL3MMcOw5CaSoa1uFzhGcn3vWCIdcU44g0zBgKS8mWMWv8c0baltyq2qF1rEt
 SdT0LUrxMio5HOhOGgb+YhjaFaALXHDUHTWAqK2IhPqAp4crAARpeB+SjVN3DXjvsT/x
 hYcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758808750; x=1759413550;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=0nzhq3duaWVye73LU3EclOpmGKVBJQCIdYqiqlFixKo=;
 b=kNeJwY6xmwAmEWwpWlgyogdXWN7B4e4iJtKxsbkIBVzHTZrs/8ur5mEmWG+mtxT2nD
 qAq8hOibqYV57neUBfKU/y5/iNUPyHvH++7pB3uHMyiVFONBdyR6wNrg/8Tc90TNeUPx
 r6AWvqH7VxLPcxLrPbulKNs8CGhOAb+int1wqVrIWkOfcoOo1iUSQKXW/V0Yc8rm30dU
 +vJxmWJCx4oj4zc4kDlJA3ix5omdPzXxhfB3bm9ykvPRMgAzUWKiCmFppt9S/KIEfJaL
 L3zcLQIQ4uBg9Pnu7Ti+LfLtrpKILgcRtCiZ4yIDQW2SHyMs/r7by1tdR/X3zrAG/ZdZ
 SHNw==
X-Gm-Message-State: AOJu0YxVmFLuiUBCGEUj1tLIKCAHua2QoT6YZV0TXHCj2ZIYpFbMxNyC
 b3ytYqUwy3q/Z4bE+0eZ99Opq6BufKO76T9EamJN/wWv9uI0w5n2mUlp3oJ6zv4/dV0hu2lWQZj
 Ll3w0+gyZOOhyYsDBSLJIYGc9pch75Ffpmgi9
X-Gm-Gg: ASbGncsSt7b7c09qFhoXQJFjWnnxGtKZqKAJBbsU+hDXIzUbSWr1nbQyAs8EPFE5IsS
 ZyjS2+g6hc/RHiuqJ+IAxrAnA8BCLDV0L63pUXOdBe3thKiNU3KjOYTEgwm7hCLE1SClYRijaTb
 WcYBVFQhnYPYdYr7PtwDbSEyllNs8UAqeRh0azIDddbLvLWpUwLXSTL9bdcqDFT+agaSHC0GRx4
 cCwjgNTFNERPLAGjwTMS3ZSlWSYJH2nPIlIXT0=
X-Google-Smtp-Source: AGHT+IHFa8NWHZjGS0xGD80VeNoB/rKPi6EbR8mLpQYi0xw/dl8msx6cSqLTUivtml0ghAuGfhhDMXlaA9BNiKJfG+E=
X-Received: by 2002:a17:906:9f8d:b0:b07:c905:9e1d with SMTP id
 a640c23a62f3a-b34bf37301fmr403082266b.62.1758808749850; Thu, 25 Sep 2025
 06:59:09 -0700 (PDT)
MIME-Version: 1.0
From: =?UTF-8?B?TmFneSBFbGVtw6lyIEvDoXJvbHk=?= <nagy.elemer.karoly@gmail.com>
Date: Thu, 25 Sep 2025 15:58:53 +0200
X-Gm-Features: AS18NWAqqkVH77VMHxHSCAnsOuieajum7UJCICi2cODBj6fiGWhykIRgZ6k6qmg
Message-ID: <CADJGEyFTpbDA1=Ao-+R=Ap4MaoLQqE1gr95d+wMYS0+v0hOEYw@mail.gmail.com>
Subject: [PATCH v1 1/1] Hint missing zstd support for PvGrub2 "not xen image"
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=nagy.elemer.karoly@gmail.com; helo=mail-ej1-x62f.google.com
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

RGVhciBBbGwsCgpEZWJpYW4gaGFzIHN0YXJ0ZWQgY29tcHJlc3NpbmcgdGhlIGtlcm5lbCBpbWFn
ZXMgaW4gdGhlIFRyaXhpZSByZWxlYXNlLgpUaGlzIGJyZWFrcyBib290aW5nIHhlbiBrZXJuZWxz
IHNlZWluZyBncnViIGhhcyBubyBzdXBwb3J0IHRvCmRlY29tcHJlc3MgdGhlIHpzdGQgaW1hZ2Vz
WzFdWzJdLgoKVG8gaW1wcm92ZSB0aGlzIHNpdHVhdGlvbiwgdGhpcyBwYXRjaCBhZGRzIGEgaGlu
dCBmb3IgWGVuL1B2R3J1YjIgdXNlcnMuCgpUaGFua3MsCkVsbWFyCgpbMV0gaHR0cHM6Ly9idWdz
LmRlYmlhbi5vcmcvY2dpLWJpbi9idWdyZXBvcnQuY2dpP2J1Zz0xMTAyMDY2ClsyXSBodHRwczov
L3d3dy5tYWlsLWFyY2hpdmUuY29tL2dydWItZGV2ZWxAZ251Lm9yZy9tc2c0MTY2My5odG1sCi0t
CmRpZmYgLXBydU4gZ3J1Yi1wcmV2L2dydWItY29yZS9sb2FkZXIvaTM4Ni94ZW5fZmlsZS5jCmdy
dWItY3VycmVudC9ncnViLWNvcmUvbG9hZGVyL2kzODYveGVuX2ZpbGUuYwotLS0gZ3J1Yi1wcmV2
L2dydWItY29yZS9sb2FkZXIvaTM4Ni94ZW5fZmlsZS5jIDIwMjUtMDktMjUKMTU6NTQ6MDkuODU0
MzM0NTI5ICswMjAwCisrKyBncnViLWN1cnJlbnQvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hlbl9m
aWxlLmMgMjAyNS0wOS0yNQoxNTowNjozNC44OTc4MDYwNzggKzAyMDAKQEAgLTg5LDcgKzg5LDcg
QEAgZ3J1Yl94ZW5fZmlsZSAoZ3J1Yl9maWxlX3QgZmlsZSkKICAgZ3J1Yl9maWxlX29mZnNldF9j
bG9zZSAob2ZmX2ZpbGUpOwoKIGZhaWw6Ci0gIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywg
Im5vdCB4ZW4gaW1hZ2UiKTsKKyAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAibm90IHhl
biBpbWFnZSAob3IgaW1hZ2UgaXMKenN0ZC1jb21wcmVzc2VkLCB3aGljaCBpcyB5ZXQgdW5zdXBw
b3J0ZWQpIik7CiAgIHJldHVybiBOVUxMOwogfQoKLS0KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
