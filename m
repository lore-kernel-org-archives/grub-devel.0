Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPAlf-0008VW-Ji
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 18:47:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41444)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPAle-0008VM-2K
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:47:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54485)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPAlc-0001VE-BI
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:47:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37530 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2154334AbiHSWq5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Aug 2022 00:46:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Aug 2022 00:46:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: "Andrea G. Monaco" <andrea.monaco@autistici.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add a link to environment variables inside docs
Message-ID: <20220819224653.frvnuaztnimomf77@tomti.i.net-space.pl>
References: <87v9c6x8s5.fsf@autistici.org>
 <20220811143807.1c18fea7@crass-HP-ZBook-15-G2>
 <20220819143616.lstngrubsxmkijy4@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220819143616.lstngrubsxmkijy4@tomti.i.net-space.pl>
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
X-List-Received-Date: Fri, 19 Aug 2022 22:47:06 -0000

On Fri, Aug 19, 2022 at 04:36:16PM +0200, Daniel Kiper wrote:
> On Thu, Aug 11, 2022 at 02:38:07PM -0500, Glenn Washburn wrote:
> > On Sat, 09 Jan 2021 19:30:34 +0100
> > "Andrea G. Monaco" <andrea.monaco@autistici.org> wrote:
> >
> > > This is trivial, but it might save some time to beginners. Please
> > > consider for insertion.
> >
> > Reviewed-by: Glenn Washburn <development@efficientek.com>
>
> Huh! Somehow this fell off from my radar. Glenn, thank you for reminding
> me about it. Andrea, sorry for delay.
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Andrea, I allowed myself to add "Signed-off-by: Andrea G. Monaco <andrea.monaco@autistici.org>"
to the commit message on your behalf. I hope it is not a problem.

Daniel

