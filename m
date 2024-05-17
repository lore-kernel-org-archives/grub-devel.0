Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD996C25B78
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 07:47:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7sI9-00079v-J2; Fri, 17 May 2024 03:46:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sI5-00078S-4u
 for grub-devel@gnu.org; Fri, 17 May 2024 03:46:09 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sI3-0003Ml-DF
 for grub-devel@gnu.org; Fri, 17 May 2024 03:46:08 -0400
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-51f4d2676d1so352483e87.3
 for <grub-devel@gnu.org>; Fri, 17 May 2024 00:46:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715931965; x=1716536765; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XawvBrIcxKyhd3ymgHQIhyQu7ZjBW7IGupo2yJNv+W4=;
 b=iXiJnrKEKkR6Pau7qjrn9GFdqskVNCKfqN/uNTw7yEHlOUiHqFn5WWxapqgZPaRwhQ
 Sy1d/qCE515DfwhXpfjcQVY2z0vp0tvPoQipRbh5pEL9oyIpmJPj/1LEDiLgKhma/74L
 PxuRvO/lTanpWEhQyNcKdpSpIvzmaxkKOKCQNnRzqWn8lNPrY+LaoTbxhRZXjaP8sxfR
 /0eW4IOdIhLHnXtFqePIjQb9TYZsj+ZHVWSaEPwKEOggNlZTNFojO3qf/RUiQ5x5Wggx
 aIeULnJ+YYKNKIHkJ0VWDrNsyVMBC89jv/OCq/rU5wDvWb6EJeltbZxVqJCVnjQ6Qm1w
 2yqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715931965; x=1716536765;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XawvBrIcxKyhd3ymgHQIhyQu7ZjBW7IGupo2yJNv+W4=;
 b=vWC0CDQPMAIflOeii+rFxL2TuFK4Tq9Q5VzU+95n/Wb9HraL0Shi+K9kx6YsiaPu51
 Hz2ZeuvO32LZe67djIuenfhupQswCgUxkp+5bua+EVzcpjtc+pvcEAsokjoOAQ/KxVb+
 9JMuixsmUyvK5lbRkYnLKyR2snRaMqOjgYeNT5A/S7QdJw5J6fjrQfJyXgl4FHbxel0d
 8vXH8qLgyXCSYdCKh803HYT9On3rzqVDGUWEdAR/tnrqojFGe4qIaq8DrBTuaUa3b1jw
 YMmXihKnFM3dxooT04u9jwNXLHvt3Kt8/6VZG5Il5TSBJqQ0sNoZPgXgYEUJzcH67jMb
 3O8Q==
X-Gm-Message-State: AOJu0Yw9VJwMVVtuk+uG9i6G9Eq77cinFzRfqDHvnHx6JyNvSYPAqgGi
 UrVOL23VDM6WtVWHco4fou+x7Dr3NqKVjQ7tBgCpRdGKiF0XSBJUNykZ/SDVeEv4qg==
X-Google-Smtp-Source: AGHT+IF/7mNnmFJwZDJBnoBxQDVwCdmqJ9JEAGYWXxWe/DN8/6Rl5j//d6SapiSsoEmzUNY8XQkxNA==
X-Received: by 2002:ac2:4309:0:b0:518:bc7c:413a with SMTP id
 2adb3069b0e04-52210276505mr11246697e87.69.1715931964746; 
 Fri, 17 May 2024 00:46:04 -0700 (PDT)
Received: from localhost ([5.165.219.191]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-521f38d8ae2sm3304110e87.204.2024.05.17.00.46.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 May 2024 00:46:04 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 4/4] loader/bsd: Add missing zeros
Date: Fri, 17 May 2024 10:45:40 +0300
Message-Id: <20240517074540.2576-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240517074540.2576-1-phcoder@gmail.com>
References: <20240517074540.2576-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12f.google.com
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

a2Vybl9lbmQgaXMgNjQtYml0IGFuZCBzbyB3ZSBuZWVkIHRvIGFkZCB0aGlzIGFkZGl0aW9uYWwg
emVyby4KZW50cnkgaXMgdW51c2VkIGFuZCBpcyBleHBsaWNpdGx5IHplcm8gaW4gb3duIEZyZWVC
U0QgYm9vdGxvYWRlcgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jIHwgNSArKystLQog
MSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYv
YnNkLmMKaW5kZXggYWYyYjdjYjlhLi5lZTZmYWZkNGQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
b2FkZXIvaTM4Ni9ic2QuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMKQEAgLTkw
MCw3ICs5MDAsNyBAQCBncnViX2ZyZWVic2RfYm9vdCAodm9pZCkKIAogICBlcnIgPSBncnViX3Jl
bG9jYXRvcl9hbGxvY19jaHVua19hbGlnbiAocmVsb2NhdG9yLCAmY2gsCiAJCQkJCSAgMHgxMDAw
MCwgMHg5MDAwMCwKLQkJCQkJICAoaXNfNjRiaXQgPyAzIDogOSkgKiBzaXplb2YgKGdydWJfdWlu
dDMyX3QpCisJCQkJCSAgKGlzXzY0Yml0ID8gNCA6IDkpICogc2l6ZW9mIChncnViX3VpbnQzMl90
KQogCQkJCQkgICsgc2l6ZW9mIChiaSksIDQsCiAJCQkJCSAgR1JVQl9SRUxPQ0FUT1JfUFJFRkVS
RU5DRV9OT05FLAogCQkJCQkgIDApOwpAQCAtOTYwLDkgKzk2MCwxMCBAQCBncnViX2ZyZWVic2Rf
Ym9vdCAodm9pZCkKICAgICAgIHN0YXRlLnJzcCA9IHN0YWNrX3RhcmdldDsKICAgICAgIHN0YXRl
LnJpcCA9ICgoKGdydWJfdWludDY0X3QpIGVudHJ5X2hpKSA8PCAzMikgfCBlbnRyeTsKIAotICAg
ICAgc3RhY2tbMF0gPSBlbnRyeTsKKyAgICAgIHN0YWNrWzBdID0gMDsKICAgICAgIHN0YWNrWzFd
ID0gYmkudGFnczsKICAgICAgIHN0YWNrWzJdID0ga2Vybl9lbmQ7CisgICAgICBzdGFja1szXSA9
IDA7CiAgICAgICByZXR1cm4gZ3J1Yl9yZWxvY2F0b3I2NF9ib290IChyZWxvY2F0b3IsIHN0YXRl
LCAwLCAweDQwMDAwMDAwKTsKICAgICB9CiAgIGVsc2UKLS0gCjIuMzkuMgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
