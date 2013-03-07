Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UDXIg-00079B-UZ
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2013 04:39:46 -0500
Received: from eggs.gnu.org ([208.118.235.92]:37916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UDXId-000741-Fy
	for grub-devel@gnu.org; Thu, 07 Mar 2013 04:39:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UDXIb-00054S-6z
	for grub-devel@gnu.org; Thu, 07 Mar 2013 04:39:43 -0500
Received: from mail-pb0-f46.google.com ([209.85.160.46]:64137)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UDXIb-000549-0u
	for grub-devel@gnu.org; Thu, 07 Mar 2013 04:39:41 -0500
Received: by mail-pb0-f46.google.com with SMTP id uo15so249844pbc.5
	for <grub-devel@gnu.org>; Thu, 07 Mar 2013 01:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:in-reply-to:references:from:date:message-id
	:subject:to:content-type;
	bh=5QDvxjE8kKyz3xQpZuGvS4/pTP5UoPsT9WdMuNgvTu4=;
	b=teVjI13KV0lGM5usb85F0dAPWx8juFlyALaHrCkZd8mHyJCdeCX5JNzIoOaOqaSDE6
	FfbdDii/1zx10On1QoZqjMe/IeidSvQjxNqGstjp2drxUJ1wh0T+g8YJfcv3QoLsrv38
	TUZOxMHV/+qwQ2zNT+D06vyRj0e3Awt6l7urxQ24uX6exT07GQlxV6QtsTptc0pgub1I
	1t4nJB0lGfzrJe5sZ3lc6834BohrXXgGoZL1p5bHzZqMB/cQCyfrgP24IMpz1dhi9b2f
	v+bUdCjmPhQNh1AgI0oryVVjn9bNYVGPeE0FzBjzzhJGKV4IbocC0FxGACuPFX9To9FG
	fToA==
X-Received: by 10.68.196.35 with SMTP id ij3mr51841851pbc.56.1362649179929;
	Thu, 07 Mar 2013 01:39:39 -0800 (PST)
MIME-Version: 1.0
Received: by 10.70.45.2 with HTTP; Thu, 7 Mar 2013 01:38:59 -0800 (PST)
In-Reply-To: <CADO5Rbj0FMpsWG0tiBL6KK56dJ0WbY5r21GkTb9EH8=0ouA+Uw@mail.gmail.com>
References: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
	<CADO5Rbi-zbcqSPzJG=hThG+vZWtp4mA_6QZzZe8DtmJ=_SUeSg@mail.gmail.com>
	<4ECA22CA-4356-4352-81DC-DDD59B8FA635@colorremedies.com>
	<CADO5RbhY=vx_H5WSsb61yCohwDGnDPzoaCE7dYitn4eMWL9L_Q@mail.gmail.com>
	<CAHh2SOSEXdxi2XEvYce_5iiQ=ggqp5FMKeX_NE70Tq5G3Das2A@mail.gmail.com>
	<CADO5Rbj0FMpsWG0tiBL6KK56dJ0WbY5r21GkTb9EH8=0ouA+Uw@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 7 Mar 2013 09:38:59 +0000
Message-ID: <CAHh2SOS7pKyYdfUD9JEKKS2HL1n+yYDF9_x1CSmNwOdNgGgaFw@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>, n1ea@arrl.net
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.160.46
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Mar 2013 09:39:44 -0000

On Wed, Mar 6, 2013 at 8:00 PM, D.J.J. Ring, Jr. <n1ea@arrl.net> wrote:
>
> Hello Jordan,
>
> Thanks for your kind help.
>
> Unfortunately I was in terrible pain due to illness and I'm blaming it for
> overlooking a dependency or step I needed to follow when installing
> grub-legacy.
>
> It failed and I can no longer boot  my computer.  Since the program
> doesn't seem to have set up correctly SuperGrub and the other Grub fixing
> CDs won't work.  Also since I have no native driver for either eth0 or wifi

If all that's missing is a proper grub installation, then Super GRUB2
Disk should be able to boot your system without any issues (if not,
then I'd like to know why so that I can fix it) . Please start a
thread on help-grub@gnu.org or supergrub-english@mail.berlios.de, or
join #grub or #sgrub on irc.freenode.net and I should be able to get
you running again one way or another without too much trouble (I'd
personally recommend IRC, this type of thing is usually most easily
solved with real time questions and discussion).

> on the computer, I cannot just reinstall the system.  I need to but the hard
> drive on another computer and install the kernel modules then pop it in my
> computer, but this takes time and another computer. I hope I can borrow my
> friend's computer where I write this.
>
> I saved grub and grub-install --version from GRUB2 on my gmail account in
> case I had problems putting Grub Legacy back on this computer.
>
> I should have tried Andrey Borzenkov's suggeston about vga= line now
> working.  Has it worked for the start, we would not have had such trouble.

vga= has always worked exactly the same way in grub2 as it did in grub
legacy, it just gives a deprecation warning with grub2.

> The command line community has been hacking up keep gfxpayload and other
> parameters.   Hopefully the developers of GRUB will put in a line # To Keep
> GRUB console resolution in virtual consoles uncomment the next line by
> removing #.  Would solve the problem for us.

GFXPAYLOAD=keep is the default, so you shouldn't need to uncomment
anything to get what you're asking for *from grub*, but that doesn't
prevent the kernel from discarding the mode that grub hands off to it
and setting its own (as is the default with newer kernels and KMS).
I've said this many times now, and I still stand by it: I think that
what you're noticing is *NOT* a change in grub, but a change in the
linux kernel with the advent of kernel mode setting. Please at least
entertain the possibility that that is the case and stop stating the
contrary as if it were fact.

>
> More later.
>
> Thanks again to all.

You're welcome, and I hope you are able to get your system working again soon.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

