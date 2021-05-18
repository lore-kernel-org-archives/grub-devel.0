Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lixJc-0002Vz-I4
	for mharc-grub-devel@gnu.org; Tue, 18 May 2021 06:51:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54268)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1lixJa-0002T4-Ht
 for grub-devel@gnu.org; Tue, 18 May 2021 06:51:06 -0400
Received: from air.basealt.ru ([194.107.17.39]:41772)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1lixJW-0007ZN-JT
 for grub-devel@gnu.org; Tue, 18 May 2021 06:51:05 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 1626C589433; Tue, 18 May 2021 10:50:58 +0000 (UTC)
Received: from EGORI-MACHINE.malta.altlinux.ru (obninsk.basealt.ru
 [217.15.195.17])
 by air.basealt.ru (Postfix) with ESMTPSA id 8A69158942B;
 Tue, 18 May 2021 10:50:56 +0000 (UTC)
From: egori@altlinux.org
To: dkiper@net-space.pl
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Fix backspace in the username login prompt
Date: Tue, 18 May 2021 13:50:42 +0300
Message-Id: <20210518105042.19443-1-egori@altlinux.org>
X-Mailer: git-send-email 2.29.3
In-Reply-To: <20210517163455.emaaayainypah2r4@tomti.i.net-space.pl>
References: <20210517163455.emaaayainypah2r4@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=194.107.17.39; envelope-from=egori@altlinux.org;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 18 May 2021 10:51:07 -0000

Indeed I tested it with both CLI and menu entry editing and it works fine.

Thank you for taking the time to answer me.

PS Sorry if you received this message more than once.

Egor

