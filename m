Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S039Q-00020J-F9
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 22:45:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S039L-00020C-4x
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:45:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S039D-0005Nz-R4
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:45:51 -0500
Received: from che.mayfirst.org ([209.234.253.108]:60162)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S039D-0005Ns-NN
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:45:43 -0500
Received: from [192.168.13.75] (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id DC8D5F970
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 22:45:40 -0500 (EST)
Message-ID: <4F4464F6.9030505@fifthhorseman.net>
Date: Tue, 21 Feb 2012 22:45:58 -0500
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
User-Agent: Mozilla/5.0 (X11; Linux i686; rv:9.0) Gecko/20120125 Icedove/9.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: cruft left over from "make uninstall" [was: failed to build bzr
	head on powerpc (ieee1275)]
References: <87aa4biwp1.fsf@pip.fifthhorseman.net>
	<CAJ0EP40JhujEzMPR5ED0Qs24p1p_LJZpeLHRvP9Az4uwswkWmw@mail.gmail.com>
	<4F445A7B.9050209@fifthhorseman.net>
	<CAJ0EP43x45Y63+_Pnnyvb=LqbcPvHu8LZK6oetYkM_cgW7SPDg@mail.gmail.com>
In-Reply-To: <CAJ0EP43x45Y63+_Pnnyvb=LqbcPvHu8LZK6oetYkM_cgW7SPDg@mail.gmail.com>
X-Enigmail-Version: 1.3.4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Wed, 22 Feb 2012 03:45:55 -0000

On 02/21/2012 10:23 PM, Mike Gilbert wrote:
> On Tue, Feb 21, 2012 at 10:01 PM, Daniel Kahn Gillmor
> <dkg@fifthhorseman.net> wrote:
>>  make install
>>  make uninstall
>>
>> That appears to have left a few files in /usr/local that i think it
>> shouldn't have.
> 
> This is why I use my package manger (portage) to install *everything*.

I also use my package manager (dpkg and apt) to install everything
during normal use; however, phcoder wanted me to try some changes
against trunk and my distro's packaging (debian) isn't tracking trunk
directly.

Even if debian was tracking GRUB's trunk directly, when upstream asks me
to test against trunk, i try to test against "vanilla" trunk (without
any distro patches) so i can rule out the distro as the source of any
divergent expectations.

Anyway, "make uninstall" should behave better than it did here, i think.

	--dkg

