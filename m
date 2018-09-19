Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2d9d-00062Q-10
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 10:08:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53534)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2d9a-00061Q-9X
	for grub-devel@gnu.org; Wed, 19 Sep 2018 10:08:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2d9W-0005FD-1F
	for grub-devel@gnu.org; Wed, 19 Sep 2018 10:08:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43546)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g2d9V-0005Dx-IA
	for grub-devel@gnu.org; Wed, 19 Sep 2018 10:08:25 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870395AbeISOIV (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 19 Sep 2018 16:08:21 +0200
Date: Wed, 19 Sep 2018 16:08:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: pmenzel@molgen.mpg.de
Cc: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com
Subject: Re: [PATCH v2] grub-install: Mention *efibootmgr* in `no-nvram`
	description
Message-ID: <20180919140821.GG7003@router-fw-old.i.net-space.pl>
References: <949fe4dd-5350-e456-0792-cb0818ef26ef@molgen.mpg.de>
	<e4480529-da63-cf66-93e8-99bbd0395450@molgen.mpg.de>
	<CAEaD8JP3c1G8G14dLxeYMCHXxvwm4b8qiRuqHuv19tN2TZT0rA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JP3c1G8G14dLxeYMCHXxvwm4b8qiRuqHuv19tN2TZT0rA@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Sep 2018 14:08:31 -0000

On Thu, Sep 06, 2018 at 08:37:50PM +0300, Vladimir 'phcoder' Serbinenko wrote:
> On Thu, 6 Sep 2018, 17:03 Paul Menzel, <pmenzel@molgen.mpg.de> wrote:
>
> > Date: Thu, 6 Sep 2018 15:15:45 +0200
> >
> > If executing `efibootmgr` fails, for example, because the system is
> > booted in legacy mode, but with a mounted EFI System Partition, the
> > error message mentions *efibootmgr*. To make it easier for users to work
> > around that problem by skipping running `efibootmgr`, add the word to
> > the description of the switch *no-nvram*, which skips the efibootmgr
> > execution.
> >
> > Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> > ---
> > v2: Add Signed-off-by line
> >
> >  util/grub-install.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/util/grub-install.c b/util/grub-install.c
> > index a44858198..335662a58 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -276,7 +276,7 @@ static struct argp_option options[] = {
> >     N_("disk module to use (biosdisk or native). "
> >        "This option is only available on BIOS target."), 2},
> >    {"no-nvram", OPTION_NO_NVRAM, 0, 0,
> > -   N_("don't update the `boot-device'/`Boot*' NVRAM variables. "
> > +   N_("don't run efibootmgr to update the `boot-device'/`Boot*' NVRAM
> > variables. "
> >        "This option is only available on EFI and IEEE1275 targets."), 2},
> >
> In case of ieee1275 this has nothing to do with efibootmgr

Paul, are you going to repost the patch with relevant change in the code
and commit message or should I fix it just before push?

Daniel

