Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qES8A-0003Fh-Fs
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES88-0003F6-RW
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:32 -0400
Received: from mail-vs1-xe2f.google.com ([2607:f8b0:4864:20::e2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES86-000881-Nm
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:32 -0400
Received: by mail-vs1-xe2f.google.com with SMTP id
 ada2fe7eead31-443571eda4dso1300833137.2
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 03:10:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687947028;
 x=1690539028; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=u+1OlP5O4DKbpBsF6jQyUFnKe/r7KS5hAmZPBLgjfOI=;
 b=vzqBloftt8STFKUqPi+J4SuMcU4ryUbUHrZ9EjqHvpLH1I8pRRPRcxl/BCsPU7XG90
 yXo9mun1eu3/8lBA3kJxAa03kdNtUb97Zs94HaF7kbUYz+zJItpZk7V94/soVhQfNAuh
 hxSPlmOKEmdQYO3kXqiu690c3sgVt/RyUo9l/YMG2oazpjr9fDEtBsnrjjDbhghmEWL/
 vIStHPxKLpJ20ksIsU41W6hQvnXsUZNnlsF6RpKFLGehcNuy5lWcgnb7E+kQpqNRCSkQ
 d6BRr6eV/jlPUnCGauUJ/33GiZEnoomuLPGFkHQzDMvCXFMFHkqI3phsjcjRACU9A1fy
 sZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687947028; x=1690539028;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=u+1OlP5O4DKbpBsF6jQyUFnKe/r7KS5hAmZPBLgjfOI=;
 b=aywprFvdmkV/cCsrVT3gYnz5+uGuMyaWuKKY7lvljVR6dvXDAQKnMTr7FArlb9rfbg
 wBZvQ5l4N+RlMQscx0NNLfarw3+CdxNjRJdByvSU+Q3em7174DN1dIimFCsuC3oHK2+k
 wgujzugXg1qyV1CwTE60YF+9HYiqaZKFhblrM0mA+AznJatauwKwwSxADfeqgrLkRfNj
 CxY5j9vfuv8TAiLZ1sUBVyu4sWB0c46iJ2/cpnAucyHY6xwFEvY5HpQNVAwS2k1Hyr0K
 zMOmAyyiwMSULTDKWUldYHfc+c4XUUFPvUfiC+WfmKimzsW/AceYSASiAy87gYuHt9iw
 sDNw==
X-Gm-Message-State: AC+VfDxTSPqGx+BsWJK3twzBha90w1xxoBqZ2L8Kk5KZTpMXkFnUx1fH
 hpiI6l7NHLLnzZ0cycN3cS9ecTdrcDNNDViaJyBRbA==
X-Google-Smtp-Source: ACHHUZ7qKTmNjzGxAUH6VUwbFWsBYtJq7wfcsLd+/ihwss/IPSznUQkyVhnd1KIJnseLohdHFRPQuQ==
X-Received: by 2002:a67:f759:0:b0:443:66b9:b8e4 with SMTP id
 w25-20020a67f759000000b0044366b9b8e4mr4960942vso.34.1687947028663; 
 Wed, 28 Jun 2023 03:10:28 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020ab016c4000000b0078cc4e0d7e3sm1833211uaf.27.2023.06.28.03.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 03:10:24 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] Various corrections
Date: Wed, 28 Jun 2023 05:10:06 -0500
Message-Id: <cover.1687946750.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2f;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 28 Jun 2023 10:10:33 -0000

These are all fairly trivial changes, so I lumped them together.

Glenn

Glenn Washburn (4):
  misc: Fix typo
  misc: Add space after comma in function argument list
  docs: Minor corrections
  docs: Add missing assumption

 docs/grub-dev.texi          |  5 +++--
 docs/grub.texi              |  4 ++--
 grub-core/commands/regexp.c |  2 +-
 grub-core/kern/misc.c       | 14 +++++++-------
 4 files changed, 13 insertions(+), 12 deletions(-)

-- 
2.34.1


