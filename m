Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhuZW-0006nL-IX
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2010 19:48:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhuZU-0006mv-QH
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:48:48 -0500
Received: from [140.186.70.92] (port=41496 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhuZT-0006mI-2f
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:48:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NhuZS-0005XD-Fc
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:48:47 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:59792)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NhuZS-0005X1-B6
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:48:46 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NhuZP-00010y-S3
	for grub-devel@gnu.org; Thu, 18 Feb 2010 00:48:44 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NhuZN-00010N-00; Thu, 18 Feb 2010 00:48:41 +0000
Date: Thu, 18 Feb 2010 00:48:41 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100218004840.GC4409@riva.ucam.org>
References: <4B61C481.2050203@auby.no>
	<cone.1266453436.416380.3486.1000@toolshiner.phx1.kidfixit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cone.1266453436.416380.3486.1000@toolshiner.phx1.kidfixit.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Serial and graphical console at the same time
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2010 00:48:49 -0000

On Wed, Feb 17, 2010 at 05:37:16PM -0700, Joey Korkames wrote:
> Christian Auby writes:
>> How would I go about setting up grub2 with both serial console and
>> graphical console?
>
> You can't run simultaneous consoles with a stock grub2 build.
> The experimental branch does support it though:
> http://robertmh.wordpress.com/2009/12/25/multiple-grub-terminals/#comment-520

The relevant code was merged into trunk on 2010-01-09.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


