Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2CE0E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:11:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUVI-00082C-5v; Sun, 08 Oct 2023 10:11:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUVG-00081Z-De
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:11:30 -0400
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUV0-0004Et-1y
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:11:23 -0400
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-1c7373cff01so35028215ad.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:11:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696774272; x=1697379072; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rzCkn4L7P4uFReyqEqBqz2b/6ucyNl5GnO0YpopKJDk=;
 b=fgzr0n/uSnvjm2TH6UAeNQutEnUoG7lDdo4IhNDalu0QvjqY4odcPUNWX7hr130d2D
 leClno9UV5AQ5NfDuq/5CIfa5+PNWcenUa5D6LHxcuuxfybi/Xs0MYJKoDHPypY8FVbs
 oRHgq5TAzZ5Z3plUuHv4doyu1zx0tMLAlxdXFmA8c2LY/U4SnYcanwwv+CbsVO5kSGix
 ndLOOhBGDeg581CYYz/EtilrxMJcuBBVGHoDfWLFjVKE9DfeJVvftKpUeGBLxdztpyjl
 a3kJrASP+e6Wh8eSmGVsaIr+cUe66AFTX4qJPIXKK9Bd5+YGhlJs1lPB8HtotT8qNQol
 uGNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696774272; x=1697379072;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rzCkn4L7P4uFReyqEqBqz2b/6ucyNl5GnO0YpopKJDk=;
 b=sjGzEjznVqgHN24+ykjyZ7cEtCEVtJwZiJS9hZKUg2eYiWSIUm2yjxe9L1pu+HDZFG
 mcsAuKuUh4pSH2HmuqO4+7qUyfS9d7LMf2CB10JZuAwsLdRoWgFJc9d5TcTfmNHacUWK
 jMzlsEYEX/Xhu4oxS2JduHE4feSACLEHA8Ax3O9COIMJH7pTq0RTPpJzKzQb4nV/K2aG
 5of0wD/1qlQrwf2Q0R2WL9CiEgMFa7rGVp40TUyPJXei7jDcoSfGahw/pvk1Tno+E92x
 q0G6Xnq0ohHWUUiMM/1GF7rk4y+0s//pfofx9dTGB3zbdtK1NhkuW0DeCSOPJWHzjPR0
 nvyA==
X-Gm-Message-State: AOJu0YzmnQzt6HcrbgMes/wpdAA8BhxOeAIsvSyWgUFts2TarGn6IboK
 avQaP3wkafwnHr5iDZfWKw2bpNE+Rh23ZJ1Gc9SoKv+RSfwxPg==
X-Google-Smtp-Source: AGHT+IH9GQ4zEwmfgwlSVSF+vC38dg8WC48hCJ8I8Fe+IjSvBraT8xNe7PyLhE4QsSz/SoF9pIALzJwtZYC5Gp+b6yk=
X-Received: by 2002:a17:90a:634c:b0:277:7810:ac74 with SMTP id
 v12-20020a17090a634c00b002777810ac74mr16963292pjs.10.1696774272093; Sun, 08
 Oct 2023 07:11:12 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:10:59 +0200
Message-ID: <CAEaD8JMpCn9umv+K1qa+-+FmG0RW6qrfUSikvZzJpzBsdTb7ZQ@mail.gmail.com>
Subject: [PATCH 0/4] Fix escaping of zfs bootinfo for solaris
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=phcoder@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============0733149710986790500=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0733149710986790500==
Content-Type: multipart/alternative; boundary="000000000000c091540607350b07"

--000000000000c091540607350b07
Content-Type: text/plain; charset="UTF-8"

Currently Solaris/Illumos are unbootable if device path contains some
characters including comma used in PCI names

--000000000000c091540607350b07
Content-Type: text/html; charset="UTF-8"

<div dir="auto">Currently Solaris/Illumos are unbootable if device path contains some characters including comma used in PCI names</div>

--000000000000c091540607350b07--


--===============0733149710986790500==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0733149710986790500==--

