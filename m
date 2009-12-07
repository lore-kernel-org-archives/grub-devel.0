Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHahp-0004kz-JT
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 05:20:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHahm-0004km-Mi
	for grub-devel@gnu.org; Mon, 07 Dec 2009 05:20:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHahh-0004jp-9x
	for grub-devel@gnu.org; Mon, 07 Dec 2009 05:20:33 -0500
Received: from [199.232.76.173] (port=46613 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHahh-0004jW-46
	for grub-devel@gnu.org; Mon, 07 Dec 2009 05:20:29 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:50084)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHahg-0004uo-Or
	for grub-devel@gnu.org; Mon, 07 Dec 2009 05:20:28 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHahd-0000he-FF
	for grub-devel@gnu.org; Mon, 07 Dec 2009 10:20:27 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NHahU-0004oj-00; Mon, 07 Dec 2009 10:20:16 +0000
Date: Mon, 7 Dec 2009 10:20:16 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20091207102016.GW6439@riva.ucam.org>
References: <20091206.012146.124293458.davem@davemloft.net>
	<20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091206.172252.144134315.davem@davemloft.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Broken common.rmk change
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
X-List-Received-Date: Mon, 07 Dec 2009 10:20:35 -0000

On Sun, Dec 06, 2009 at 05:22:52PM -0800, David Miller wrote:
> From: Robert Millan <rmh@aybabtu.com>
> Date: Sun, 6 Dec 2009 14:10:26 +0100
> 
> > grub-mkconfig generates a grub.cfg that relies on UUIDs instead
> > of hardcoding, etc.
> 
> Well, for one thing I don't use initrd's for my Linux kernels,
> therefore specifying root devices via UUIDs isn't going to work.

Then don't use that feature of grub-mkconfig (i.e. set
GRUB_DISABLE_LINUX_UUID=false in /etc/default/grub). That's independent
of device.map handling, though.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


