Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JC0QI-0008Tg-41
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 17:26:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JC0QE-0008Sm-Rr
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:26:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JC0QE-0008SS-0f
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:26:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JC0QD-0008SP-Rm
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:26:17 -0500
Received: from ironport-smtp01.maxnet.net.nz ([123.100.71.100])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1JC0QD-0006s9-8T
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:26:17 -0500
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: Ao8CANk1gkfKWSAK/2dsb2JhbACoUA
X-IronPort-AV: E=Sophos;i="4.24,255,1196593200"; 
   d="scan'208";a="7437"
Received: from smtp02.maxnet.net.nz ([202.89.32.10])
	by ironport-smtp01.maxnet.net.nz with ESMTP; 08 Jan 2008 11:26:14 +1300
Received: from [192.168.2.90] (port166-126.ubs.maxnet.net.nz [203.89.166.126])
	by smtp02.maxnet.net.nz (Postfix) with ESMTP id 5713E6F749D
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 11:26:14 +1300 (NZDT)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080107221348.GC23660@thorin>
References: <1199735509.7308.68.camel@localhost.localdomain>
	<20080107220004.GA23660@thorin>
	<1199743610.7308.77.camel@localhost.localdomain>
	<20080107221348.GC23660@thorin>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Tue, 08 Jan 2008 11:26:13 +1300
Message-Id: <1199744773.7308.86.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Debian Packaging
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
X-List-Received-Date: Mon, 07 Jan 2008 22:26:19 -0000


On Mon, 2008-01-07 at 23:13 +0100, Robert Millan wrote:
> On Tue, Jan 08, 2008 at 11:06:50AM +1300, Centurion Computer Technology (2005) Ltd wrote:
> > > > Robert, Can you please add the debian packaging specific stuff to the
> > > > git repo.
> > > 
> > > What git repo?
> > > 
> > 
> > The one Pavel setup at:
> > 	http://repo.or.cz/w/grub2.git
> > (that's the project's web page, see it for download instructions)
> 
> That's a mirror of our CVS, right?  You mean that you want me to add the debian
> stuff to CVS, or... ?

Hopefully Pavel can enlighten us on how  this relates to CVS.  I thought
everything was/had moved to git.  I assume that if youa dd it to CVS
then it will be magically replicated in the git repository

> 
> I'm sorry but I'm not familiar with git.  I know it supports strange branching
> stuff but that's about it :-)

For debian there is also cool tools like git-buildpackage which runs the
dbuild process straight out of the git tree and git-dch for updating the
changelog with the comments out of gits commit logs.  Definitely worth a
play.
> 
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



