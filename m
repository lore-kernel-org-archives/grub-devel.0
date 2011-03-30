Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q51RO-0001jO-EU
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2011 15:52:30 -0400
Received: from [140.186.70.92] (port=51917 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q51RB-0001Ze-Is
	for grub-devel@gnu.org; Wed, 30 Mar 2011 15:52:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q51R8-0007Jn-16
	for grub-devel@gnu.org; Wed, 30 Mar 2011 15:52:14 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:47847)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q51R7-0007JT-Sq
	for grub-devel@gnu.org; Wed, 30 Mar 2011 15:52:13 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q51R5-0003BG-HS
	for grub-devel@gnu.org; Wed, 30 Mar 2011 19:52:11 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q51Qu-0000sM-Q5
	for grub-devel@gnu.org; Wed, 30 Mar 2011 20:52:00 +0100
Date: Wed, 30 Mar 2011 20:52:00 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20110330195159.GS9163@riva.ucam.org>
References: <20110329124031.GK9163@riva.ucam.org> <4D937DDE.1060600@zen.co.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4D937DDE.1060600@zen.co.uk>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.142
Subject: Re: [PATCH] Improve documentation of BIOS installation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Mar 2011 19:52:28 -0000

On Wed, Mar 30, 2011 at 08:00:46PM +0100, Barry Jackson wrote:
> On 29/03/11 13:40, Colin Watson wrote:
> >With http://grub.enbug.org/BIOS_Boot_Partition being down at the moment,
> >I went to look at what corresponding documentation there was in the
> >manual.........
> 
> One question that I cannot find an answer for in the manual here :-
> 18.1 GRUB only offers a rescue shell
> It explains that the only available commands are ls, set, unset and insmod.
> So what use is it?
> Assuming that a module is missing or a variable is incorrect, and
> these are corrected with insmod and set - what next?
> I can see no way to boot after correcting things without a 'boot'
> command available. If you can't boot, why bother with set or insmod.
> I just don't get it!

The manual even answers this question directly with an example:

  http://www.gnu.org/software/grub/manual/grub.html#GRUB-only-offers-a-rescue-shell

See the example after "then you can correct this and enter normal mode
manually".

(Once you are in normal mode with a correct prefix, then commands will
be autoloaded, although you could insmod them manually if you really
wanted.  But this should be self-explanatory once you do it, as entering
normal mode will give you a GRUB menu.)

I've extended the text you refer to
(http://www.gnu.org/software/grub/manual/grub.html#Commands) to link to
this troubleshooting section.  It'll be there the next time we push to
the website.

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

