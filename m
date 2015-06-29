Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z9VtT-0003vm-OK
	for mharc-grub-devel@gnu.org; Mon, 29 Jun 2015 06:02:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48581)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z9VtO-0003lh-3r
	for grub-devel@gnu.org; Mon, 29 Jun 2015 06:02:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z9VtI-0006I4-2p
	for grub-devel@gnu.org; Mon, 29 Jun 2015 06:02:21 -0400
Received: from posta.msw.it ([88.33.124.107]:46556)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z9VtH-0006HO-T6
	for grub-devel@gnu.org; Mon, 29 Jun 2015 06:02:16 -0400
Received: from localhost (localhost [127.0.0.1])
	by posta.msw.it (Postfix) with ESMTP id BAF357810AE;
	Mon, 29 Jun 2015 12:02:12 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at posta.msw.it
Received: from posta.msw.it ([127.0.0.1])
	by localhost (posta.msw.it [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id EiQv5FmmWC5P; Mon, 29 Jun 2015 12:02:04 +0200 (CEST)
Received: by posta.msw.it (Postfix, from userid 33)
	id A26957810CE; Mon, 29 Jun 2015 12:02:04 +0200 (CEST)
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: macosx (darwin) fail to boot from Grub2
X-PHP-Originating-Script: 0:main.inc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Mon, 29 Jun 2015 12:02:04 +0200
From: danjde@msw.it
In-Reply-To: <20150628202221.31a76b02@opensuse.site>
References: <476fd913934dfcd834c06b8aa9f3046b@msw.it>
	<20150628202221.31a76b02@opensuse.site>
Message-ID: <e4892d6fb49e753d6e9e494f6eea72d8@msw.it>
X-Sender: danjde@msw.it
User-Agent: Roundcube Webmail/0.7.2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 88.33.124.107
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 29 Jun 2015 10:02:26 -0000

I've made as suggested, but obtain:


"invalid signature"
"press enter to go back"



(...)
>
> This does not work on native EFI grub (i.e. when grub platform is
> x86_64-efi or i386-efi). You can use EFI chainloading to start Mac OS 
> X
> bootloader instead of trying to load kernel directly. Somehing like
>
> To load OSX, use the following section in grub.cfg:
>
> menuentry "MacOSX" {
>   # Search the root device for Mac OS X's loader.
>   search --file --no-floppy --set=root /usr/standalone/i386/boot.efi
>   # chainload the loader, pass parameters like -v directly
>   chainloader (${root})/usr/standalone/i386/boot.efi #-v
> }
>
> I think boot.efi is also present under some other path, I forgot. The
> above is from Ubuntu page.


thanks!

davide

