Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ORLGT-0001sU-NG
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2010 04:24:57 -0400
Received: from [140.186.70.92] (port=42576 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ORLGP-0001qd-Vj
	for grub-devel@gnu.org; Wed, 23 Jun 2010 04:24:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ORLG5-0005ok-C5
	for grub-devel@gnu.org; Wed, 23 Jun 2010 04:24:53 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:60080)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ORLG5-0005oY-7v
	for grub-devel@gnu.org; Wed, 23 Jun 2010 04:24:33 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1ORLG3-0004Xj-5X
	for grub-devel@gnu.org; Wed, 23 Jun 2010 08:24:31 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1ORLG2-00077F-00; Wed, 23 Jun 2010 09:24:30 +0100
Date: Wed, 23 Jun 2010 09:24:30 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100623082430.GE21862@riva.ucam.org>
References: <alpine.GSO.2.00.1006211921040.318951@oretfbsg.ybpny>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.GSO.2.00.1006211921040.318951@oretfbsg.ybpny>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Bug in multiboot_mbi2.c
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
X-List-Received-Date: Wed, 23 Jun 2010 08:24:56 -0000

On Mon, Jun 21, 2010 at 07:22:00PM -0700, Seth Goldberg wrote:
>   The code that constructs the framebuffer info has a nasty bug where the 
> field position and mask size for red are set to the GREEN values:
>
>       tag->common.framebuffer_type = MULTIBOOT_FRAMEBUFFER_TYPE_RGB;
>       tag->common.framebuffer_type = MULTIBOOT_FRAMEBUFFER_TYPE_RGB;
> -->   tag->framebuffer_red_field_position = mode_info.green_field_pos;
> -->   tag->framebuffer_red_mask_size = mode_info.green_mask_size;
>       tag->framebuffer_green_field_position = mode_info.green_field_pos;
>       tag->framebuffer_green_mask_size = mode_info.green_mask_size;
>       tag->framebuffer_blue_field_position = mode_info.blue_field_pos;
>       tag->framebuffer_blue_mask_size = mode_info.blue_mask_size;

Fixed, thanks (as well as the redundant assignment you mentioned in a
follow-up).  I fixed the same bug in loader/i386/multiboot_mbi.c too.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

