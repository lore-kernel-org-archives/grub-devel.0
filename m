Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYV24-0006VN-8u
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2010 22:15:40 -0400
Received: from [140.186.70.92] (port=46509 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYV21-0006V5-GX
	for grub-devel@gnu.org; Mon, 12 Jul 2010 22:15:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYV20-0004Xk-9W
	for grub-devel@gnu.org; Mon, 12 Jul 2010 22:15:37 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:52651)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYV20-0004Xa-5P
	for grub-devel@gnu.org; Mon, 12 Jul 2010 22:15:36 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYV1x-0003G1-Kg
	for grub-devel@gnu.org; Tue, 13 Jul 2010 02:15:35 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OYV1s-0000gz-00; Tue, 13 Jul 2010 03:15:28 +0100
Date: Tue, 13 Jul 2010 03:15:28 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100713021528.GP21862@riva.ucam.org>
References: <20100713011353.GA1088@riva.ucam.org>
	<868802.35222.qm@web57411.mail.re1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <868802.35222.qm@web57411.mail.re1.yahoo.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: configure --help message for grub-emu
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
X-List-Received-Date: Tue, 13 Jul 2010 02:15:38 -0000

On Mon, Jul 12, 2010 at 06:59:10PM -0700, Jason Butler wrote:
> I want to alter the configure script so the --help prints the
> instructions for building grub-emu. I saw it was asked a couple times
> in #grub where to get it. I think this means altering the configure.ac
> file but some open source projects generate configure.ac from a
> script.

This is rare; configure.ac is normally a source file.

> Is configure.ac the correct file to alter?

Yes.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

