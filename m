Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTgs5-0002PF-Vh
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 13:16:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTgs4-0002OG-5c
	for grub-devel@gnu.org; Sun, 01 Feb 2009 13:16:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTgs2-0002NB-AW
	for grub-devel@gnu.org; Sun, 01 Feb 2009 13:16:39 -0500
Received: from [199.232.76.173] (port=56656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTgs1-0002N1-WE
	for grub-devel@gnu.org; Sun, 01 Feb 2009 13:16:38 -0500
Received: from moutng.kundenserver.de ([212.227.126.186]:57233)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LTgs1-0002fF-Dk
	for grub-devel@gnu.org; Sun, 01 Feb 2009 13:16:37 -0500
Received: from [85.180.18.72] (e180018072.adsl.alicedsl.de [85.180.18.72])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1LTgrz419O-0007mM; Sun, 01 Feb 2009 19:16:36 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4985E340.2050207@earthlink.net>
References: <498525F5.7060609@earthlink.net> <498561A1.4090407@nic.fi>
	<4985BA25.4080506@earthlink.net> <1233501790.3440.1.camel@fz.local>
	<4985C9B9.3040100@earthlink.net> <1233504820.3440.4.camel@fz.local>
	<4985E340.2050207@earthlink.net>
Content-Type: text/plain
Date: Sun, 01 Feb 2009 19:16:38 +0100
Message-Id: <1233512198.3440.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX188H/bNCAzuy/VcaTWVS18ASQKa/8HUOcjvYWc
	CJ+GkAKBVINMB9fPSpHkR3IISJDQm3r/sLdxXhinuHMl5/oyhp
	aZX79ZQplo6wroERcoS8jc38Gm4DKkg
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Help with Grub2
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
X-List-Received-Date: Sun, 01 Feb 2009 18:16:40 -0000

Am Sonntag, den 01.02.2009, 13:00 -0500 schrieb BandiPat:

> Felix,
> You are my new hero!  That was the problem, the XFS I was using.  Once I 
> got the newest release built and installed, everything worked as it 
> should.  Yaaay!  I can't thank you enough for your help.  It's really a 
> very simple and painless process, if all things are correct.

Nice.

> Now I just need to add some other entries to use, plus I would like to 
> make the loader screen a bit prettier.  If I just want to boot to 
> runlevel 3, can I use the standard boot entry that takes me to the gui 
> and just add "append=3" as the last entry?

No append=3 is LILO syntax not GRUB.
You do it like this:
linux   /boot/vmlinuz-2.6.26-1-amd64 root=/dev/sda1 3
By the way you can use grub-mkconfig to generate a grub.cfg for you.

> I also want to add a memtest entry.  The boot loader screen is 
> themeable, isn't it or you can use a graphic, jpg or png, etc?  Sorry 
> for all the questions, but I'm excited that it finally works.  Now I 
> want to start playing and learning.

Oh for the graphic mode to work you need to have /usr/src/unifont.bdf
file which is for Debian/Ubuntu in bf-utf-source package and then
compile grub2 with `./configure --enable-grub-mkfont' so that the fonts
files needed for it are generated.
And then you can use a background image with something like this in
grub.cfg:
insmod png
background_image /my/image.png
or you can use insmod jpeg or tga

Themes are not yet supported but Colin's gfxmenu branch will be merged
soon.

-- 
Felix Zielcke



