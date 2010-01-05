Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NS7Hq-0001N0-CZ
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2010 06:09:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NS7Hk-0001HP-Fe
	for grub-devel@gnu.org; Tue, 05 Jan 2010 06:09:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NS7Hc-000173-GF
	for grub-devel@gnu.org; Tue, 05 Jan 2010 06:09:09 -0500
Received: from [199.232.76.173] (port=54018 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NS7Hc-00016c-8b
	for grub-devel@gnu.org; Tue, 05 Jan 2010 06:09:04 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:33327)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NS7Hb-0006xA-MY
	for grub-devel@gnu.org; Tue, 05 Jan 2010 06:09:03 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NS7HX-00087D-MR
	for grub-devel@gnu.org; Tue, 05 Jan 2010 11:09:00 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NS7HT-0004jh-00; Tue, 05 Jan 2010 11:08:55 +0000
Date: Tue, 5 Jan 2010 11:08:55 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100105110855.GD5847@riva.ucam.org>
References: <4B295EF3.6050401@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B295EF3.6050401@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Problems with grub-reboot/savedefault/default=saved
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
X-List-Received-Date: Tue, 05 Jan 2010 11:09:13 -0000

On Wed, Dec 16, 2009 at 02:28:03PM -0800, Jordan Uggla wrote:
> 1: grub-reboot doesn't restore the default after rebooting, making it 
> effectively equivalent to grub-set-default. This is because the 
> savedefault functionality currently saves the entry you boot from as the 
> new default even when grub-reboot is used. Because of problem #2 there is 
> no way ( outside manually editing the grub.cfg ) to use grub-reboot without 
> savedefault functionality also enabled ( and thus no configuration where grub-reboot isn't broken ). I've added a patch for this to 
> the bug report @ http://savannah.gnu.org/bugs/?28161 and as the first patch 
> attached to this email.

Applied with a slight tweak, thanks.

> 2: Setting GRUB_DEFAULT=saved in /etc/default/grub also enables savedefault 
> functionality. There are many people who would want to use grub-reboot and 
> grub-set-default without savedefault. The second patch adds a separate 
> variable, GRUB_SAVEDEFAULT, for enabling savedefault.

How would this interact with setting GRUB_DEFAULT to something other
than "saved", and doesn't 00_header.in also need to be changed to
actually use the saved entry (it won't be used unless you have
GRUB_DEFAULT=saved)?

In my mind, GRUB_DEFAULT was overloaded for this for a good reason; but
perhaps I'm simply not understanding what you mean, so would you mind
explaining further how you'd like to see the whole thing laid out?

> 3: Savedefault functionality currently adds two lines ( one setting a 
> variable, the other saving it ) to every menu entry and with my patch for 
> fixing grub-reboot, an if statement as well. This clutters the menu entries 
> and makes it hard to write and maintain custom menu entries with 
> savedefault. The third patch moves this to a function "savedefault" defined 
> in 00_header so entries just have to have "savedefault", like in grub 
> legacy. And if the implementation of savedefault needs to change, custom 
> menu entries will still work unmodified.

Makes sense. Applied.

> 4: Even with the first grub-reboot fix the default is still not restored 
> when grubenv is not writable ( /boot on lvm for example ). Since 
> grub-reboot can't work without a writable grubenv it's at least safer to 
> boot into the "real" default instead of the "temporary" default. The 
> fourth patch sets default=$prev_saved_default if save_env fails. 
> Grub-reboot ( the utility ) should also complain when grubenv isn't 
> writable by grub. What is the best way to determine that grubenv likely is 
> or isn't writable by grub?

I don't understand why /boot on LVM should mean that grubenv is not
writable. The point of grubenv is to be a short chunk of contiguous
reserved disk space which can be written by GRUB without needing any
special filesystem intelligence. Surely LVM doesn't split up those 1024
bytes into different physical extents?

> 5: Since grub2 uses menu entry titles for savedefault instead of numbers, 
> the default kernel booted won't be changed when the user installs a new 
> kernel. Using titles instead of numbers is good, but an unfortunate 
> consequence that users may not realize ( and was not true with savedefault 
> in grub-legacy ) is that if users set GRUB_SAVEDEFAULT=true they will never 
> actually boot any updated kernels unless they select them manually at the 
> grub menu. This could lead to not getting security updates for the kernel, 
> and with major upgrades could cause serious problems when the old kernel 
> doesn't work with newer userland components like Xorg. I can't think of a 
> good way to solve this problem.

IIRC GRUB Legacy (or at least Debian's update-grub, once upon a time)
handled this by having a special "default" entry at the top of the Linux
kernel list. Would it be worth introducing this to grub-mkconfig?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


