Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OSb88-0003Hs-K0
	for mharc-grub-devel@gnu.org; Sat, 26 Jun 2010 15:33:32 -0400
Received: from [140.186.70.92] (port=43668 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OSb85-0003Hj-6F
	for grub-devel@gnu.org; Sat, 26 Jun 2010 15:33:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OSb84-0001dE-1x
	for grub-devel@gnu.org; Sat, 26 Jun 2010 15:33:29 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:55124)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OSb83-0001d3-Rk
	for grub-devel@gnu.org; Sat, 26 Jun 2010 15:33:28 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OSb81-0008Nc-Uz
	for grub-devel@gnu.org; Sat, 26 Jun 2010 19:33:26 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OSb81-0000xG-00; Sat, 26 Jun 2010 20:33:25 +0100
Date: Sat, 26 Jun 2010 20:33:25 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100626193325.GV21862@riva.ucam.org>
References: <20100618213826.ru2tw6cfggw8ooc0-cebfxv@webmail.spamcop.net>
	<4C1D481B.8030205@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C1D481B.8030205@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Support Fedora 13 initrd filenames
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
X-List-Received-Date: Sat, 26 Jun 2010 19:33:30 -0000

On Sun, Jun 20, 2010 at 12:43:39AM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 06/19/2010 03:38 AM, Pavel Roskin wrote:
> > The initial ramdisk on Fedora 13 is called "initramfs-${version}.img"
> > unlike older versions of Fedora, which used "initrd-${version}.img"
> 
> Bitrot in naming of initrd is a bad thing. Unfortunately we can't ignore
> Fedora. So go ahead

I've gone ahead and committed this on Pavel's behalf, since some time
had passed.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

