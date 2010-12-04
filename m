Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POuqs-0004M1-Fl
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2010 11:20:46 -0500
Received: from [140.186.70.92] (port=50832 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POuqp-0004LT-O3
	for grub-devel@gnu.org; Sat, 04 Dec 2010 11:20:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1POuqo-0004BE-Ce
	for grub-devel@gnu.org; Sat, 04 Dec 2010 11:20:43 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:40712)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1POuqo-0004At-8F
	for grub-devel@gnu.org; Sat, 04 Dec 2010 11:20:42 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1POuqm-0004Cu-RY
	for grub-devel@gnu.org; Sat, 04 Dec 2010 16:20:40 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1POuql-0003oy-00; Sat, 04 Dec 2010 16:20:39 +0000
Date: Sat, 4 Dec 2010 16:20:39 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101204162039.GB21862@riva.ucam.org>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
	<20101202212920.GX21862@riva.ucam.org> <4CF812B2.8080209@gmail.com>
	<20101204154752.GA21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20101204154752.GA21862@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Need --divide flag for assembly of startup.S on some platforms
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
X-List-Received-Date: Sat, 04 Dec 2010 16:20:44 -0000

On Sat, Dec 04, 2010 at 03:47:53PM +0000, Colin Watson wrote:
> So, is it better to require binutils 2.17, or to accept the maintenance
> burden of avoiding the / operator in i386 assembly?  My instinct remains
> the latter, I think - I have no idea what version of binutils is in
> place on our various supported platforms, and I'm not even sure how to
> go about finding out, so raising it is a bit scary for me.  I'm used to
> platforms that stay pretty current on the GNU toolchain, but I know not
> all platforms are like that.

I've committed a change switching to >> following discussion on IRC
(summary: I grepped all our .S files and this was the only occurrence of
a division operator).

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

