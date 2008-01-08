Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCAWG-00061M-EB
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 04:13:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCAWE-0005zL-80
	for grub-devel@gnu.org; Tue, 08 Jan 2008 04:13:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCAWC-0005xW-I1
	for grub-devel@gnu.org; Tue, 08 Jan 2008 04:13:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCAWC-0005xJ-Ec
	for grub-devel@gnu.org; Tue, 08 Jan 2008 04:13:08 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCAWC-0002a6-9T
	for grub-devel@gnu.org; Tue, 08 Jan 2008 04:13:08 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCAW8-0001Td-Sm
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:13:07 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCAUU-0001RB-Mt
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:11:23 +0100
Date: Tue, 8 Jan 2008 10:11:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108091122.GA4044@thorin>
References: <1199735509.7308.68.camel@localhost.localdomain>
	<20080107220004.GA23660@thorin>
	<1199743610.7308.77.camel@localhost.localdomain>
	<20080107221348.GC23660@thorin>
	<1199744773.7308.86.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199744773.7308.86.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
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
X-List-Received-Date: Tue, 08 Jan 2008 09:13:10 -0000

On Tue, Jan 08, 2008 at 11:26:13AM +1300, Centurion Computer Technology (2005) Ltd wrote:
> On Mon, 2008-01-07 at 23:13 +0100, Robert Millan wrote:
> > That's a mirror of our CVS, right?  You mean that you want me to add the debian
> > stuff to CVS, or... ?
> 
> Hopefully Pavel can enlighten us on how  this relates to CVS.  I thought
> everything was/had moved to git.  I assume that if youa dd it to CVS
> then it will be magically replicated in the git repository

Uhm yes, I suppose so.  Well, anyway, I don't think adding the debian directory
to official GRUB CVS is a good idea.  Debian has its own policies, and there
are strong reasons for having the packaging be split from upstream.

Perhaps there's an easier way to archive what you need.  For example, you could
simply grab the latest debian package, and start working from there.  Then you
can revision-control your tree with git;  this worked well for me (I made a
local SVN repository for my own use when working on the LinuxBIOS port).

> > I'm sorry but I'm not familiar with git.  I know it supports strange branching
> > stuff but that's about it :-)
> 
> For debian there is also cool tools like git-buildpackage which runs the
> dbuild process straight out of the git tree and git-dch for updating the
> changelog with the comments out of gits commit logs.  Definitely worth a
> play.

I might have a look when I have some free time.  Just not now :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


