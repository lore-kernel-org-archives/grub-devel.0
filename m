Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNPH5-0003xQ-1V
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 20:15:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33802)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNPH2-0003x8-B5
 for grub-devel@gnu.org; Fri, 19 Mar 2021 20:15:24 -0400
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f]:39933)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNPGu-0002hC-Jm
 for grub-devel@gnu.org; Fri, 19 Mar 2021 20:15:21 -0400
Received: by mail-pf1-x42f.google.com with SMTP id c17so92205pfn.6
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 17:15:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=66oiLS3nv1jwCQ6kdPlZdu8f87uWRqsK5fZhRW4F8js=;
 b=y84aelWA6/rIchAfHfrH7eo2+vm7PHesFjT9mAeaAOXuRUlMQd55WXM7Dk9ovGhh3i
 SaI6rdxOCh92xxvM0NvPDZJUG47qfR80m+uUAzUaUh5+QRhIt5akJj3b0mFfUtAsHxxW
 EK73vGOPiAoKx0/q6+qtXD1r8cva0LdvyV6PG/VTci1nUSkjiSdutCDnfhj+OitCRfb2
 QL/jDTg5bwBBd6Z01hkCyb0j+0o+ohc+gPrp4NpkDI80raULo9rKss+BD78tN3EPbAvQ
 TJ3sBW0R59Nry3ZP5BK5e7hHves2civa7CZ/KPvQhy6tl9juahAH2RwOAo7zBf729SPT
 8qEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=66oiLS3nv1jwCQ6kdPlZdu8f87uWRqsK5fZhRW4F8js=;
 b=oEtA3Pa5OJzBIW42/dBo1kIqwgxLLmZtc/02d4dawjgD7yWMrYbxjCwdPrtnx/lef2
 jYeNPoyhv9Nh+jy5qliAORYP1OQWygxk2DjKPmBd+d1TnrCyR3uuDFpDi8IsFEzRX4Ok
 cr9nD3xxZZ1ZusvCrFeb7EM9FWeT02pC2U6aY3XKlMadKoJ0rPZhBJvZaru01eHwNDeu
 cR/SVptcGaEOxT0pw/Gz8umDaukGQ8NFYto3YbUnLgKFq+IGz4AOHZGI+6K1Zjf6llz0
 CUmV7T4pz+O47taYrF4D5ImElOyAu4eTGhfqMzE6u1RWWotiNEH322PMBcK70Ao0Ll/u
 k9yA==
X-Gm-Message-State: AOAM532TThUidXCsxlFIubZvaYFxDTGb7VtTalHMhsRPGJva0s1bCzpi
 Ec4JuyiaLHry1gM8B9QWnISWefFGG+gIMw==
X-Google-Smtp-Source: ABdhPJzWHhcWbzStKNN8arudYL9QInFFZth7zDG66+fdUZgxR/K+JavyKKh/uiqQ2lD3AaaQH4YSiA==
X-Received: by 2002:a63:3cc:: with SMTP id 195mr4349345pgd.433.1616199313515; 
 Fri, 19 Mar 2021 17:15:13 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id 2sm6400218pfi.116.2021.03.19.17.15.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 17:15:12 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] Various LUKS2 improvements
Date: Fri, 19 Mar 2021 19:14:47 -0500
Message-Id: <cover.1616198999.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=development@efficientek.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 20 Mar 2021 00:15:24 -0000

Patch #1: Allows GRUB to be more resilient in the fact or unexpected json
  data, thus allowing access to LUKS2 volumes in cases where currently it
  would be inaccessible
Patch #2-3: Add some text to go along with the error in case it gets
  bubbled up to the user
Patch #4: Simplifies some error handling and makes the code a little easier
  to read

Glenn

Glenn Washburn (4):
  luks2: Continue trying all keyslots even if there are some failures
  luks2: Add error message strings to crypto errors
  luks2: Add error message strings to errors in luks2_read_header
  luks2: Fix potential grub_free with NULL pointer

 grub-core/disk/luks2.c | 58 ++++++++++++++++++++----------------------
 1 file changed, 28 insertions(+), 30 deletions(-)

-- 
2.27.0


