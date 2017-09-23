Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dvkUv-0003ck-67
	for mharc-grub-devel@gnu.org; Sat, 23 Sep 2017 09:29:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46407)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paubert@iram.es>) id 1dvhNL-0007Cv-5z
	for grub-devel@gnu.org; Sat, 23 Sep 2017 06:09:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paubert@iram.es>) id 1dvhNI-0006KR-0T
	for grub-devel@gnu.org; Sat, 23 Sep 2017 06:09:31 -0400
Received: from ci-l1mail2-out02a.puc.rediris.es ([2001:720:418:ca02::20]:55158
	helo=cica-lavadora-l1mail2.puc.rediris.es)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <paubert@iram.es>) id 1dvhNH-0006G5-Li
	for grub-devel@gnu.org; Sat, 23 Sep 2017 06:09:27 -0400
X-IPAS-Result: =?us-ascii?q?A2AQAgCuKsZZ/y0YzoJcGgEBAQECAQEBAQgBAQEBg1qBUo8?=
	=?us-ascii?q?xkHuYOwqFOwKEJFcBAgEBAQEBAmsohRkBBTo/EAsYCSUPSAaKRQGpe4scAQEBA?=
	=?us-ascii?q?QEFAQEBAQEjgyuCAoZdhF+GDwWhGJRPgiCFbosEhxuOKoE3AleBDjIhCDKFYxw?=
	=?us-ascii?q?ZgVCJNgEBAQ?=
X-IronPort-AV: E=Sophos;i="5.42,429,1500933600"; d="scan'208";a="118176994"
Received: from mta-out03.sim.rediris.es ([130.206.24.45])
	by smtpout.puc.rediris.es with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
	23 Sep 2017 11:39:21 +0200
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mta-out03.sim.rediris.es (Postfix) with ESMTP id 313CC99D7B;
	Sat, 23 Sep 2017 11:39:20 +0200 (CEST)
Received: from mta-out03.sim.rediris.es ([127.0.0.1])
	by localhost (mta-out03.sim.rediris.es [127.0.0.1]) (amavisd-new,
	port 10032)
	with ESMTP id 3ld_Qee8kCjR; Sat, 23 Sep 2017 11:39:19 +0200 (CEST)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mta-out03.sim.rediris.es (Postfix) with ESMTP id D801299D61;
	Sat, 23 Sep 2017 11:39:19 +0200 (CEST)
X-Virus-Scanned: amavisd-new at 
Received: from mta-out03.sim.rediris.es ([127.0.0.1])
	by localhost (mta-out03.sim.rediris.es [127.0.0.1]) (amavisd-new,
	port 10026)
	with ESMTP id rsqJ3RBR2zWV; Sat, 23 Sep 2017 11:39:19 +0200 (CEST)
Received: from lt-gp.iram.es (gra-fw.iram.es [150.214.244.1])
	by mta-out03.sim.rediris.es (Postfix) with ESMTPA id 4BD7499CEA;
	Sat, 23 Sep 2017 11:39:19 +0200 (CEST)
Date: Sat, 23 Sep 2017 11:39:14 +0200
From: Gabriel Paubert <paubert@iram.es>
To: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>, 664128@bugs.debian.org,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170923093914.bferjzb4g3r422kt@lt-gp.iram.es>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<87lgl83z7j.fsf@fifthhorseman.net>
	<87vakc2fti.fsf@fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87vakc2fti.fsf@fifthhorseman.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:720:418:ca02::20
X-Mailman-Approved-At: Sat, 23 Sep 2017 09:29:32 -0400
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
X-List-Received-Date: Sat, 23 Sep 2017 10:09:32 -0000

On Thu, Sep 21, 2017 at 12:10:17PM -0400, Daniel Kahn Gillmor wrote:
> On Thu 2017-09-21 10:26:08 -0400, Daniel Kahn Gillmor wrote:
> > I like this idea but i don't have a lot of spare machines handy to try
> > d-i on these days.  I can try to dig up a power supply for an idle older
> > ppc laptop i've got floating around, but i don't know whether i'll be
> > able to find it.
> 
> I should mention: i currently run (and have run in the past) many
> powerpc systems (old Mac hardware, mainly, running an OpenFirmware forth
> shell from the mainboard), all of which i either directly installed with
> grub (via debootstrap from debirf) or converted from yaboot to grub.
> I've yet to find one (even a really old blue clamshell iBook with 64MiB
> of RAM) that grub didn't work for me on in the end.  So for the machines
> i've dealt with, the question is more about d-i integration than about
> whether grub will work or not.
> 
> I do note that there have been some interesting endianness issues
> (e.g. channel-swap, or palette inversion) with the colorspace when
> trying to use grub's graphical mode (but i've seen similar issues with
> non-grub stuff as well).  I don't know how much we care in this
> discussion about grub's graphical capabilities, as compared to its
> booting capabilities.

Well, I have grub on my PowerStation (~quad G5), although I'm still 
using 32 bit userspace (from Debian Sid). I did not try to switch to
64 bit while it still had the original 2GB of RAM and even light use
caused significant swapping (and associated slowdowns); now that it 
has 32GB, I think it can be switched to 64 bit and I plan to do it soon
(November or so, I'm moving in between).

But I digress, coming back to grub: not only are the colors off during 
boot, but also the boot menu text entries are not displayed correctly 
(they only appear briefly just before the wait for keyboard input times
out). 

Also the first text lines (from grub?) are displayed won't make your
eyes bleed but will be difficult to decrypt in case of problems: they
are displyed in black on a black background. 

	Gabriel
> 
> yaboot had no graphical capabilities at all, iirc.
> 
>           --dkg

