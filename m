Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PYnoP-0001sz-VR
	for mharc-grub-devel@gnu.org; Fri, 31 Dec 2010 17:51:05 -0500
Received: from [140.186.70.92] (port=57299 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PYnoN-0001sc-Ez
	for grub-devel@gnu.org; Fri, 31 Dec 2010 17:51:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PYnoM-0007wc-Aq
	for grub-devel@gnu.org; Fri, 31 Dec 2010 17:51:03 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:60976)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PYnoM-0007vm-60
	for grub-devel@gnu.org; Fri, 31 Dec 2010 17:51:02 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1PYnoI-0008Fm-Vn; Fri, 31 Dec 2010 22:50:59 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1PYnoH-0005x7-KT; Fri, 31 Dec 2010 22:50:57 +0000
Date: Fri, 31 Dec 2010 22:50:57 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101231225056.GE21862@riva.ucam.org>
References: <20101223092315.15724.12376.reportbug@localhost.localdomain>
	<20101223115616.GF12396@riva.ucam.org> <4D15E94B.8040700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4D15E94B.8040700@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 607867@bugs.debian.org, Ian Campbell <ijc@hellion.org.uk>
Subject: Re: Bug#607867: grub-common: shouty "XEN" in menu items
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
X-List-Received-Date: Fri, 31 Dec 2010 22:51:04 -0000

On Sat, Dec 25, 2010 at 01:53:31PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 12/23/2010 12:56 PM, Colin Watson wrote:
> > On Thu, Dec 23, 2010 at 09:23:15AM +0000, Ian Campbell wrote:
> >> update-grub currently produces menu items like:
> >> 	'Debian GNU/Linux, with Linux 2.6.32-5-xen-amd64 and XEN 4.0-amd64'
> >>
> >> There is no reason to capitalise Xen in that way and IMHO it looks strange.
> >>
> >> The attached patch switches to:
> >> 	'Debian GNU/Linux, with Xen 4.0-amd64 and Linux 2.6.32-5-xen-amd64'
> >>
> >> I moved Xen first since I think it makes it clearer that a given menu item
> >> launches Xen, which is useful information to put up front. Also I found that
> >> with the long Linux version numbers Debian uses the Xen was very nearly off the
> >> edge of the screen.
> >
> > Makes sense to me.  Vladimir, you wrote this script - do you agree?
> 
> Ok with me. You can change it in trunk.

Thanks.  Ian, I've applied both your patches to trunk (extending your
ChangeLog entry to cover the second as well); they'll be in the next
snapshot.

2010-12-31  Ian Campbell <ijc@hellion.org.uk>

	* util/grub.d/20_linux_xen.in (linux_entry): Correctly capitalize
	Xen and reorder menu item wording to make it clearer that this entry
	will launch Xen.  Print separate messages when loading Xen and
	Linux.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

