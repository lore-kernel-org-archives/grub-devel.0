Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2aCS-00013M-Qi
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 10:49:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p2aCR-00011D-DP
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:49:39 -0500
Received: from mo4-p02-ob.smtp.rzone.de ([81.169.146.168])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p2aCP-0004kr-7R
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:49:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1670341758;
 s=strato-dkim-0002; d=novelsense.com;
 h=References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Cc:Date:
 From:Subject:Sender;
 bh=rn/xsGPuXgAWlBtDtTLcQrp2H+UxAZb/mR8+Ar/PU2Q=;
 b=RAXESPiwLwO5M6uqpP7mq4jPUbPe2yrcpaJwq/xhN6X5DIlKg3hT4SAQdB1XVrvmOL
 47/4D7RNv+CspNY1mUf+nVgoMnfxeNvW/OTnS+6QIN4XylB0jpRHqRHScGaIg4f5WYcB
 ZR4MZ20kFcrr4NJYmhgbR7TVk/gErJRgKfWUt4E7oJbsvXAnbgmAajkwATWEqoHCq0Js
 9PyIlUkAyS5PCV5bgpt9FXGxykFAmwMB4nM06Bzbf/TVh14uvDxyoNzV/U3Ki9L1VWmA
 MoSS7WK/xQeb3lhQXJHlBfpphjvDszLUQlWbkEBxhNDStpJNKtf8gVKJbKKoo7wmznmu
 bhrw==
Authentication-Results: strato.com;
    dkim=none
X-RZG-AUTH: ":P28MekyyW/FuRqQOhYGtJMr0YcvcIev3suY5UMBvEvA20G1vQGGVl+SI6/tR6fd+q5jVep+pUOEFHw=="
X-RZG-CLASS-ID: mo00
Received: from localhost.localdomain by smtp.strato.de (RZmta 48.2.1 DYNA|AUTH)
 with ESMTPSA id m281d2yB6FnIuNL
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 6 Dec 2022 16:49:18 +0100 (CET)
From: Markus Scholz <scholz@novelsense.com>
To: grub-devel@gnu.org
Cc: zhangboyang.id@gmail.com, phcoder@gmail.com, pmenzel@molgen.mpg.de,
 dkiper@net-space.pl, Markus Scholz <scholz@novelsense.com>
Subject: [PATCH 0/1] feat: add --set argument to videoinfo to write current
 resolution to grub env var
Date: Tue,  6 Dec 2022 15:48:47 +0000
Message-Id: <20221206154848.13604-1-scholz@novelsense.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
References: <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=81.169.146.168;
 envelope-from=scholz@novelsense.com; helo=mo4-p02-ob.smtp.rzone.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 06 Dec 2022 15:49:39 -0000

Hi, here is my attempt to provide the patch using git format-patch and git
send-mail.

This extends the videoinfo module to provide a --set argument
which contains the currently active video resolution.

Documentation could be extended as follows:

Command: videoinfo [--set var | [WxH]xD]

  Retrieve available video modes. If --set is given, assign the 
  currently active resolution to var.
  If --set is not provided the available video modes are listed.
  If resolution is given, show only matching modes.


scholz (1):
  feat: add --set argument to videoinfo to write current resolution to
    grub env var

 grub-core/commands/videoinfo.c | 92 +++++++++++++++++++++++-----------
 1 file changed, 63 insertions(+), 29 deletions(-)

-- 
2.34.1


