Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLysx-0004Ky-19
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 09:30:31 -0400
Received: from [140.186.70.92] (port=39055 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLysl-0003pw-OR
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:30:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OLykX-0003gW-EB
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:21:54 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:57265)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OLykX-0003ds-9J
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:21:49 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OLykV-0001CI-Ib
	for grub-devel@gnu.org; Tue, 08 Jun 2010 13:21:47 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OLykU-0007qV-00; Tue, 08 Jun 2010 14:21:46 +0100
Date: Tue, 8 Jun 2010 14:21:46 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100608132145.GQ21862@riva.ucam.org>
References: <20100518163328.13011.58043.reportbug@localhost>
	<20100608094826.GA23950@riva.ucam.org>
	<AANLkTilDzjBc3HYZ-Pv8sSUkamrg6j67GuDkMx9ambyy@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTilDzjBc3HYZ-Pv8sSUkamrg6j67GuDkMx9ambyy@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: 915resolution doesn't work with 945GME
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
X-List-Received-Date: Tue, 08 Jun 2010 13:30:27 -0000

On Tue, Jun 08, 2010 at 06:09:33PM +0530, BVK Chaitanya wrote:
> Where is this 915resolution.c file located exactly?  I can't seem to
> find it in mainline :-(

It's in grub-extras.

  http://bzr.sv.nongnu.org/r/grub-extras/915resolution/
  sftp://bzr.sv.nongnu.org/srv/bzr/grub-extras/915resolution/

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

