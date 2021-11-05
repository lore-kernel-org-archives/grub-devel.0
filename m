Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mj4eX-0002pR-NI
	for mharc-grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45686)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eV-0002kV-MC
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:27 -0400
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c]:42925)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eQ-0005ss-GX
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:23 -0400
Received: by mail-qt1-x82c.google.com with SMTP id h17so5763595qtx.9
 for <grub-devel@gnu.org>; Fri, 05 Nov 2021 12:13:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=mNXi3a8Qfra1oEtC1f+6hcxRNTiBtgVFcd50ZY/AeiI=;
 b=LZzYcHiUkmPY7qwusk2Gx/wb8vRBbo+1TRAtmpv+JGvzTF4UegyDETEviRN5Plqs/k
 HXih3ZaKDMiDr0eBjJ09xYPlY0WhC879CYMxvq7RhVS3P9GUQnCiZXmVJ45H7X5Sr3vw
 0mkHoOUnL6MqZY4NDsWT3400HEuFsTs8LLrfcmm1JIDtoCzb/m+hDnGzUN+0IWOhOO6i
 JCJPMslVpd5jYGy2sShmQ8aGu5tW6w7TlmWqXNZ0fyO/7UBTKiqZ6KceO+EltktdHt0w
 w+oCykYGwiB2k52/A+oBbT3/I9cIOF/DYJaqrIl/CgW+rDawB0NNERO9Qg1Z+KVBat0r
 5enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=mNXi3a8Qfra1oEtC1f+6hcxRNTiBtgVFcd50ZY/AeiI=;
 b=5/v5cE5wNsuEWMwbRpGJezc/V5meoyCoSFyPH6PQeZ1nSX0JTQHYEazca/TKKQrkJB
 NnszeaRNTqdvHBvh4w6nqK2eQ0Nj/y6SydZLmPjEjCwob90oOSZ2Zi5BPI0AQJsnOJLd
 zR7rMR6zf4McnekperrIxNXr55jdLAFKX+ppP3DcYJHGW10zCNccQkT6EIGG0Z4PDfw2
 X/vXRJqPni24eEypSIWOb+W4EWq40hV1yGVYp409rT9ThOS1LMOiYqE+Ope/dV850AxF
 tVKNoUQvxBYFvZMZizFZhyHnjJE3UNucknkr5UdXTmyXTYRT6ogmA2HGxdK4mFGDl2pC
 WfVg==
X-Gm-Message-State: AOAM5330kYAf1b2WlcgnIBKTSjZYVPxhryJuxiGi6EK64HGPVK7j00al
 dfeil7bL2hV+2YyNazP0+zZW1Q==
X-Google-Smtp-Source: ABdhPJxMQEaTRQNvyUZTn4rSHPkJRZGs3UtM6iPFziBwcMthJCdcstfaINvWS4Wg3A+GnqZNaj9L2A==
X-Received: by 2002:ac8:5b8e:: with SMTP id a14mr16719997qta.40.1636139599433; 
 Fri, 05 Nov 2021 12:13:19 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x7sm6495454qkp.62.2021.11.05.12.13.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Nov 2021 12:13:18 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] Documentation improvements and fixes
Date: Fri,  5 Nov 2021 14:12:54 -0500
Message-Id: <cover.1636139441.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 05 Nov 2021 19:13:27 -0000

These patches are pretty self explanatory. The first patch was requested by
Daniel and Daniel suggested the link to the INSTALL file from the git web
repo.

Glenn

Glenn Washburn (4):
  docs: Add sentence on where Debian packages can be searched for online
  docs: Update development docs to include information on running test
    suite
  docs: Fix broken links in development docs
  docs: Add documentation on packages for building documentation

 INSTALL            | 12 ++++++++++--
 docs/grub-dev.texi | 22 +++++++++++++++++-----
 2 files changed, 27 insertions(+), 7 deletions(-)

-- 
2.27.0


