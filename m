Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPHUt-0001qh-V4
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 14:40:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46372)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TPHUr-0001oX-UA
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:40:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TPHUr-00044V-0D
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:40:37 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:38534)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TPHUq-00044A-S1
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:40:36 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id CB2E92075B
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 14:40:34 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 19 Oct 2012 14:40:34 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 19 Oct 2012 14:40:34 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB for ARM based devices
Message-ID: <20121019184034.GG18610@csclub.uwaterloo.ca>
References: <CAH+uV=y8NFiJKgb15JQw3OWQPWGYOavzpRGA3kTb9ftonCWutA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAH+uV=y8NFiJKgb15JQw3OWQPWGYOavzpRGA3kTb9ftonCWutA@mail.gmail.com>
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
X-List-Received-Date: Fri, 19 Oct 2012 18:40:38 -0000

On Fri, Oct 19, 2012 at 07:33:26PM +0100, Adam Hunston wrote:
> Hello fellow developers,
> 
> Am looking to compile a version of grub to work on ARM based devices, e.g.
> the tablet world, is anybody interested in joining me on this, or have any
> ideas for starting..? I am thinking probably looking at the legacy
> bootloaders is probably a good start...
> 
> Kind regards, Adam

Does the arm device you have in mind have firmware seperate from the
boot loader?  For most devices (The Loongson MIPS devices being one
of the few exceptions) grub expects the firmware to provide hardware
initialization and device enumeration.

uboot and redboot on the other hand tend to handle all the hardware
initialization and device detection and are both the firmware and the
boot loader in one.

grub on some of those Loongson devices is also the firmware though.
grub is mainly a boot loader only though.

-- 
Len Sorensen

