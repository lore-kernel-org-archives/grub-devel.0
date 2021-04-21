Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZBxX-0005p8-Qm
	for mharc-grub-devel@gnu.org; Wed, 21 Apr 2021 08:27:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50060)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lZBxW-0005n4-Ej
 for grub-devel@gnu.org; Wed, 21 Apr 2021 08:27:58 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53259)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lZBxU-0001qm-Us
 for grub-devel@gnu.org; Wed, 21 Apr 2021 08:27:58 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51278 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2088429AbhDUM1s (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Apr 2021 14:27:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Apr 2021 14:27:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eli Schwartz <eschwartz@archlinux.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Didier Spaier <didier@slint.fr>
Subject: Re: GRUB 2.06
Message-ID: <20210421122746.yws35jpysuldkc2w@tomti.i.net-space.pl>
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <37a49ee9-f684-2c6c-5f58-c1d48f55cfe3@archlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <37a49ee9-f684-2c6c-5f58-c1d48f55cfe3@archlinux.org>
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
X-List-Received-Date: Wed, 21 Apr 2021 12:27:58 -0000

On Tue, Apr 20, 2021 at 03:58:18PM -0400, Eli Schwartz wrote:
> On 4/8/21 3:28 PM, Didier Spaier wrote:
> > I am fine with shipping GRUB up to some commit in Slint, but not all
> > distributions accept to do that, or to carry a zillion patches as does
> > Debian.
> >
> > As result, end users complain "GRUB is broken" whereas a patch that fix
> the
> > issue of which they suffer of has been committed upstream a long time ago.
> >
> > An example that comes to mind is:
> > 6643507ce30f775008e093580f0c9499dfb2c485
> >
> > Folks running Slackware-current also suffer of it:
> > https://https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544
>
> Can you *please* not do this?
>
> References: <cover.1617235760.git.development@efficientek.com>
>  <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
> In-Reply-To: <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
>
> And randomly top-posting on top of a completely unrelated thread that
> you've hit "reply to" despite having no connection to your actual reply.
>
> There is zero benefit to this, and it's seriously inconvenient to people
> who have seemingly disappearing emails due to threading.

FYI, Didier spotted own mistake earlier and said sorry in separate email...

Daniel

