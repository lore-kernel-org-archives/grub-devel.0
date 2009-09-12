Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmSBe-0007I0-Uq
	for mharc-grub-devel@gnu.org; Sat, 12 Sep 2009 08:58:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmSBd-0007GG-9x
	for grub-devel@gnu.org; Sat, 12 Sep 2009 08:58:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmSBY-0007ET-Q8
	for grub-devel@gnu.org; Sat, 12 Sep 2009 08:58:40 -0400
Received: from [199.232.76.173] (port=52016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmSBY-0007EQ-N3
	for grub-devel@gnu.org; Sat, 12 Sep 2009 08:58:36 -0400
Received: from mx20.gnu.org ([199.232.41.8]:16951)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MmSBY-0000pW-Ca
	for grub-devel@gnu.org; Sat, 12 Sep 2009 08:58:36 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MmSBX-0006tz-QU
	for grub-devel@gnu.org; Sat, 12 Sep 2009 08:58:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MmSBX-0005NU-1s
	for grub-devel@gnu.org; Sat, 12 Sep 2009 14:58:35 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MmSBW-0002xj-Bl
	for grub-devel@gnu.org; Sat, 12 Sep 2009 14:58:34 +0200
Date: Sat, 12 Sep 2009 14:58:34 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090912125834.GA11377@thorin>
References: <1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
	<1251015769.3612.3.camel@fz.local>
	<20090823110321.GM4130@thorin> <1252706059.2616.11.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1252706059.2616.11.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Sat, 12 Sep 2009 12:58:41 -0000

On Fri, Sep 11, 2009 at 05:54:19PM -0400, Pavel Roskin wrote:
> On Sun, 2009-08-23 at 13:03 +0200, Robert Millan wrote:
> 
> > Pavel, if you could confirm that you're ok with checking for module
> > existance, maybe Felix' patch can be made simpler.
> 
> Generally, I would prefer not to rely on the existence of modules, as
> it's a poor substitute for the knowledge whether they are actually
> functional on the target hardware.

I suppose we could put that knowledge into *.rmk files (i.e. stop building
gfxterm on platforms that don't have video backends).  But it's a bit
annoying since it forces us to maintain duplicate declarations for it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


