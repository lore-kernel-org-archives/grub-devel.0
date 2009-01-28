Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSDSJ-0002P8-Mz
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2009 11:39:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSDSG-0002Lw-SZ
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:39:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSDSF-0002JB-44
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:39:56 -0500
Received: from [199.232.76.173] (port=51448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSDSE-0002J3-VS
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:39:54 -0500
Received: from c60.cesmail.net ([216.154.195.49]:9916)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LSDSE-0007rH-KX
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:39:54 -0500
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 28 Jan 2009 11:39:53 -0500
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id 3C7A934C6D;
	Wed, 28 Jan 2009 11:40:33 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090128070905.4dcf7f4f@gibibit.com>
References: <a6a0fea0901280501x45fb8b27td2f583114594ea6@mail.gmail.com>
	<20090128070905.4dcf7f4f@gibibit.com>
Content-Type: text/plain
Date: Wed, 28 Jan 2009 11:39:50 -0500
Message-Id: <1233160790.7234.17.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.3 (2.24.3-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: anthony.cunningham@gmail.com
Subject: Re: Random selections and changing splash screen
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
X-List-Received-Date: Wed, 28 Jan 2009 16:39:57 -0000

On Wed, 2009-01-28 at 07:09 -0800, Colin D Bennett wrote:

> I really try to avoid using indices to refer to entries in the grub.cfg
> since that makes it brittle to change (if you add/move/delete an entry,
> some of your index references may need to be changed, and it's up to
> you to figure out which ones).

I believe "random" would be a useless feature.  An absolute majority of
users want their systems to be predictable.  Maybe desktop themes can
change randomly, but changing the OS randomly could be a big annoyance.

It's not a coincidence that random number generators are mostly used by
security applications to foil external attacks.  Using randomness in the
bootloader would be akin to treating the user as an enemy.

If any computer vendors want that, they have enough resources to
implement it themselves.  And then they will be blamed, no matter how
well they do it.

> > Also another feature I thought of (when may exist) is a per entry
> > splashscreen setting, and moving up and down with the arrow keys would
> > change the background splashscreen.
> > I think this would be a nice feature to show OS specific splashscreens
> > Windows, Red Hat, FreeBSD etc.
> > 
> > Anthony
> 
> By the 'splashscreen', do you mean the background image behind the GRUB
> menu?  So, as you press the arrow keys up and down on the GRUB menu to
> select an entry to boot, the background image is changing depending on
> the highlighted menu entry?
> 
> This is definitely possible, and it could be done on a theme-by-theme
> basis (this would be, IMO, a great place to use Lua scripting in
> the theme[1]). If the background-switching feature really seems useful,
> I can take a look at adding it to my gfxmenu branch sometime, which is
> in the final stages of preparation for merging into mainline GRUB.

For greater flexibility, we could support images that don't occupy the
whole screen, but rather display on top of the main background.  We
could have images for active and inactive entries.  This way, for
example, memtest86 could show its logo instead of the text, and if it's
selected, the logo would become brighter.  The image for the active
entry should be shown on top, in case it overlaps with other entries.

Disclaimer: I'm not an expert in such things and I'm not going to code
it.

-- 
Regards,
Pavel Roskin


