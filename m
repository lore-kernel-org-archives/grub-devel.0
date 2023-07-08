Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qI8M8-0001ii-DK
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2023 09:52:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8M3-0001eu-Ez
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:52:08 -0400
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8M1-0000GL-TX
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:52:07 -0400
Received: by mail-qk1-x72e.google.com with SMTP id
 af79cd13be357-7659cb9c42aso248368685a.3
 for <grub-devel@gnu.org>; Sat, 08 Jul 2023 06:52:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688824324; x=1691416324;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=mRY/zs4vh+03KVRGQhWRTvVgSQQcm4Hfrzz59q2XPO0=;
 b=B+sTA5Ew0C8FtigwLcmWk/NSQbvOjHEPancQDZHBWydNAnr8hE1o0jGEnwM/kPw/pz
 wnoLC6u0o/v7G2QYFF5OCkUXooJRSX4kY2jyD+Az//8WNDlnwY1Z3qfVtq36bKQnUdHQ
 qsC2kA1sX3eGFdxZxcvfp2S4gcTH556XyIpM3ooGIQNxGgkEcOlFR3LSphzl5+qIjwRs
 aPVFu/WG1rYivLsLduRMkxwVgE1usDIveY2eSmevRgyoujw4McLIXoRH9Kq2ktf6zNud
 5ElUbNxplPzECOVvwSlML9pWvuVdNZE5CVIbGfwRkgh1xSDaFJ2rMRZqEMEJwOi0+RNh
 RduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688824324; x=1691416324;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=mRY/zs4vh+03KVRGQhWRTvVgSQQcm4Hfrzz59q2XPO0=;
 b=K6zl03KHGblcUjz8Pa1rFyLurptZu2nc8o6GlNDuYW0wfhj7xSezBQFBN6/qsVIcx7
 VagEQP55tMA4TmLz205ZvghSBduOdDMP9xJmYbBSLQ7QYYX9OYrV1ZYAHNIw55I0G/M+
 xP4+R2MZaCjWb+zMLF8fhjtZ9HddWWnTuORowV48o4JdlMWMJWQduySL1mfpOt1ebO9V
 C8lqciwxYefbxxOuiOu+aAXlzhmgMypwFszvMiWNYwwQErTpHgo7k+VSEpsOgXR21C5C
 xTQGF3yt9ZdabqAXbM8RXfBKqhZCHb1gjLPWVrQWjI5q9C3CCAdfCXwsy797e+DW6R+X
 ICqA==
X-Gm-Message-State: ABy/qLa4+iUE8VKaTB3MLI9hUkayih1w6zQ2CDq6ohQUosNZAro1Kk3a
 LrG3qsMswu+gsHhJLWpDCH0O+uQrTR+v9oWHbzsRJYPk1+E=
X-Google-Smtp-Source: APBJJlELWr0aA0tJmagf9ecHOzKdRRUoyF3Ijn6lF+R72IbXEcl7MI7c5oqxHDAR3HIqS6Q118V0m2Tyb5T4aDOEdyg=
X-Received: by 2002:a37:2cc1:0:b0:765:a651:a11d with SMTP id
 s184-20020a372cc1000000b00765a651a11dmr8363465qkh.36.1688824324111; Sat, 08
 Jul 2023 06:52:04 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 8 Jul 2023 15:51:54 +0200
Message-ID: <CAEaD8JOypiUfb-4zF3geK3QcEnEnWUZBdwds2EdJ9L9fmrvBcQ@mail.gmail.com>
Subject: [PATCH 0/4] ZFS fixes
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ed43e005fffa0dc2"
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=phcoder@gmail.com; helo=mail-qk1-x72e.google.com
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
X-List-Received-Date: Sat, 08 Jul 2023 13:52:10 -0000

--000000000000ed43e005fffa0dc2
Content-Type: text/plain; charset="UTF-8"

My GhostBSD partition has triggered few bugs in GRUB ZFS code. Here are the
fixes

--000000000000ed43e005fffa0dc2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">My GhostBSD partition has triggered few bugs in GRUB ZFS =
code. Here are the fixes=C2=A0</div>

--000000000000ed43e005fffa0dc2--

