Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHd14-0007dT-19
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 07:48:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHd11-0007d7-B6
	for grub-devel@gnu.org; Mon, 07 Dec 2009 07:48:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHd0w-0007bd-2a
	for grub-devel@gnu.org; Mon, 07 Dec 2009 07:48:34 -0500
Received: from [199.232.76.173] (port=58755 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHd0v-0007bU-Pc
	for grub-devel@gnu.org; Mon, 07 Dec 2009 07:48:29 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:47052)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHd0v-00010t-Gc
	for grub-devel@gnu.org; Mon, 07 Dec 2009 07:48:29 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHd0t-00069o-B5
	for grub-devel@gnu.org; Mon, 07 Dec 2009 12:48:28 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NHd0q-0005y6-00; Mon, 07 Dec 2009 12:48:24 +0000
Date: Mon, 7 Dec 2009 12:48:24 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20091207124824.GA22549@riva.ucam.org>
References: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
	<20091202084721.GJ6439@riva.ucam.org>
	<2d460de70912020101l26498693k2e7b8a8e94821cd1@mail.gmail.com>
	<20091202101429.GL6439@riva.ucam.org>
	<20091204213154.GO1528@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091204213154.GO1528@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fixed some typos
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Dec 2009 12:48:35 -0000

On Fri, Dec 04, 2009 at 10:31:54PM +0100, Robert Millan wrote:
> On Wed, Dec 02, 2009 at 10:14:29AM +0000, Colin Watson wrote:
> > On Wed, Dec 02, 2009 at 10:01:44AM +0100, Richard Hartmann wrote:
> > > On Wed, Dec 2, 2009 at 09:47, Colin Watson <cjwatson@ubuntu.com> wrote:
> > > > Thanks for your patch. However, it appears to be against GRUB Legacy,
> > > > which no longer has an upstream maintainer. The same typos aren't
> > > > present in GRUB 2.
> > > 
> > > Correct, GRUB 2 is fine.
> > > 
> > > Personally, I think it's worth committing to legacy because _if_, for
> > > whatever reason, there is another release, it will help a tiny bit. If not,
> > > no harm is done and no one needs to care.
> > 
> > I'm not even sure how to go about committing to GRUB Legacy. :-) Is
> > sftp://bzr.sv.gnu.org/srv/bzr/grub/trunk/grub-legacy/ likely to work, or
> > is it meant to be a read-only mirror of something?
> 
> It's not clear there'll be another release of GRUB Legacy, but if there is,
> I'd use that URI.

OK. I've committed the patch at the head of this thread, then. Thanks,
Richard.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


