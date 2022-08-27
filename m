Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oS26y-0004sw-S7
	for mharc-grub-devel@gnu.org; Sat, 27 Aug 2022 16:08:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59480)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.monaco@autistici.org>)
 id 1oS1aE-0006cr-Km
 for grub-devel@gnu.org; Sat, 27 Aug 2022 15:35:06 -0400
Received: from confino.investici.org ([93.190.126.19]:36569)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.monaco@autistici.org>)
 id 1oS1aC-0007JZ-Iw
 for grub-devel@gnu.org; Sat, 27 Aug 2022 15:35:06 -0400
Received: from mx1.investici.org (unknown [127.0.0.1])
 by confino.investici.org (Postfix) with ESMTP id 4MFRjs5C1Gz10yx;
 Sat, 27 Aug 2022 19:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=autistici.org;
 s=stigmate; t=1661628897;
 bh=UZGNWj/c+UVR67xeraCxu6bx3cTf2BbATMDC4O+qy1w=;
 h=From:To:Cc:Subject:In-reply-to:Date:From;
 b=asiRSXAW/dMFLCDbHMEWKN9a2HgpuKBRPLFygMuq4pG4NeWJCnMsI5UYINXz/Qqsw
 sz3y+EOTSr+PDKr0t63xJII3g7uRWoWhtsGun1WJBmo5bi9gfl0z76E63c/26yxcds
 sEmvggnHmzBozpYzGzsWulA6b/TuVm1NMjfq4BCg=
Received: from [93.190.126.19] (mx1.investici.org [93.190.126.19])
 (Authenticated sender: andrea.monaco@autistici.org) by localhost (Postfix)
 with ESMTPSA id 4MFRjs3cBmz10yw; 
 Sat, 27 Aug 2022 19:34:57 +0000 (UTC)
From: Andrea Monaco <andrea.monaco@autistici.org>
To: dkiper@net-space.pl
Cc: development@efficientek.com, grub-devel@gnu.org
Subject: Re: [PATCH] Add a link to environment variables inside docs
In-reply-to: <20220819224653.frvnuaztnimomf77@tomti.i.net-space.pl>
Date: Sat, 27 Aug 2022 21:34:56 +0200
Message-ID: <874jxxmqe7.fsf@autistici.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=93.190.126.19;
 envelope-from=andrea.monaco@autistici.org; helo=confino.investici.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 27 Aug 2022 16:08:55 -0400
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
X-List-Received-Date: Sat, 27 Aug 2022 19:35:06 -0000


  > Andrea, I allowed myself to add "Signed-off-by: Andrea G. Monaco
  > <andrea.monaco@autistici.org>" to the commit message on your
  > behalf. I hope it is not a problem.

Thanks!



Andrea Monaco


