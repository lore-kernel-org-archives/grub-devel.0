Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVw0y-0000jQ-MN
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 17:51:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVw0x-0000j2-Q3
	for grub-devel@gnu.org; Sat, 07 Feb 2009 17:51:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVw0x-0000ie-G9
	for grub-devel@gnu.org; Sat, 07 Feb 2009 17:51:07 -0500
Received: from [199.232.76.173] (port=36772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVw0x-0000iT-9J
	for grub-devel@gnu.org; Sat, 07 Feb 2009 17:51:07 -0500
Received: from aybabtu.com ([69.60.117.155]:59672)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVw0w-0005xh-On
	for grub-devel@gnu.org; Sat, 07 Feb 2009 17:51:06 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVvvk-0006Ln-1n
	for grub-devel@gnu.org; Sat, 07 Feb 2009 23:45:44 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVw0Q-0002VZ-OC
	for grub-devel@gnu.org; Sat, 07 Feb 2009 23:50:34 +0100
Date: Sat, 7 Feb 2009 23:50:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207225034.GT6343@thorin>
References: <498A05F3.9080605@earthlink.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <498A05F3.9080605@earthlink.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Keyboards
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 07 Feb 2009 22:51:08 -0000

On Wed, Feb 04, 2009 at 04:17:39PM -0500, BandiPat wrote:
> /boot/vmlinuz-2.6.28.3 and should be booted as default. So after copying 
> a new kernel to but I'll have to update my grub.cfg, too. Or is it 
> posible to specify some "default settings" in that way:
> 
> set root=(hd0,2)
>         linux   (hd0,2)/boot/vmlinuz-2.6.*.* root=/dev/sda2 ro 
> splash=silent vga=794
> }
> Which would list all vmlinuz-2.6.*.* kernels as menuentry and 
> automatically set the highest version number as default. This would be 
> cool :-D

The idea about letting grub-mkconfig do such things is that since it has
access to a complete Unixy environment, it can be smarter than what GRUB
would do.  Also, this design allows GRUB to be smaller/faster that it
would be if we had to do everything at every boot.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


