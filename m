Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 850BDE95A67
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:54:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUEt-0001pk-9D; Sun, 08 Oct 2023 09:54:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUEr-0001pT-Lw
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:54:33 -0400
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUEq-0000f5-9s
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:54:33 -0400
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-5859b06509cso2226210a12.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:54:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773270; x=1697378070; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=n2Fa2lLq9kt9EXuqGFI6uHF5GhIgOYSjcT8ZWn0s7Ug=;
 b=T8Uwh9dm1dYcQxlZuiZXIxYSYsXLcHfVvRFIrNO/AjmGQvNZdueUak0DwiTwsjoejG
 6yZiHP51NidWn6AKGAfdWPkCzn1lzedsq7KpNXXVUnRKWqCMpeFiCpZaf2RJJfPgDlWn
 2Y9bOEs97BMS4NIHeOqMVpgiFY1rA4S86eWV8ffThS3FSgLqsy6O6vBPuiPeXD4CChLf
 Anhn/mPeKjUn9VY9ay9DB/UFh89xB5N1cS+h45cV5TYoOjDPHZA/irxcYyqfoI/JEroc
 tPkfRsT6sPYt+65PKQ9phIzlPUWyk50PXnVG9RPA3mY/MI5i0SNbKuZlXcR/VnRob6x7
 l3JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773270; x=1697378070;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=n2Fa2lLq9kt9EXuqGFI6uHF5GhIgOYSjcT8ZWn0s7Ug=;
 b=Q37vtW6+Od6d7xcjLlCu4GnOIpNqxC7aAKE/qyCatfLOGqmU/2hx1Nv5dpk6U+E1M0
 MxlweV8KyCxqStCqHSrh2vOK9uqvn071NvnynHhl0hqx0ZiQKVLWJbdUqE7pl38SEIlP
 9EqugS5lqFvr5wP5C+831RIFzRlfA957A3wznv0iPDTAA/AaoIjx7kCktE7rLD6eblvC
 3R8u+zAvVejbSo22nuAMGLe4AMfzp1Tmoo8Ed6JMq5GuJkMKL1aJ+2wYmlePUWDVn67M
 GaHeIEX7b/8Q7U4aQSVoB0IkZ9aiOqaXYlGOcINd+QXwByqW/QpJ604qh88R95yyKEr4
 DGNQ==
X-Gm-Message-State: AOJu0YxG8bX9Mc5xT5I9RY+0lXge8EjaZ5iPcY268SHLwz/iFvTJ7XBt
 e30y/WbuupiAEUcZ4sJD9lXJEL+B1/Xq6TyNH1+k76i5XCHGeQ==
X-Google-Smtp-Source: AGHT+IErTHPg3F77EsLqYvhwWr9RqDX6N1uNlOfVckS89KyrZrcK7r4NWwCXd2FkKc8WKatw8OVyZ83VThggLnz/TJk=
X-Received: by 2002:a17:90b:8d:b0:274:e37:ab54 with SMTP id
 bb13-20020a17090b008d00b002740e37ab54mr11255127pjb.28.1696773269773; Sun, 08
 Oct 2023 06:54:29 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:54:17 +0200
Message-ID: <CAEaD8JO6MEgrDc-8m72VHjsbG=EJ-EFuQ=e+r77zaspehmJosQ@mail.gmail.com>
Subject: [PATCH 0/13] Fix compilation on various *BSD
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x530.google.com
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
Content-Type: multipart/mixed; boundary="===============2592836586949937241=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2592836586949937241==
Content-Type: multipart/alternative; boundary="0000000000000264c8060734d063"

--0000000000000264c8060734d063
Content-Type: text/plain; charset="UTF-8"

I experienced several build failures and problems on *BSD. Here are the
patches to fix them

--0000000000000264c8060734d063
Content-Type: text/html; charset="UTF-8"

<div dir="auto">I experienced several build failures and problems on *BSD. Here are the patches to fix them</div>

--0000000000000264c8060734d063--


--===============2592836586949937241==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2592836586949937241==--

