Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe8fU-0004Ig-0m
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 11:35:40 -0400
Received: from [140.186.70.92] (port=39230 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe8fO-0004Fb-Go
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:35:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oe8fK-000132-ER
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:35:34 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:37778)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oe8fK-00012v-Aq
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:35:30 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 8119FD5E0
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 11:35:29 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id E9D09D5EC; Wed, 28 Jul 2010 11:35:28 -0400 (EDT)
Date: Wed, 28 Jul 2010 11:35:27 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100728153527.GD2632@caffeine.csclub.uwaterloo.ca>
References: <20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<4C49CB17.5040307@gmail.com>
	<20100723173608.GM2632@caffeine.csclub.uwaterloo.ca>
	<20100723175634.GO2632@caffeine.csclub.uwaterloo.ca>
	<20100723183548.GQ2632@caffeine.csclub.uwaterloo.ca>
	<20100723200256.GR2632@caffeine.csclub.uwaterloo.ca>
	<4C503E55.7030300@gmail.com>
	<20100728144516.GA2632@caffeine.csclub.uwaterloo.ca>
	<4C504C3F.8070809@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4C504C3F.8070809@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 15:35:38 -0000

On Wed, Jul 28, 2010 at 06:26:55PM +0300, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > Unfortunately there is nothing that defines ${grub_device} in the scr=
ipt.
> > If it used the target install device, it would in fact get the right
> > result.
> >  =20
> Thanks, fixed.

Great.

> > Now of course another issue is that the script aborts if /boot/grub i=
s
> > not a seperate mount point.  Well on the IBM powerpc there is no reas=
on
> > to make it a seperate mount point since you can't boot from a partiti=
on
> > with a filesystem anyhow.
> >
> > I am not sure how one would go about getting grub-install to figure o=
ut
> > the grub name for the filesystem holding /boot/grub so that it can pa=
ss
> > the prefix, since it could be (md0)/boot/grub or (md/0)/boot/grub
> >
> > So where is the bug track system?
> >
> >  =20
> https://savannah.gnu.org/bugs/?group=3Dgrub

I guess I can create a bug about grub-install on IBM powerpc machines
along with details of how to make it actually boot.

--=20
Len Sorensen

