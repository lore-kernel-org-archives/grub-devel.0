Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCDMD-0005gw-Qk
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 07:15:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCDM9-0005ci-Oi
	for grub-devel@gnu.org; Tue, 08 Jan 2008 07:14:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCDM7-0005YY-DN
	for grub-devel@gnu.org; Tue, 08 Jan 2008 07:14:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCDM7-0005YM-7B
	for grub-devel@gnu.org; Tue, 08 Jan 2008 07:14:55 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCDM7-0006cx-Cb
	for grub-devel@gnu.org; Tue, 08 Jan 2008 07:14:55 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCDM4-0001mw-N6
	for grub-devel@gnu.org; Tue, 08 Jan 2008 13:14:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCDKU-0001HM-Cz
	for grub-devel@gnu.org; Tue, 08 Jan 2008 13:13:14 +0100
Date: Tue, 8 Jan 2008 13:13:14 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108121314.GC4270@thorin>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199787703.7671.18.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 12:14:59 -0000

On Tue, Jan 08, 2008 at 11:21:43AM +0100, Martin Braure de Calignon wrote:
> > Yes, but first I need to understand better what you saw.  Does "graphical"
> > mean it was in VESA mode?  You can tell that because "terminal" command would
> > return "gfxterm" rather than "console".  Or does it simply mean you had a
> > menu?
> > When you say "with no entry", does this mean you didn't see any text
> at all
> > (including the messages at the top and bottom)?  Or just that there were no
> > options in the menu?
> > 
> I've just reinstall the default configuration files of grub2 and reboot.
> What I have is a black and white screen with "GNU GRub Version 1.95",
> then a menu without any entry and then the message on the bottom saying
> me that I can do some commands.

Ok, so you have fonts.  What are the color settings?  (run "set" and check
for menu_color_* variables)

> Then I go in 'command mode', do a insmod lvm, then
> configFile /boot/grub/grub.cfg and it works perfectly.

When you're in command mode, is "normal" module inserted?  (use lsmod)

What happens if you don't insmod lvm and try configfile /boot/grub/grub.cfg
directly?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


