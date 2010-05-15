Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ODBXL-0007xC-Fi
	for mharc-grub-devel@gnu.org; Sat, 15 May 2010 03:11:51 -0400
Received: from [140.186.70.92] (port=41930 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ODBXE-0007um-K9
	for grub-devel@gnu.org; Sat, 15 May 2010 03:11:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ODBX4-0003je-6k
	for grub-devel@gnu.org; Sat, 15 May 2010 03:11:44 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:55363)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ODBX3-0003ix-Oj
	for grub-devel@gnu.org; Sat, 15 May 2010 03:11:33 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1ODBX1-0007F6-On
	for grub-devel@gnu.org; Sat, 15 May 2010 07:11:31 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1ODBWx-00033h-00; Sat, 15 May 2010 08:11:27 +0100
Date: Sat, 15 May 2010 08:11:27 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100515071117.GG21862@riva.ucam.org>
References: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
	<AANLkTimE2LigB9CGerONiqCWgF3yVpzQD0u-ZiQ53q3O@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTimE2LigB9CGerONiqCWgF3yVpzQD0u-ZiQ53q3O@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 back to lilo ?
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
X-List-Received-Date: Sat, 15 May 2010 07:11:51 -0000

On Sat, May 15, 2010 at 08:02:22AM +0530, BVK Chaitanya wrote:
> I tend to agree.  IIRC, with grub-legacy (on debian), we could simply
> add any user customizations at the end of the menu.lst (after auto
> generated list markers) which would remain there even after
> update-grub operations.  Thus user had an easier way to add his
> customizations (without even need to run update-grub).
> 
> With GRUB2 that simplicity is not there anymore.

Simplicity ... except when it broke.  Which it did, all the time.  Let's
not follow the model of those marker comments!

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

