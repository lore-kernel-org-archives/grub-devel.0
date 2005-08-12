Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E3i4U-00047E-4x
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2005 18:32:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E3i3c-0003jw-Sd
	for grub-devel@gnu.org; Fri, 12 Aug 2005 18:31:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E3i3D-0003ae-3v
	for grub-devel@gnu.org; Fri, 12 Aug 2005 18:31:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E3i3C-0003Tg-KS
	for grub-devel@gnu.org; Fri, 12 Aug 2005 18:30:54 -0400
Received: from [68.164.221.210] (helo=mailgate.ka8zrt.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E3i7D-0006LM-CN
	for grub-devel@gnu.org; Fri, 12 Aug 2005 18:35:03 -0400
Received: from pell.home.ka8zrt.com (pell.home.ka8zrt.com [192.168.0.2])
	by mailgate.ka8zrt.com (8.13.4/8.12.10) with ESMTP id j7CMJkUv000639
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 18:19:46 -0400 (EDT)
Received: from pell.home.ka8zrt.com (localhost [127.0.0.1])
	by pell.home.ka8zrt.com (8.12.10/8.12.10) with ESMTP id j7CMJkkm001918
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 18:19:46 -0400 (EDT)
Received: (from cinnion@localhost)
	by pell.home.ka8zrt.com (8.12.10/8.12.10/Submit) id j7CMJkxh001917
	for grub-devel@gnu.org; Fri, 12 Aug 2005 18:19:46 -0400 (EDT)
Date: Fri, 12 Aug 2005 18:19:46 -0400
From: Douglas Wade Needham <site.grub@ka8zrt.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050812221946.GB1423@pell.home.ka8zrt.com>
References: <4219D62D.3000109@omniflux.com> <42F94D30.7030204@omniflux.com>
	<874q9vm9ek.fsf@student.han.nl>
	<200508122217.50084.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200508122217.50084.okuji@enbug.org>
User-Agent: Mutt/1.4.2i
X-Mailer-Info: http://www.math.fu-berlin.de/~guckes/mutt/
X-Editor: Emacs 20.7.1
X-Loop: cinnion@ka8zrt.com
Subject: Re: x86 serial support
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
X-List-Received-Date: Fri, 12 Aug 2005 22:32:11 -0000

Gee...how long has it been since I threw out the old TTYs and LA120s
I used to use as consoles!!!  But I know in the realm I work
(networking gear and telecom server), serial consoles will continue to
be there.  Even the latest cPCI blade servers all have a serial port
for consoles, if for nothing else than to set parameters for things
like dhcp, long before the network is up.  Indeed, the equipment one
of my employer's OEM partners is getting from Intel by default has a
serial console configured (9600 8N1) which allows you to get into the
BIOS or do anything else.  And a PXE booted GRUB 1 worked great on it,
and was able to load the ISL image to prep the disk in these boxes
with our network switch software.

My personal opinion is to say that for serial ports, the minimum we
should consider should be ANSI or VT100.  After all, who out there
cannot get their hands on a package such as Kermit.  It has been an
age, but IIRC, even the program on Windows supports these two types.
But if you think about it, it should not be that hard to output 24 or
25 lines each time you need to redraw.

- Doug

Quoting Yoshinori K. Okuji (okuji@enbug.org):
> On Friday 12 August 2005 18:01, Marco Gerards wrote:
> > Why can't we use a menu?  Is it really that slow to update the menu
> > over a serial console?
> 
> In a dumb terminal, the problem is that there is no way to go back to a 
> previous line.
> 
> Honestly, I do not want to support dumb terminals. They are rarely used 
> nowadays, even though the maintenance cost of an independent menu interface 
> is quite high. Today, even fancy serial terminals are also disappearing. 
> Since most embedded systems have ethernet interfaces, the future will be net 
> console rather than serial console.
> 
> Okuji
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Douglas Wade Needham - KA8ZRT        UN*X Consultant & UW/BSD kernel programmer
Email:  cinnion @ ka8zrt . com       http://cinnion.ka8zrt.com
Disclaimer: My opinions are my own.  Since I don't want them, why
            should my employer, or anybody else for that matter! 


