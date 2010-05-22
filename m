Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFl73-00006z-MB
	for mharc-grub-devel@gnu.org; Sat, 22 May 2010 05:35:21 -0400
Received: from [140.186.70.92] (port=51868 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFl6z-00004t-Jd
	for grub-devel@gnu.org; Sat, 22 May 2010 05:35:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OFl6w-0002sy-3I
	for grub-devel@gnu.org; Sat, 22 May 2010 05:35:17 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:35949)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OFl6v-0002sb-UJ
	for grub-devel@gnu.org; Sat, 22 May 2010 05:35:14 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OFl6u-0004XS-38
	for grub-devel@gnu.org; Sat, 22 May 2010 09:35:12 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OFl6s-0008QG-00; Sat, 22 May 2010 10:35:10 +0100
Date: Sat, 22 May 2010 10:35:10 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100522093509.GG21862@riva.ucam.org>
References: <1268605383.2839.26.camel@homenes1> <4BB657BB.60801@gmail.com>
	<1270669741.2732.129.camel@homenes1> <4BBCED68.3080900@gmail.com>
	<1270762038.2730.37.camel@homenes1> <4BC892C3.3090507@gmail.com>
	<1271794445.4221.93.camel@pracovna>
	<1274485618.18038.56.camel@pracovna>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1274485618.18038.56.camel@pracovna>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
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
X-List-Received-Date: Sat, 22 May 2010 09:35:18 -0000

On Sat, May 22, 2010 at 01:46:57AM +0200, Aleš Nesrsta wrote:
> I cannot get actual bzr code because of this error:
> $ bzr get http://bzr.savannah.gnu.org/r/grub
> bzr: ERROR: Not a branch:
> "http://bzr.savannah.gnu.org/r/grub/.bzr/branch/".

  bzr get http://bzr.savannah.gnu.org/r/grub/trunk/grub

Unfortunately there's no way for us to change the incorrect instructions
on Savannah. :-(

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

