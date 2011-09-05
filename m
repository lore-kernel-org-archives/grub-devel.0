Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R0hIJ-0002zN-3A
	for mharc-grub-devel@gnu.org; Mon, 05 Sep 2011 18:05:31 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46757)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1R0hIG-0002zF-P4
	for grub-devel@gnu.org; Mon, 05 Sep 2011 18:05:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1R0hIF-0008E4-QN
	for grub-devel@gnu.org; Mon, 05 Sep 2011 18:05:28 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:42366)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1R0hIF-0008Dl-Nw
	for grub-devel@gnu.org; Mon, 05 Sep 2011 18:05:27 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id C34E5458; Mon,  5 Sep 2011 18:05:26 -0400 (EDT)
Date: Mon, 5 Sep 2011 18:05:26 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Timeout broken with serial port
Message-ID: <20110905220526.GD15310@caffeine.csclub.uwaterloo.ca>
References: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
	<4E54C70A.8050503@gmail.com>
	<CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Mon, 05 Sep 2011 22:05:29 -0000

On Mon, Sep 05, 2011 at 09:40:42PM +0200, Michal Suchanek wrote:
> I did not have the cable connected at all at the other end. Connecting
> it to my notebook resolves the problem.
> 
> Still it is definitely a bug in Grub that it interprets noise as keypresses.
> 
> Is there not DTR line?
> 
> If every switch with serial console failed to boot when there is
> nothing connected to it there would be no internet. This is not how a
> serial enabled device should behave.

If the UART (not grub) interprets noise as valid data, then it will pass
that to grub which legitimately sees that as keypresses.

Not a bug in software, just bad hardware.

DTR is used for modems and such, generally not for consoles, and besides
who is the terminal?  The serial port on many devices can be the terminal
if you connect it to a modem, but might just as well be the client device
connected to some other terminal (like when used as the grub interface).

-- 
Len Sorensen

