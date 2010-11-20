Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PJoqx-0003sa-61
	for mharc-grub-devel@gnu.org; Sat, 20 Nov 2010 09:55:47 -0500
Received: from [140.186.70.92] (port=55466 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PJoqv-0003sT-Dy
	for grub-devel@gnu.org; Sat, 20 Nov 2010 09:55:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PJoqu-0006wk-99
	for grub-devel@gnu.org; Sat, 20 Nov 2010 09:55:45 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:34075)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PJoqu-0006wD-4e
	for grub-devel@gnu.org; Sat, 20 Nov 2010 09:55:44 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PJoqr-0004Dp-RL
	for grub-devel@gnu.org; Sat, 20 Nov 2010 14:55:41 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PJoqr-0007wk-00; Sat, 20 Nov 2010 14:55:41 +0000
Date: Sat, 20 Nov 2010 14:55:41 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101120145541.GV21862@riva.ucam.org>
References: <BAY158-ds1038EAA760EA78F8870F2FBE3A0@phx.gbl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <BAY158-ds1038EAA760EA78F8870F2FBE3A0@phx.gbl>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Public editable grub2 theming manual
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
X-List-Received-Date: Sat, 20 Nov 2010 14:55:46 -0000

On Fri, Nov 19, 2010 at 03:07:59PM -0000, Matt Sturgeon wrote:
>    I have decided to fork [1]Colin D. Bennett*s  [2]unmaintained manual on
>    creating themes for Grub2's gfxmenu module. it is available to view and
>    edit via Google Docs [3]here. I highly recommend merging this into the
>    Grub2 manual.

Colin's manual was merged into the GRUB Texinfo documentation some time
ago (under "Theme file format").  Rather than forking it yet again,
could you please send patches against docs/grub.texi for improvements
you feel should be made?

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

