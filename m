Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNHvT-00057l-Cb
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2022 12:29:11 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35154)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNHvR-00057Y-HM
 for grub-devel@gnu.org; Thu, 24 Feb 2022 12:29:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36902)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNHvP-0007zr-6D
 for grub-devel@gnu.org; Thu, 24 Feb 2022 12:29:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60628 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2130271AbiBXR2r (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Feb 2022 18:28:47 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Feb 2022 18:28:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH v5 0/4] Update gnulib and drop some patches
Message-ID: <20220224172844.lgb623oa7vnfeu4y@tomti.i.net-space.pl>
References: <20220216214142.555294-1-rharwood@redhat.com>
 <20220222152122.enimol3yrdiufsl4@tomti.i.net-space.pl>
 <jlga6ei6ebu.fsf@redhat.com>
 <20220222171751.e6lwotgsi3mvct4t@tomti.i.net-space.pl>
 <jlg7d9m6bzv.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlg7d9m6bzv.fsf@redhat.com>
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
X-List-Received-Date: Thu, 24 Feb 2022 17:29:09 -0000

On Tue, Feb 22, 2022 at 12:35:00PM -0500, Robbie Harwood wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
>
> > Robbie Harwood wrote:
> >
> >> I don't get that, actually.  What OS/gcc?  It's fine with the gcc-11
> >> I'm using here.
> >
> > Does gcc-11 work with the configure mentioned above?
> >
> > Anyway, Debian 9, arm-linux-gnueabihf-gcc (Debian 6.3.0-18) 6.3.0 20170516.
>
> Yes, with arm-linux-gnueabihf-gcc (Debian 11.2.0-16) 11.2.0.
>
> > The GRUB INSTALL file says:
> >
> >   The Requirements
> >   ================
> >
> >   GRUB depends on some software packages installed into your system. If
> >   you don't have any of them, please obtain and install them before
> >   configuring the GRUB.
> >
> >   * GCC 5.1.0 or later
> >
> > So, even if it is old it is perfectly valid compiler according to the
> > GRUB docs.
> >
> > Hmmm... What are the latest gnulib minimal compiler, linker,
> > etc. requirements?
>
> It doesn't look formally specified anywhere, beyond what the autotools
> requirements are.  I suspect that means in practice it's what the devs
> are using.  Also, gnulib's position on sign comparison issues is to
> ignore them, so the "fix" from our end would probably be to pragma them

Huh! Where did you see that? Could you point me a source where they say
that thing?

> away... but that assumes this is the only issue, which hasn't been
> checked yet.

I am not sure what you mean here.

Anyway, I do not fully understand why this works with newer GCC version
and does not work with older ones.

Daniel

