Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmSU6-0000qN-Qj
	for mharc-grub-devel@gnu.org; Sat, 12 Sep 2009 09:17:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmSU4-0000lP-8V
	for grub-devel@gnu.org; Sat, 12 Sep 2009 09:17:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmSTz-0000eB-Bv
	for grub-devel@gnu.org; Sat, 12 Sep 2009 09:17:43 -0400
Received: from [199.232.76.173] (port=53986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmSTy-0000dp-UM
	for grub-devel@gnu.org; Sat, 12 Sep 2009 09:17:39 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:54599)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MmSTy-0004Zm-Ah
	for grub-devel@gnu.org; Sat, 12 Sep 2009 09:17:38 -0400
Received: from [85.180.11.101] (e180011101.adsl.alicedsl.de [85.180.11.101])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1MmSTw2NH2-0003in; Sat, 12 Sep 2009 15:17:36 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090912125834.GA11377@thorin>
References: <1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
	<1251015769.3612.3.camel@fz.local> <20090823110321.GM4130@thorin>
	<1252706059.2616.11.camel@mj>  <20090912125834.GA11377@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 12 Sep 2009 15:17:35 +0200
Message-Id: <1252761455.2854.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/r/wrupJTwIS5/kuJgVjjlGsTa6D7RsiyB8Q5
	Ws+UWPqFX4rSSBsnsFLQIs00pr1hUS5PoOjZWe0eDeODIUPlV0
	9meuW4vlXE+cZSW4S1yhQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Sat, 12 Sep 2009 13:17:44 -0000

Am Samstag, den 12.09.2009, 14:58 +0200 schrieb Robert Millan:
> On Fri, Sep 11, 2009 at 05:54:19PM -0400, Pavel Roskin wrote:
> > On Sun, 2009-08-23 at 13:03 +0200, Robert Millan wrote:
> > 
> > > Pavel, if you could confirm that you're ok with checking for module
> > > existance, maybe Felix' patch can be made simpler.
> > 
> > Generally, I would prefer not to rely on the existence of modules, as
> > it's a poor substitute for the knowledge whether they are actually
> > functional on the target hardware.
> 
> I suppose we could put that knowledge into *.rmk files (i.e. stop building
> gfxterm on platforms that don't have video backends).  But it's a bit
> annoying since it forces us to maintain duplicate declarations for it.
> 

And we'd need to define a fixed video backend for every target, else we
still have to check if there's a suitable one.
I don't see why that would be better then the current method.
And I doubt we can check inside the OS if the avaible video backends
actually work on the machine of the user.

-- 
Felix Zielcke
Proud Debian Maintainer



