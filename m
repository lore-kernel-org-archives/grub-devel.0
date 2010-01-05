Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSDxH-0005eV-EN
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2010 13:16:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSDxF-0005b0-BR
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:16:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSDxA-0005Qq-6k
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:16:28 -0500
Received: from [199.232.76.173] (port=33231 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSDxA-0005Qf-3G
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:16:24 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:51073)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NSDx9-0000ME-HU
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:16:23 -0500
Received: from [85.180.21.217] (e180021217.adsl.alicedsl.de [85.180.21.217])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MRzqc-1NLBiT0yxm-00TKJm; Tue, 05 Jan 2010 19:16:19 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4B437FCD.4040609@jamadots.com>
References: <321078.3571.qm@web88205.mail.re2.yahoo.com>
	<4B437FCD.4040609@jamadots.com>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 05 Jan 2010 19:16:18 +0100
Message-ID: <1262715378.2635.8.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+wHzKJc0HEe9obStAAZwJ4yT3EquDG3hWKEoS
	3MXhx6Gqm8PJz6px/soP5dVJaJUcSS9ykrKMA9SskfCrh3xnJ2
	NV/nLKW4wJfQji8NYTgJjq94pgapHnq
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB update problems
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
X-List-Received-Date: Tue, 05 Jan 2010 18:16:29 -0000

Am Dienstag, den 05.01.2010, 13:07 -0500 schrieb Henry W. Peters:
> I run Debian Lenny sid/squeeze, the updater this morning just
> "updated" 
> my GRUB2 version... (not sure of the version).

normally it doestn't make sense to have stable (lenny), testing
(squeeze) and unstable (sid) in /etc/apt/sources.list
Usually you only use one of them.

> I probably need to get the display resolution in GRUB to correspond to
> 
> my ACTUAL desktop resolution... I'm guessing; so, until GRUB  works
> out 
> what appears to me, to be a 'bug' (?), or I can know what to do to 
> remedy... perhaps there is a workaround someone can suggest?

I think you didn't set a device in the debconf prompt which asked for
one.
You need to run grub-install to update it. Else the graphical terminal
won't get anymore enabled by update-grub/grub-mkconfig.

And also check GRUB_GFXMODE in /etc/default/grub, which is the
resolution for GRUB if the graphical terminal is enabled.

> & one more note, I also had a problem with GRUB (or what ever...) when
> I 
> hit the restart/shut down routine... it would sometimes only do a log 
> off, & then I would have to do a restart from the log on screen,
> well... 
> it's back with this recent version of GRUB.

This has nothing to do with GRUB.
> Any helpful help appreciated.
> 
> Henry
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



