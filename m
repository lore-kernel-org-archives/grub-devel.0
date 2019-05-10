Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3CO-00081Y-FN
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 06:56:20 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33334)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3CM-0007yx-BL
	for grub-devel@gnu.org; Fri, 10 May 2019 06:56:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3CL-000327-8k
	for grub-devel@gnu.org; Fri, 10 May 2019 06:56:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38794)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP3CK-00031W-UR
	for grub-devel@gnu.org; Fri, 10 May 2019 06:56:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34058 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1894498AbfEJK4O (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 12:56:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 12:56:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Neil MacLeod <neil@nmacleod.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com
Subject: Re: gcc9.1 and f2fs
Message-ID: <20190510105612.6jhd6ajdgwbshw6m@tomti.i.net-space.pl>
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
	<CAFbqK8moaFr3v=TO+Wa62=7EHz0mx6DNDAdrMC9brMKrtRFYXg@mail.gmail.com>
	<CAFbqK8=j9VAJBysHQyrHSq3mpOCgYbEeNOmFdhSx2eEVzxNCCw@mail.gmail.com>
	<CAFbqK8=qbRG_3quHAjyKee6+ULMU0k1ovTt2AwSGp=gRCPaotg@mail.gmail.com>
	<CAFbqK8=ZzNoPnSpmBDNrW8pHJEFw1+NLKxFOT1_+fOYW2b-qOw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFbqK8=ZzNoPnSpmBDNrW8pHJEFw1+NLKxFOT1_+fOYW2b-qOw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Fri, 10 May 2019 10:56:19 -0000

CC-ing Michael.

On Wed, May 08, 2019 at 02:09:17AM +0100, Neil MacLeod wrote:
> Sorry, wrong patch in previous email - this is the one for grub!
>
> Neil
>
> On Wed, 8 May 2019 at 01:51, Neil MacLeod <neil@nmacleod.com> wrote:
> >
> > Adrian
> >
> > I used the attached patch and grub is now building for me with gcc-9.1.
> >
> > I've no idea if this is the right solution, but it does at least work
> > (ie. builds) which is all I require for now as I'm not personally
> > using grub in the distribution I'm building (LibreELEC) and can't
> > actually say if it works at run-time.
> >
> > Many thanks
> > Neil
> >
> >
> > On Mon, 6 May 2019 at 20:58, Neil MacLeod <neil@nmacleod.com> wrote:
> > >
> > > Hi Adrian
> > >
> > > With your patch, grub now fails to build as follows:
> > >
> > > fs/f2fs.c: In function 'grub_f2fs_get_block':
> > > fs/f2fs.c:864:43: error: 'offset' may be used uninitialized in this
> > > function [-Werror=maybe-uninitialized]
> > >   864 |     return grub_le_to_cpu32 (inode->i_addr[offset[0]]);
> > >       |                                           ^
> > > cc1: all warnings being treated as errors
> > > make[4]: *** [Makefile:33773: fs/f2fs_module-f2fs.o] Error 1
> > >
> > > This is the last 1000 lines of the build log with your patch applied:
> > > http://ix.io/1IfE
> > >
> > > And this is the f2fs.c used for the compilation (it includes your
> > > patch): http://ix.io/1IfC
> > >
> > > Many thanks
> > > Neil
> > >
> > > On Mon, 6 May 2019 at 19:19, Neil MacLeod <neil@nmacleod.com> wrote:
> > > >
> > > > Thanks Adrian - testing with your patch now, will be another hour or
> > > > so until the build is complete (cross-compiling environment with own
> > > > toolchain etc.)
> > > >
> > > > Just a correction, I'm testing with
> > > > 4dd4ceec023111a4ccf69f8de6fa0885c6847a35 (current HEAD) - looks like I
> > > > cut & pasted a rev from a different repo in my original post!
> > > >
> > > > Regards
> > > > Neil
> > > >
> > > > On Mon, 6 May 2019 at 18:59, John Paul Adrian Glaubitz
> > > > <glaubitz@physik.fu-berlin.de> wrote:
> > > > >
> > > > > On 5/6/19 7:15 PM, Neil MacLeod wrote:
> > > > > > Does anyone have a patch?
> > > > >
> > > > > Try the attached patch.

I am afraid that we have two issues here. May I ask one of you to
reinvestigate them and post proper fix(es)? And this is clearly
release material.

Daniel

