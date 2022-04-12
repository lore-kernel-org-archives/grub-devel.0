Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1neJqu-0006kX-E7
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33958)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1neJqs-0006jk-Py
 for grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:50 -0400
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830]:35513)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1neJqq-0002zr-Sn
 for grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:50 -0400
Received: by mail-qt1-x830.google.com with SMTP id z19so19597646qtw.2
 for <grub-devel@gnu.org>; Tue, 12 Apr 2022 09:58:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=1DeiZdlC6MXDT+t/gvnhx8w1+KUGLka+xn6q+UbtSSQ=;
 b=HKo0ZaLIP+SW3XGcvLt6PM+fBFwOG8QmhrTtPmcjtsSEzQkQ1JKHRFlOAdb3meOOye
 94LpZ7ObYRtCAyqhhmVVSG4Pr/MAZFtwS4tRUmKtU3c9kTXswH7LXwLqG+pMQlD2a0md
 6C7cBPUnwDj4xWZut5+4v+c0IQocjzfYNStJB8aPk0fRy5uHiZkHc4MbtBeCHmqdzsKA
 kDhrcFRl6oWHAlkxqCzmGc5HsWeEa3scYu+leCWwEw9tkpXYCmIq3omNbdAFrV5j6VMD
 aPdSCwRnSn6EiThWfdiEfYUHCWOQNqGUBsiyD2vHhnJXivmAPDFsClpk8O/2In21Gal0
 sjqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=1DeiZdlC6MXDT+t/gvnhx8w1+KUGLka+xn6q+UbtSSQ=;
 b=1I8JzpEILQK8nMxOcD98RcWhc5hxsFw0BbNQ+Kh5KUXA+XlnBMOgtKVkYjeUqkkPlU
 YadEcUw7Y85b4sc/KLbii5/36+j2mLj16YcKOCLpUWtPE873OSB9OQuz30112lG86m6Y
 ejq65v2Es+iFyjEQeunRN0vXwMD3uC1G4eiBPdM94hkDvHY29tKQFuOs/DybvuCBYSf1
 TvCJYuWjWQwyvAf3FpCdR34kdHKt9fDV8TXDs0gUA46iJqs/TQj3oqJNd1aaMDOLl1Vc
 8LrA2N4YuBmh6F1n+C6sTZP192EHjw5cOCia+tXvIvvibv7l7atiOXuIyr1KDD+qOlUb
 ctYw==
X-Gm-Message-State: AOAM533JMg/0ZmR062asIpVwNEtpAu7Kw0+YvtiljHE/U/zHUWYcV1Qt
 KNQ6to1fWVGtJdO0szStU6OQ9pQz5lC8gQ==
X-Google-Smtp-Source: ABdhPJzUWe50HLAn37iobG200Aho8I0AEHs3MhVWS+dgiMqIBm/T+1wxa1rrbR6fBJZqg4os9Tz35g==
X-Received: by 2002:ac8:5bc4:0:b0:2e1:c841:361d with SMTP id
 b4-20020ac85bc4000000b002e1c841361dmr4101380qtb.208.1649782727180; 
 Tue, 12 Apr 2022 09:58:47 -0700 (PDT)
Received: from localhost.localdomain (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id
 8-20020ac85948000000b002e1cd3fa142sm29279666qtz.92.2022.04.12.09.58.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Apr 2022 09:58:46 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/3] doc improvements
Date: Tue, 12 Apr 2022 16:56:17 +0000
Message-Id: <cover.1649782409.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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
X-List-Received-Date: Tue, 12 Apr 2022 16:58:51 -0000

The second patch tries to make more clear how one can use the conditional
list for if and while statements. And the third patch fixes a formatting
error which currently makes the online manual difficult to read in that
section.

Glenn

Glenn Washburn (3):
  docs: Add note that drivemap is only available on i386-pc
  docs: Clarify meaning of 'list' and 'cond' for 'if' and 'while'
    commands respectively
  docs: Use correct list format

 docs/grub.texi | 41 ++++++++++++++++++++++++++---------------
 1 file changed, 26 insertions(+), 15 deletions(-)

-- 
2.25.1


