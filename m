Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKdiO-0002PV-Qo
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 13:00:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKdiM-0002NQ-Se
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:00:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKdiL-0002M3-3g
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:00:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKdiK-0002Lm-Rj
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:00:40 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JKdiK-0004Gs-Dt
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:00:40 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 31 Jan 2008 13:00:39 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 395FB619058
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 13:00:39 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87y7a5gaou.fsf@xs4all.nl>
References: <20080121210641.GC15119@thorin> <1200967864.32578.52.camel@dv>
	<20080122140251.GB11484@thorin>
	<20080122095543.tou1iwfz5woc08c4@webmail.spamcop.net>
	<20080122151701.GB13487@thorin>
	<20080123025100.kom2z5wm2o0okk40@webmail.spamcop.net>
	<20080123091543.GC31675@thorin>
	<20080123102219.ihmctn7ddcsk8ko0@webmail.spamcop.net>
	<87ejc8cqjk.fsf@xs4all.nl> <1201116505.2134.0.camel@dv>
	<20080131143549.GB18526@thorin> <1201799530.14129.4.camel@dv>
	<87y7a5gaou.fsf@xs4all.nl>
Content-Type: text/plain
Date: Thu, 31 Jan 2008 13:00:38 -0500
Message-Id: <1201802438.14129.30.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-1.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Thu, 31 Jan 2008 18:00:43 -0000


On Thu, 2008-01-31 at 18:35 +0100, Marco Gerards wrote:
> Pavel Roskin <proski@gnu.org> writes:
> 
> > On Thu, 2008-01-31 at 15:35 +0100, Robert Millan wrote:
> >> On Wed, Jan 23, 2008 at 02:28:25PM -0500, Pavel Roskin wrote:
> >> > On Wed, 2008-01-23 at 20:03 +0100, Marco Gerards wrote:
> >> > > > I see.  Considering that there is enough space on a CD, I'd go with
> >> > > > universal images, if at all possible.
> >> > > 
> >> > > If you mean UDF, it is not supported (yet).
> >> > 
> >> > I mean Apple/CHRP/PREP.
> >> 
> >> Were you going to check this in?  I didn't see any problems with it, IIRC.
> >
> > Checked in with ChangeLog fixes suggested by Marco.
> 
> Not entirely, you missed this one:
> 
> "> * conf/powerpc-ieee1275.mk: Add grub-mkrescue support.
> 
> I guess you mean .rmk?  Please mention the changes you made."

I fixed that part.  It's "rmk" now.  And I don't understand what kind of
changes you want me to describe.  I don't see long descriptions for
changes in *.rmk files.

-- 
Regards,
Pavel Roskin


