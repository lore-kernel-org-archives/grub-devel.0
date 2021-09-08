Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mO0Ie-00061D-BU
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2021 12:19:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45182)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mO0Ic-00060t-Nr
 for grub-devel@gnu.org; Wed, 08 Sep 2021 12:19:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33446)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mO0Ib-0003nj-2q
 for grub-devel@gnu.org; Wed, 08 Sep 2021 12:19:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48512 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2098703AbhIHQTd (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Sep 2021 18:19:33 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Sep 2021 18:19:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: development@efficientek.com, Carlos Maiolino <cmaiolino@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Erwan Velu <e.velu@criteo.com>, javierm@redhat.com
Subject: Re: Where is the testing? (was: Re: [PATCH] fs/xfs: Avoid unreadble
 filesystem if V4 superblock)
Message-ID: <20210908161931.56s6l3oxsnchsygq@tomti.i.net-space.pl>
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
 <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
 <20210830114850.kemzuknbe4nwzkip@omega.lan>
 <20210901124057.qqmqkjh7k3dkgnsv@tomti.i.net-space.pl>
 <20210902085649.zucibvxhnez2meys@omega.lan>
 <20210908012220.60a34a2a@ubuntu>
 <CAL2JzuzswpVXtGodmKiNaUHN0MxMK2PnCivDGWvg-wgWOWSnfw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL2JzuzswpVXtGodmKiNaUHN0MxMK2PnCivDGWvg-wgWOWSnfw@mail.gmail.com>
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
X-List-Received-Date: Wed, 08 Sep 2021 16:19:46 -0000

On Wed, Sep 08, 2021 at 11:20:08AM +0200, Erwan Velu wrote:
> Le mer. 8 sept. 2021 à 03:24, Glenn Washburn <development@efficientek.com>
> a écrit :
>
> > On Thu, 2 Sep 2021 10:56:49 +0200
> > Carlos Maiolino <cmaiolino@redhat.com> wrote:
> >
> > > On Wed, Sep 01, 2021 at 02:40:57PM +0200, Daniel Kiper wrote:
> > > > CC-ing Javier...
> > > >
> > > > On Mon, Aug 30, 2021 at 01:48:50PM +0200, Carlos Maiolino wrote:
> > > > > Hi.
> > > > > On Mon, Aug 30, 2021 at 11:18:31AM +0200, Erwan Velu wrote:
> > > > > >    Good day list,
> > > > > >    Le jeu. 26 août 2021 à 15:26, Carlos Maiolino
> > > > > > <[1]cmaiolino@redhat.com> a écrit :
> > > > > >
> > > > > >      [..]
> > > > > >      Thanks for spotting this!
> > > > > >
> > > > > >    I'm adding the maintainers in CC. Carlos who commit the
> > > > > > patch I'm fixing, agreed on the content.
> > > > >
> > > > > I didn't test the patch itself yet, but I've reproduced the
> > > > > issue. I was quite sure I had tested this patch on a V4 fs, but
> > > > > looks like I miscalculated the sizing. Thanks again. I'll try to
> > > > > test the patch here asap.
> > > >
> > > > Did you test this patch? If yes may I add your Tested-by to it?
> > >
> > > Yup, patch works fine, just finished testing it, I was just trying to
> > > understand where/why I miscalculated the inode size on V4
> > > filesystems, and the reason was the same why Erwan split the
> > > last/first members of inode v2/v3 in two different unused structs.
> > >
> > > Feel free to add to the patch:
> > >
> > > Tested-by: Carlos Maiolino <cmaiolino@redhat.com>
> >
> > It looks like the xfs_test test succeeds with tag grub-2.06-rc1a, fails
> > with tag grub-2.06, and succeeds with current master. Yes, as expected.
> > However, what this tells me is that no "make check" tests were done
> > before finalizing the 2.06 release. I was under the impression that that
> > was part of the release procedure. If its not, it would seem that we're
> > not using the tests at a time when they would have the most impact.
> >
> > It is my understanding that we have travis-ci tests that get run (at
> > some point?), however they are only build tests and so would not have
> > caught this. It was precisely this scenario that I hoped to avoid by
> > doing more thorough continuous integration, which runs the extensive
> > array of "make check" tests, when I submitted the Gitlab-CI patch
> > series (which would've caught this automatically if it had been merged).
> > To me this scenario is the poster child for taking action on this
> > front. Can we make this a priority?
> >
> >
> That also triggers to me the question of the difficulty to make a release.
> I'm pretty new to this project but from my other experiences, I'm missing
> what prevents doing a stable branch per release to perform critical updates
> on them.
> I'm a big fan of how the Linux kernel manages this: once the commit is
> merged in master, it can be backported into the stable branches if the
> patch makes sense.
> Then, the stable branch can be released whenever it makes sense.
> This increases the maintenance burden (but can be delegated to dedicated
> people)  but gives users the insurance of having an up to date & secured
> product.
>
> This topic was probably already addressed or questioned by the past
> soplease receive this as a simple questioning and not a straight criticism
> of the project maintenance.

The Linux project is more mature in many areas than the GRUB right now.
Additionally, due to various reasons development of the GRUB almost
stopped for years. Currently we are clearing the backlog and trying to
regain the control on the project. So, we have to focus on most
important things due to limited resources. Though I think at some point
we change and improve the release process too.

Daniel

