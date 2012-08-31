Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T7SDq-0000HP-Rl
	for mharc-grub-devel@gnu.org; Fri, 31 Aug 2012 10:29:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51782)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T7SDo-0000F6-R0
	for grub-devel@gnu.org; Fri, 31 Aug 2012 10:29:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T7SDn-0003nJ-QV
	for grub-devel@gnu.org; Fri, 31 Aug 2012 10:29:20 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:37678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T7SDn-0003nD-MX
	for grub-devel@gnu.org; Fri, 31 Aug 2012 10:29:19 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 88D7220D83;
	Fri, 31 Aug 2012 10:29:17 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 31 Aug 2012 10:29:17 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 31 Aug 2012 10:29:17 -0400
To: phil@pricom.com.au, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: chained grub2 derivative bootauto system
Message-ID: <20120831142917.GW1237@csclub.uwaterloo.ca>
References: <CAPr7RtUCLRh3BNzu7kC=0wOivUVgDYee6AttYVic-PKq3eh-wg@mail.gmail.com>
	<24a099d672245db068e12c502da3a3a0@pricom.com.au>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <24a099d672245db068e12c502da3a3a0@pricom.com.au>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Fri, 31 Aug 2012 14:29:21 -0000

On Fri, Aug 31, 2012 at 09:19:43AM +1000, Philip Rhoades wrote:
> Ivo,
> 
> Interesting idea - I particularly like the idea of booting from
> arbitrary isos.

Too bad that accessing an iso on a usb key is nothing like an actual cd
or dvd and the sytem you boot must have support for the fact you put the
iso on the usb key rather than as a real disc.  Nothing the boot loader
can do to change that.

If it was really that simple, someone would already have made such a
boot loader for use on usb keys.  The reason it doesn't exist yet is
that it can't exist.

-- 
Len Sorensen

