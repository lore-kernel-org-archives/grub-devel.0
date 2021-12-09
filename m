Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvOQa-0007IQ-I9
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2021 13:46:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45646)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mvOQZ-0007Gy-OV
 for grub-devel@gnu.org; Thu, 09 Dec 2021 13:45:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38651)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mvOQX-0004uo-KJ
 for grub-devel@gnu.org; Thu, 09 Dec 2021 13:45:59 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41296 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2123926AbhLISlq (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Dec 2021 19:41:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Dec 2021 19:41:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Michael Schierl <schierlm@gmx.de>, grub-devel@gnu.org
Subject: Re: [PATCH v2] misc: Allow selective disabling of debug facility names
Message-ID: <20211209184143.rlgyqz7ujhflw7eg@tomti.i.net-space.pl>
References: <20211206170312.811318-1-development@efficientek.com>
 <9af6034e-e8f4-5fbf-babf-fa4cd9988695@gmx.de>
 <20211207031742.17bd0474@crass-HP-ZBook-15-G2>
 <22537d2d-ce09-2d01-400a-1f86f1debfac@gmx.de>
 <20211207155940.4a9627ea@crass-HP-ZBook-15-G2>
 <f7d1da23-b141-c9ae-a92d-ea5e44cc9518@gmx.de>
 <20211207182726.44c98d6b@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211207182726.44c98d6b@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 09 Dec 2021 18:46:00 -0000

On Tue, Dec 07, 2021 at 06:27:26PM -0600, Glenn Washburn wrote:
> On Tue, 7 Dec 2021 23:07:32 +0100
> Michael Schierl <schierlm@gmx.de> wrote:
>
> > Hello Glenn,
> >
> >
> > Am 07.12.2021 um 22:59 schrieb Glenn Washburn:
> > > Yes, but I didn't want to assume that "all" is the first item in the
> > > list.
> >
> > More important, "all" does not have to be present at all.
> >
> > DEBUG=fat,btrfs,-fat
> >
> > should be perfectly legal (and it is).
>
> Agreed.
>
> > > I decided that it doesn't make as much sense to have the position of
> > > "all" matter, and effectively be a macro for all conditionals, because
> > > at that point why append ",all,...", just set debug to "all,..."
> > > erasing the previous contents.
> >
> > That is a fair point. Same applies to "-all" (just erase everything in
> > the string before it).
> >
> > Instead of
> >
> > DEBUG=btrfs,all,fat,-all,ext2
> >
> > probably the user just wanted to enter
> >
> > DEBUG=ext2
>
> Yep.
>
> > > I'm open to suggestions on what the preferred way to handle this might
> > > be. We could say that "all" must appear at the beginning, but that
> > > seems unnecessary and overly restrictive. What's less clear to me is
> > > what situation I might want to put have "all" not at the beginning of
> > > the string. I'm thinking there might be one, which is why I'm leaving
> > > that as an option, but maybe I'm wrong.
> >
> > I cannot think of any sensible one that would not confuse the user, like
> > your example with
> >
> > DEBUG=-btrfs,all,-fat
> >
> > But I don't think we have to put too much effort in it, especially since
> > the code should also work in case "all" is not present at all.
>
> The other thing is that the original code allows "all" to be any item
> in the string. So not allowing that would break backward-compatibility
> (maybe not a big deal though). And I also agree that it can be
> confusing. Maybe Daniel has an opinion.

It would be nice to have backward compatibility but I do not think it is
a must here. If we have to drop backward compatibility to provide
better functionality I am OK with it. For me the implementation of this
feature has to be efficient, i.e. do not delay execution strongly,
the configuration has to be easy to understand and well documented.

Daniel

