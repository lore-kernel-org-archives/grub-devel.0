Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEdhu-0006A3-1d
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 16:23:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58764)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mEdhs-00069t-AV
 for grub-devel@gnu.org; Fri, 13 Aug 2021 16:23:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50710)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mEdhq-0001BG-Hd
 for grub-devel@gnu.org; Fri, 13 Aug 2021 16:23:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41510 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2095105AbhHMUWw (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Aug 2021 22:22:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Aug 2021 22:22:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Leif Lindholm <leif@nuviainc.com>,
 Grant Likely <grant.likely@arm.com>, grub-devel@gnu.org,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Ard Biesheuvel <ardb@kernel.org>,
 Nikita Ermakov <arei@altlinux.org>
Subject: Re: [PATCH 0/2] efi: device tree fix-up
Message-ID: <20210813202249.zwknppfd4lyoxmym@tomti.i.net-space.pl>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
 <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
 <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
 <67c43f0c-ff15-26d3-06a1-e00a553c0a07@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <67c43f0c-ff15-26d3-06a1-e00a553c0a07@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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
X-List-Received-Date: Fri, 13 Aug 2021 20:23:08 -0000

On Fri, Aug 13, 2021 at 06:22:49PM +0200, Heinrich Schuchardt wrote:
> On 8/2/21 5:18 PM, Daniel Kiper wrote:
> > Hi Heinrich,
> >
> > On Mon, Aug 02, 2021 at 03:00:55PM +0200, Heinrich Schuchardt wrote:
> > > Hello Daniel,
> > >
> > > I sent this series when you were in the middle of getting GRUB-2.06 out.
> > > Unfortunately I did not see any feedback yet. Could you, please, share your
> > > thoughts.
> >
> > Sure, I will try to do that next week.
> >
> > Daniel
> >
>
> The series conflicts with the RISC-V series patch
> "linux: ignore FDT unless we need to modify it"
> https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00010.html
>
> My priority would be to have the RISC-V series merged first. Then I can
> rebase my series upon it.

OK...

> But anyhow feedback for the concept of devicetree fixups will be helpful.

At first sight it looks good to me. Though it would be nice if somebody
more familiar with DT than I would check the patches too. Leif?

Heinrich, are you aware that devicetree command is disabled when UEFI
Secure Boot is enabled? I think you should take into account that
somehow in the next version of the patches.

Daniel

