Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PCqvl-0004ea-4F
	for mharc-grub-devel@gnu.org; Mon, 01 Nov 2010 05:43:57 -0400
Received: from [140.186.70.92] (port=34376 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PCqvh-0004eH-2P
	for grub-devel@gnu.org; Mon, 01 Nov 2010 05:43:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PCqvf-0005J8-Gb
	for grub-devel@gnu.org; Mon, 01 Nov 2010 05:43:52 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:51057)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PCqvf-0005If-CM
	for grub-devel@gnu.org; Mon, 01 Nov 2010 05:43:51 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PCqvc-0001kL-T3
	for grub-devel@gnu.org; Mon, 01 Nov 2010 09:43:49 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PCqvc-0004jQ-00; Mon, 01 Nov 2010 09:43:48 +0000
Date: Mon, 1 Nov 2010 09:43:48 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101101094348.GP21862@riva.ucam.org>
References: <20101031020443.01829306@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20101031020443.01829306@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Option "profile"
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
X-List-Received-Date: Mon, 01 Nov 2010 09:43:54 -0000

On Sun, Oct 31, 2010 at 02:04:43AM -0200, Teresa e Junior wrote:
> So here it goes: is the command-line option "profile" some patch
> available only for Ubuntu (nothing I could find looking at the Ubuntu
> Changelog)? Or do I need a newer version of Grub?

Command-line options may be set in the GRUB configuration file, but
(with a few very narrow exceptions) GRUB does not interpret them and has
no idea what they mean.  They are interpreted either by the kernel, by
the distribution's initramfs scripts, or by the distribution's init
scripts.  It is not usually correct to ask about them on this mailing
list.

In Ubuntu, the 'profile' option is interpreted by
/etc/init/bootchart.conf.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

