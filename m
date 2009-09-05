Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mk20w-0002MM-Ow
	for mharc-grub-devel@gnu.org; Sat, 05 Sep 2009 16:37:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mk20v-0002Ke-2w
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:37:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mk20q-0002GE-3H
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:37:36 -0400
Received: from [199.232.76.173] (port=51339 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mk20p-0002Fz-UI
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:37:32 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41981 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mk20p-0007FF-GA
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:37:31 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mk20o-0006L8-0X
	for grub-devel@gnu.org; Sat, 05 Sep 2009 22:37:30 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mk20n-0003o6-E3
	for grub-devel@gnu.org; Sat, 05 Sep 2009 22:37:29 +0200
Date: Sat, 5 Sep 2009 22:37:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090905203729.GC14485@thorin>
References: <1252090364.2888.12.camel@fz.local> <20090904192657.GA4059@thorin>
	<1252175101.6437.23.camel@fz.local>
	<20090905200419.GG13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090905200419.GG13423@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: r2558 made another use case for make_relative_to_its_root
	visible (else SEGFAULT)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Sep 2009 20:37:37 -0000

On Sat, Sep 05, 2009 at 09:04:19PM +0100, Colin Watson wrote:
> On Sat, Sep 05, 2009 at 08:25:01PM +0200, Felix Zielcke wrote:
> > Am Freitag, den 04.09.2009, 21:26 +0200 schrieb Robert Millan:
> > > On Fri, Sep 04, 2009 at 08:52:44PM +0200, Felix Zielcke wrote:
> > > > r2558 actually enabled this code path which was (almost) never executed
> > > > before in probe():
> > > 
> > > A proper fix for this would be too intrusive for 1.97.  Unless someone
> > > has a bright idea, I'll comment it out untill we've released.
> > 
> > For the release this is probable the best idea.
> 
> Agreed.

Ok, done.

> Sorry for this regression.

Not your fault!  Hopefully I'll remember to re-enable this after 1.97 is
released.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


