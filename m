Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9Kht-0003x8-49
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 10:38:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9Khr-0003wl-0L
	for grub-devel@gnu.org; Sat, 14 Nov 2009 10:38:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9Khl-0003uz-Nb
	for grub-devel@gnu.org; Sat, 14 Nov 2009 10:38:30 -0500
Received: from [199.232.76.173] (port=32769 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9Khl-0003uw-Kc
	for grub-devel@gnu.org; Sat, 14 Nov 2009 10:38:25 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46116 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N9Khl-0004xa-7g
	for grub-devel@gnu.org; Sat, 14 Nov 2009 10:38:25 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N9Khj-0003Cu-4f
	for grub-devel@gnu.org; Sat, 14 Nov 2009 16:38:23 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N9Khi-0002iH-K9
	for grub-devel@gnu.org; Sat, 14 Nov 2009 16:38:22 +0100
Date: Sat, 14 Nov 2009 16:38:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091114153822.GB7084@thorin>
References: <20091114105926.GA9262@aybabtu.com> <4AFEA700.4030204@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AFEA700.4030204@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gate A20 and i386-qemu port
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
X-List-Received-Date: Sat, 14 Nov 2009 15:38:31 -0000

On Sat, Nov 14, 2009 at 01:48:00PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> Robert Millan wrote:
> > I'm wondering how come the i386-qemu port works if none of its
> > initialization code takes into account gate A20.  Does this
> > mean it's supposed to be already disabled in initial CPU state,
> > and only enabled by BIOS?
> >
> > Or maybe the code only works by chance and would break unexpectedly
> > in specific situations?
> >
> >   
> Without disabling A20 even and odd mibibytes will be squashed together.
> Following code can check A20:
> *((volatile grub_uint8_t *) 0x200000) = 0;
> *((volatile grub_uint8_t *) 0x300000) = 1;
> if (*((volatile grub_uint8_t *) 0x200000))
>   grub_printf ("Expect bugs\n");
> else
>   grub_printf ("You're safe\n");

Yeah, in fact we have gate_a20_check_state() to check for this, but only
in i386-pc.

I find it surprising that i386-qemu works at all without it.  I guess it
only works because the high mem area that would overlap with our code in
0x8200 is never used.

I'll look into this...

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


