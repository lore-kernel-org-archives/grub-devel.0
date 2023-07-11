Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJ5Po-0005Vf-9x
	for mharc-grub-devel@gnu.org; Tue, 11 Jul 2023 00:55:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qJ5Pm-0005VV-N2
 for grub-devel@gnu.org; Tue, 11 Jul 2023 00:55:54 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qJ5Pl-0001uv-5O
 for grub-devel@gnu.org; Tue, 11 Jul 2023 00:55:54 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-992f15c36fcso688610766b.3
 for <grub-devel@gnu.org>; Mon, 10 Jul 2023 21:55:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689051349; x=1691643349;
 h=content-disposition:mime-version:mail-followup-to:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=8fL7JXK06bqK8DkrqrY2cjtGQUkHV218iF7uU3aAZcA=;
 b=VyDL6t62IY/TkOP3lnDpWoElHejIb/UCQeH7MPtyVPPawwrAJ9cDgZ6ogsOtHa2gl/
 SlGoMctvfCsMGmL/c3t9S2m/dcqRCdpYn/FqHaMkhj5URkk5WXo7BzQPfAqu1a6qj6go
 t/wAlWm+7xHc+saTVMYAzmwl5C/N5ADqXNUO6LxcBMv8cYbYp5nS2Pid8hcxwPhD6YZi
 TJ6SwqeC0VN7ikMuBkXd8wwCLfqJFFeuiKQgWRN+dP9/LQE7Dy6ROC2UdgI6vlZ/qEJz
 OkHxRZJCODZQbhmSTAtmcB2jhC+fAzDM8aOMpcip3lCKLSnEUCExpPBmgNktjmW2I+JG
 RfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689051349; x=1691643349;
 h=content-disposition:mime-version:mail-followup-to:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8fL7JXK06bqK8DkrqrY2cjtGQUkHV218iF7uU3aAZcA=;
 b=l/zoRulXK1gEC7tzhUX79Y9/r5wJ0QFirXfu17V5RpAGPRPOXlMGNsX+GRIOVR3yIL
 wCICotxcvEQe5+eQMLDuf4AQvXhIwNPJDWBmpSu1WqHyL2TwZ1djmO3MqjC856J9W1Pu
 Ni4tyvLAIHifUl7uXVuCo7MhS/TXDWcYuRMEmEk8+JxZJFBP4jXo/I0Hahmo5wEjmJmD
 tDEikZzxTNI1VpsYXu/0fPVpNPh/tdG9zZN4OFD2uc2s+hiWhf/2FQk9r/izfP8AY72m
 g7fPTtXhG+8pTbQ8dtyApOmvMI53XC5OTdogKTeRpQCnbrFMLqQVyWG7LPvNQzqqn/lN
 rzCQ==
X-Gm-Message-State: ABy/qLYg7FTSzjP4GUR9o+TSdztgbtLmzmHF/6/C7PJEZlgGjbZekvQU
 UavvNhe8HpoB+4zUPWb7ghme4bsTr+4=
X-Google-Smtp-Source: APBJJlEOQQaq5pgth3TXlYZCKcOvyH9lqd3eOYM0lKvygZa0t/ioZ4RcomJcZsT6N2b5+CXJy0dtlA==
X-Received: by 2002:a17:906:5193:b0:993:d97f:ae06 with SMTP id
 y19-20020a170906519300b00993d97fae06mr10743306ejk.13.1689051348566; 
 Mon, 10 Jul 2023 21:55:48 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 dk7-20020a170906f0c700b009931a3adf64sm610452ejb.17.2023.07.10.21.55.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Jul 2023 21:55:48 -0700 (PDT)
Date: Mon, 10 Jul 2023 23:55:43 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, osteffen@redhat.com
Subject: [PATCH] util/grub.d/25_bli.in: fix shebang on unmerged-usr
Message-ID: <ZKzgz8PhpYaIArK0@dj3ntoo>
Mail-Followup-To: grub-devel@gnu.org, dkiper@net-space.pl, osteffen@redhat.com
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ej1-x62a.google.com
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
X-List-Received-Date: Tue, 11 Jul 2023 04:55:55 -0000

On an unmerged-usr system, grub-mkconfig errors out with the following
error due to /usr/bin/sh not existing:

/usr/sbin/grub-mkconfig: /etc/grub.d/25_bli: /usr/bin/sh: bad interpreter: No such file or directory

Use a /bin/sh shebang to fix the error as well as match the other
existing files.

Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
---
 util/grub.d/25_bli.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
index 6e4538716..26e27a019 100644
--- a/util/grub.d/25_bli.in
+++ b/util/grub.d/25_bli.in
@@ -1,4 +1,4 @@
-#!/usr/bin/sh
+#! /bin/sh
 set -e
 
 # grub-mkconfig helper script.
-- 
2.41.0


