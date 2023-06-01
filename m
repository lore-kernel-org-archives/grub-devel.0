Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q4lPU-0000l6-AL
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2023 12:44:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q4lPT-0000kt-Bd
 for grub-devel@gnu.org; Thu, 01 Jun 2023 12:44:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q4lPR-0000p1-Kq
 for grub-devel@gnu.org; Thu, 01 Jun 2023 12:44:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39132 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2187484AbjFAQoR (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 1 Jun 2023 18:44:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 1 Jun 2023 18:44:14 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: grub-devel@gnu.org, Alexander Kanavin <alex@linutronix.de>
Subject: Re: [PATCH 1/3] gentpl.py: ensure output is deterministic
Message-ID: <20230601164414.eo473arwrbza5exn@tomti.i.net-space.pl>
References: <20230601073820.307470-1-alex@linutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230601073820.307470-1-alex@linutronix.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 01 Jun 2023 16:44:23 -0000

On Thu, Jun 01, 2023 at 09:38:18AM +0200, Alexander Kanavin wrote:
> The output of the SOURCES lines in grub-core/Makefile.core.am, generated
> from grub-core/Makefile.core.def with gentpl.py is not deterministic due to
> missing sorting of the list used to generate it. Add such a sort.
>
> Signed-off-by: Alexander Kanavin <alex@linutronix.de>

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thanks,

Daniel

