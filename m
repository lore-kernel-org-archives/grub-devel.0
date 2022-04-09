Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nd1DC-0003hZ-J5
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2022 22:52:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nd1DA-0003hI-RY
 for grub-devel@gnu.org; Fri, 08 Apr 2022 22:52:28 -0400
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a]:41881)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nd1D9-0002bM-2I
 for grub-devel@gnu.org; Fri, 08 Apr 2022 22:52:28 -0400
Received: by mail-qk1-x72a.google.com with SMTP id 75so3452133qkk.8
 for <grub-devel@gnu.org>; Fri, 08 Apr 2022 19:52:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=yZqqZ18NjwB/7ZSTegCi8BEd3aEQQsX6iOt22y0/vtg=;
 b=fpQLT/T8d2hyrQoGjZujhDOQhu5tkBp0Y97c3OBLGKvRYMQiYEyj5d/SBsehTP6gO1
 XgHpA7+D7nsg5cI48vWDL7vSItKz/BHI1ZAVi1y8ixE8Ki0daCqf9KwcrPEmNTw4sd+l
 gb4sYqUIOH7rTwzw6iKFmMwVRpccfIpmfKn1QMDLmoHXGJMCNb40Tk368k7a8+kB1WuR
 msS/xgqGH0TQHEe1XoubS4zAdFp1JwjpjporjGbUKCKLgtU+W4DYiQaxTaADp7QKyROV
 hpm4LKL2yFOCD6+r3Ph60nIy4SxmcKBxR3gkl5AHpljFReqD0W2Ve8uOuM8Q++W5FovP
 0VWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=yZqqZ18NjwB/7ZSTegCi8BEd3aEQQsX6iOt22y0/vtg=;
 b=ofzw0w8Y1GbUApEGe6W5wniYTFkM8iDQ8UAT4r8KPGcKiZgVYYtY7TQ4Zrjf0VVI3A
 8JI20ZlEE9OorNQoOhvJ6ml4FmeDKLjuYjbnEckX/HiD7bjAwQUEIivvb+oEPKH9RmG5
 0aQM64t4nYfwUbqT8IArMLIbyAuZbQk4jIeBos+GQTBdheRRyRLOgJL2T56hYKdXl+8Q
 yCnsXMkp9u9a3wBOt3W+EsXJrTtUQyvNIt5QVNL+m7t/tg62rZcOsJ2XNbv9Kcw4hORg
 rs0mdOllLyuQHgajOiOSGV8qgSICBw86Hj/79QZaW+I0+SfSOxj5R2ZUtVCiOuNdaF7+
 47FQ==
X-Gm-Message-State: AOAM532NK1qmHMobWB1S+zYRbj/BWHkoZYZAbgK8vZRqGeivT4bD+tcr
 G77E8gZ2qQSam4P6irhpMN1JUg==
X-Google-Smtp-Source: ABdhPJzJZV1JHsU/+2MtphS0jdOsZ/pS0O4EKEa829ZHkbedigRZVFwyCG+fiISr393Sf4Wn5DUqQg==
X-Received: by 2002:a05:620a:1a04:b0:67e:8e1f:e2f2 with SMTP id
 bk4-20020a05620a1a0400b0067e8e1fe2f2mr15080473qkb.377.1649472746085; 
 Fri, 08 Apr 2022 19:52:26 -0700 (PDT)
Received: from localhost.localdomain ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 x20-20020ac85f14000000b002e1ee1c56c3sm20123479qta.76.2022.04.08.19.52.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Apr 2022 19:52:25 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Test improvements
Date: Sat,  9 Apr 2022 02:44:45 +0000
Message-Id: <cover.1649472090.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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
X-List-Received-Date: Sat, 09 Apr 2022 02:52:29 -0000

A couple improvements to the grub-fs-tester. I was seeing the issue with
the blkid cache when running many parallel UML instances.

Glenn

Glenn Washburn (2):
  tests: Disable blkid cache usage
  tests: Give grub-fs-tester temp directory a better name

 tests/util/grub-fs-tester.in | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

-- 
2.25.1


