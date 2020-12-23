Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ksDVf-0002OX-41
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2020 18:25:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44334)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ksDVc-0002NW-UG
 for grub-devel@gnu.org; Wed, 23 Dec 2020 18:25:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43801)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ksDVZ-0001FA-Ma
 for grub-devel@gnu.org; Wed, 23 Dec 2020 18:25:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42288 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S168481AbgLWXZW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Dec 2020 00:25:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Dec 2020 00:25:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Subject: Re: GRUB 2.06 release
Message-ID: <20201223232518.y5xne23ol5janskk@tomti.i.net-space.pl>
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
 <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
 <20200422102440.jtb2qmvw7zt6t42n@tomti.i.net-space.pl>
 <20200529120729.4qa7bonugkkuannp@tomti.i.net-space.pl>
 <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
 <20201214123912.v3sywnrmcipsnrhh@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201214123912.v3sywnrmcipsnrhh@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 23 Dec 2020 23:25:33 -0000

On Mon, Dec 14, 2020 at 01:39:12PM +0100, Daniel Kiper wrote:
> On Wed, Jul 29, 2020 at 07:46:43PM +0200, Daniel Kiper wrote:
> > On Fri, May 29, 2020 at 02:07:29PM +0200, Daniel Kiper wrote:
> > > On Wed, Apr 22, 2020 at 12:24:40PM +0200, Daniel Kiper wrote:
> > > > On Mon, Mar 16, 2020 at 05:41:29PM +0100, Daniel Kiper wrote:
> > > > > On Wed, Mar 11, 2020 at 11:47:35AM +0100, Daniel Kiper wrote:
> > > > > > On Tue, Mar 03, 2020 at 06:26:03PM +0100, Daniel Kiper wrote:
> > > > > > > On Wed, Feb 19, 2020 at 04:01:38PM +0100, Daniel Kiper wrote:
> > > > > > > > Hi all,
> > > > > > > >
> > > > > > > > As I told during my FOSDEM 2020 presentation we are preparing for
> > > > > > > > GRUB 2.06 release. Tentative schedule is below:
> > > > > > > >   - code freeze: 15th of March, 23:59:59 UTC; everything posted after
> > > > > > > >     that date will not be considered as a release material,
> > > > > > >
> > > > > > > Just a kind reminder... Less than two weeks left...
> > > > > >
> > > > > > Less than a week left... This is final call...
> > > > >
> > > > > Freeze in force! No new features are accepted at this point!
> > > > >
> > > > > I will be reviewing all patches posted before the end of Sunday. All of
> > > > > them will be considered for inclusion in the release. Additionally, all
> > > > > features under active development and discussed on grub-devel still can
> > > > > be considered for inclusion. However, if there is a substantial danger
> > > > > of destabilizing the code or delaying the release I may reject any patch
> > > > > at any point.
> > > > >
> > > > > I am especially interested in fixes and cleanups at this point...
> > > > >
> > > > > I am going to cut an RC in 2-4 weeks.
> > > >
> > > > Bad news is that we have delays... :-( Good news is that everything is going
> > > > forward... :-) I merged next portion of patches yesterday. I am working
> > > > on some fixes for issues which I found. I am also trying to work out
> > > > the best solution for other bugs which are lingering here and there. So,
> > > > please be patient... However, if you have any questions or suggestions
> > > > just drop me a line...
> > >
> > > Unfortunately there are still delays due to some unexpected things
> > > happening... Though I am still ploughing through backlog. I have
> > > recently posted a few fixes and cleanups required for rc1. Sadly there
> > > are still a few issues which have to be fixed. I am working on them. So,
> > > I hope that in the following weeks we will be able to cut rc1...
> > >
> > > If you are waiting for my review please bear with me. I will get back to
> > > you as soon as I can. Though I am mostly looking at important fixes in
> > > first order right now.
> >
> > I think this link [1] will explain my long absence... Sorry about that.
> >
> > I am going to go back to GRUB work next week. I will triage all the patches
> > and take all (obvious) fixes. Then I will release rc1 ASAP... All new features
> > will be taken after 2.06 release.
> >
> > Daniel
> >
> > [1] https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00034.html
>
> Huh... This took longer than I wanted to. Anyway, I am going to cut
> 2.06-rc1 by the of this week. So, this is the final call to say what is
> missing in current master. I am going to take only critical code fixes
> after RC. Documentation, tests, etc. changes still will be welcome.

I merged all the patches which are needed for 2.06-rc1. However,
I discovered an issue in build of messages for translation. I have
to fix it before rc1 cut. I am going to do it at the beginning of
next year. Though I think you can start testing because code changes
are not expected at this point...

Daniel

