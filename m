Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kfOqP-0001BC-Vh
	for mharc-grub-devel@gnu.org; Wed, 18 Nov 2020 09:54:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55504)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kfOqO-0001Ap-9Y
 for grub-devel@gnu.org; Wed, 18 Nov 2020 09:54:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33929)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kfOqM-0005dx-7j
 for grub-devel@gnu.org; Wed, 18 Nov 2020 09:53:59 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53620 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S174516AbgKROxo (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Nov 2020 15:53:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Nov 2020 15:53:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Faidon Liambotis <paravoid@debian.org>
Cc: grub-devel@gnu.org
Subject: Re: Network stack status & bugs?
Message-ID: <20201118145341.oo4j4lb4a7wfonjb@tomti.i.net-space.pl>
References: <20200615095128.GA2796@tty.gr>
 <20201027211706.ojmfsa4rfhjl2x24@tomti.i.net-space.pl>
 <20201029013420.GA1689@tty.gr> <20201116210437.GA19779@tty.gr>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20201116210437.GA19779@tty.gr>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/18 09:53:51
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Wed, 18 Nov 2020 14:54:00 -0000

Hey Faidon,

On Mon, Nov 16, 2020 at 11:04:37PM +0200, Faidon Liambotis wrote:
> Hey Daniel & team,
>
> On Thu, Oct 29, 2020 at 03:34:20AM +0200, Faidon Liambotis wrote:
> > On Tue, Oct 27, 2020 at 10:17:06PM +0100, Daniel Kiper wrote:
> > > On Mon, Jun 15, 2020 at 12:51:29PM +0300, Faidon Liambotis wrote:
> > > > Around a year ago, in my attempts to use GRUB for PXE, I ran into quite
> > > > a few bugs with GRUB's TCP, DNS and HTTP stack that prevented me from
> > > > using GRUB for that purpose.
> > > >
> > > > I tried my best to troubleshoot them and provide ways to reproduce them.
> > > > I posted my findings in Savannah:
> > > >   - https://savannah.gnu.org/bugs/?56391 TCP FSM bug(s)
> > > >   - https://savannah.gnu.org/bugs/?56390 Non-dual-stack aware DNS
> > > >   - https://savannah.gnu.org/bugs/?49531 HTTP Connection: close
> > > >
> > > > I haven't seen any activity in these for over a year, but that does not
> > > > seem to be unusual for bugs reported to Savannah in general(?).
> > > >
> > > > However, from what I can tell, this mailing list seems to be getting a
> > > > lot of activity and lots of progress being made (including recent e.g.
> > > > the recent UEFI IPv6 improvements, yay!). So, I'm giving this a go
> > > > instead in the hopes to surface those to the attention of more
> > > > knowledgeable folks :)
> > >
> > > May I ask you to retest the latest upstream version from git master? I think
> > > we should fix at least some of theses issues for upcoming 2.06 release.
> >
> > I can confirm that all three of those bugs are still present in current
> > tip (2df291226). Happy to help test any patches!
>
> Bumping this wondering if there are any news or plans at this point :) I
> watched Michał Żygowski's presentation last week at the GRUB mini-summit
> with interest, and noticed your comments there as well -- possibly
> referring to some of these bugs above?

Yeah, I was going to reply to your email a few days ago but simply
forgot about it. Sorry about that. Anyway, we glanced through the bugs
and all of them require too much changes to be done before 2.06 release
(we are at freeze right now). However, I hope that we will be able to
fix at least some of them after the release. If you know somebody who
may help with this work that would be perfect.

Daniel

