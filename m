Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qMOSb-0002QV-GI
	for mharc-grub-devel@gnu.org; Thu, 20 Jul 2023 03:52:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qMOSZ-0002QI-Of
 for grub-devel@gnu.org; Thu, 20 Jul 2023 03:52:27 -0400
Received: from mail-io1-xd29.google.com ([2607:f8b0:4864:20::d29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qMOSY-0001jB-DF
 for grub-devel@gnu.org; Thu, 20 Jul 2023 03:52:27 -0400
Received: by mail-io1-xd29.google.com with SMTP id
 ca18e2360f4ac-78362f574c9so20691739f.3
 for <grub-devel@gnu.org>; Thu, 20 Jul 2023 00:52:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689839544; x=1690444344;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=hDsGx5VyRxA7SxFIKTVFOb8hxJGQq+NKSyUkI9zIy94=;
 b=mAhUDkJtcYrQkj7PgUJ0k2uCRugkJ2LDtduL721bRFrdNetYUb3kYawEccWLTsqz7M
 Pc8aC7Hrhk4mGxS/GNh3y8qGBDFDmlGRdtl82YklZY3+VZSIQSelJpEtQ6chi/vaSQmp
 inuW+cFI4zy212nBvT6Sy1hPqFYEdnwOrDWS3rlpiEKBZAsHZ99CGgNsEsDviVo/TpJk
 7COg1Mo/hVml9UpKHv0/bphZR8sc1THV99Dco8srCkBLL0CJwjz4r9Sv6ILPFE5cPz1s
 qWR5/lU1QGBwXwfFrnaaS8bFGxnibpEThx42puKpgsPXzVHLOsCBGwTMuAS+1HdxuBzi
 lWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689839544; x=1690444344;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=hDsGx5VyRxA7SxFIKTVFOb8hxJGQq+NKSyUkI9zIy94=;
 b=GqyNeatI5VApy34lZjOvVFmPeLC8aXzf38l0dBfnkpyjfB6P7K6Q5PljE1Mb4SMmKe
 qlVJKRxSkMjP9EmJ6kC51Gj770/O1dUgBz/bZDk2PYKbzkPZ1NrLOju4vLI2doXOPpq8
 g4t0K/ZoM2Co+0Xw7h6vL+gF4uOUCCWzAc7I/p+6HmJlWpuGYLBoHXk7CSKsemG/VKEo
 +XijzxQmOuIiLuALVcN+BN3KLy1/TI8PyNiLIlTEHENPT/Ag+wTXKzqVjgLMKobpy5fY
 eGwVFcVZMhCJe/RlH9mVQmTzLIxvF11l9FNBDgCTKbLw5EpvKCgg7afdL4kwPi28LI/m
 UV9A==
X-Gm-Message-State: ABy/qLaeoB9DdvhBRThXlAVy6gmvVN2c+yXYZRTm5pNI5aNfUS4+aT9R
 2MOxK92+DFYT+SGWCst1jvSRThumX60oy8HPbDgb1nk03gNOFg==
X-Google-Smtp-Source: APBJJlG6/6f6ZNaScSaZqApXcPjyaRW94Kb/9QKL/RbBaa/T/vvp8LP0zEonT3TnLe1E3QjbAANN451zQWAIbqdX1Sw=
X-Received: by 2002:a6b:dd0b:0:b0:786:ea57:22e2 with SMTP id
 f11-20020a6bdd0b000000b00786ea5722e2mr7502350ioc.20.1689839544339; Thu, 20
 Jul 2023 00:52:24 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 20 Jul 2023 10:52:13 +0300
Message-ID: <CAEaD8JMLuj9iVA2r2FZbjyQ84NBLwduJuJ_UcKB0hRWtrf9Fdg@mail.gmail.com>
Subject: [PATCH 0/4] Fix erroneous escape on illumos
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000c491ca0600e66de5"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d29;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd29.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 20 Jul 2023 07:52:28 -0000

--000000000000c491ca0600e66de5
Content-Type: text/plain; charset="UTF-8"

Illumos needs umescaped quotes in command line for some zfs. This is a
regression. This patchset fixes it.

--000000000000c491ca0600e66de5
Content-Type: text/html; charset="UTF-8"

<div dir="auto">Illumos needs umescaped quotes in command line for some zfs. This is a regression. This patchset fixes it.</div>

--000000000000c491ca0600e66de5--

