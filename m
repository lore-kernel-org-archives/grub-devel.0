Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqQcs-00021f-IZ
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 09:11:46 -0400
Received: from [140.186.70.92] (port=60343 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqQcm-0001w3-BN
	for grub-devel@gnu.org; Tue, 31 Aug 2010 09:11:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqQch-0004uC-1c
	for grub-devel@gnu.org; Tue, 31 Aug 2010 09:11:40 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:40700)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqQcg-0004tm-Ta
	for grub-devel@gnu.org; Tue, 31 Aug 2010 09:11:35 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqQcf-0005tB-FD
	for grub-devel@gnu.org; Tue, 31 Aug 2010 13:11:33 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OqQcc-0000dZ-00; Tue, 31 Aug 2010 14:11:30 +0100
Date: Tue, 31 Aug 2010 14:11:30 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100831131121.GZ21862@riva.ucam.org>
References: <20100831105840.GW21862@riva.ucam.org>
	<95379881410026@192.168.2.69>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <95379881410026@192.168.2.69>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Detect other software using embedding area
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
X-List-Received-Date: Tue, 31 Aug 2010 13:11:45 -0000

On Tue, Aug 31, 2010 at 02:54:58PM +0200, Thomas Schmitt wrote:
> Colin Watson wrote:
> >  but grub-devel is not a filesystem development list and there's
> >  only so much we can fix).
> 
> Maybe one should use external boot media of
> which GRUB can claim complete ownership.

Most people want their system to be able to boot using the hard disk
alone.  Obviously experts can set up something different, but it would
be pretty hopeless to say that you need a writable CD or USB stick to
boot your newly installed GNU/Linux system.

Obviously feel free to look into this separately, but I would ask that
you please start a new thread if you wish to do so as it does not really
solve the problem at hand, which is a real problem for many of our
users.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

