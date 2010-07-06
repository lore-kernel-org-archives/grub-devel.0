Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWBrg-0000BB-4e
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 13:23:24 -0400
Received: from [140.186.70.92] (port=41141 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWBrd-0000AZ-PP
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:23:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OWBrc-0001SX-P2
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:23:21 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:49912)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OWBrc-0001SO-JZ
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:23:20 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OWBrb-0007KZ-Nh
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:23:19 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OWBrb-0000P1-00; Tue, 06 Jul 2010 18:23:19 +0100
Date: Tue, 6 Jul 2010 18:23:19 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100706172318.GQ21862@riva.ucam.org>
References: <1277025716.4952.4.camel@pracovna> <4C28D186.5040406@gmail.com>
	<1278349907.4721.18.camel@pracovna> <4C3271CD.2010205@gmail.com>
	<1278436488.4618.54.camel@pracovna>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1278436488.4618.54.camel@pracovna>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Patch] Simple USB hub support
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
X-List-Received-Date: Tue, 06 Jul 2010 17:23:22 -0000

On Tue, Jul 06, 2010 at 07:14:47PM +0200, Aleš Nesrsta wrote:
> Vladimir 'φ-coder/phcoder' Serbinenko píše v Út 06. 07. 2010 v 01:59
> +0200:
> > Apparently your commit has gone wrong. The only change it did was to
> > include time.h. Could you recommit?
> 
> Hmmm, I pulled current revision 2528 and it looks like changes are
> included...?

BVK Chaitanya had to restore the #include <grub/time.h> change this
morning, because Vladimir's revert broke the trunk build.  That was the
smallest change that fixed it.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

