Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HEpsy-0002l4-DF
	for mharc-grub-devel@gnu.org; Wed, 07 Feb 2007 11:43:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HEpsw-0002ks-8t
	for grub-devel@gnu.org; Wed, 07 Feb 2007 11:43:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HEpst-0002kg-N4
	for grub-devel@gnu.org; Wed, 07 Feb 2007 11:43:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HEpst-0002kd-GC
	for grub-devel@gnu.org; Wed, 07 Feb 2007 11:43:03 -0500
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1HEpss-0003Gr-S1
	for grub-devel@gnu.org; Wed, 07 Feb 2007 11:43:03 -0500
Received: (qmail 18723 invoked from network); 7 Feb 2007 17:42:59 +0100
Received: from unknown (HELO ?192.168.0.139?) (88.117.5.209)
	by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	7 Feb 2007 17:42:59 +0100
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <200702071300.35694.mark@nperfection.com>
References: <20070206170519.CAFB44A5E15@mail.nperfection.com>
	<200702071300.35694.mark@nperfection.com>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <91450382-4883-4B78-98AE-317833D8C4C4@it-loops.com>
Content-Transfer-Encoding: 7bit
From: Michael Guntsche <mike@it-loops.com>
Date: Wed, 7 Feb 2007 17:42:55 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
X-detected-kernel: Linux 2.4-2.6
Subject: Re: grub on lvm2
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
X-List-Received-Date: Wed, 07 Feb 2007 16:43:06 -0000


On Feb 7, 2007, at 2:00 PM, Mark Hannessen wrote:

>
> ok I now made it look like this:
>
> menuentry "My Linux Kernel on (lvm2_core-boot)" {
>     set root=(lvm2_core_boot)
>     linux (lvm2_core_boot)/boot/vmlinuz root=/dev/ram
>     initrd (lvm2_core_boot)/boot/initrd
> }
>

My config with lvm looks pretty similar but I am using an initramfs  
image and its looking like this

menuentry "Debian GNU/Linux, linux 2.6.20" {
   set root=(fatoftheland-main)
   linux /boot/vmlinuz-2.6.20 root=/dev/mapper/fatoftheland-main ro
   initrd  /boot/initrd.img-2.6.20
}


> this I used for my core.img
>
> grub-mkimage -d /boot/grub -v -o /boot/grub/core.img ls ext2 gpt pc  
> linux
> _linux boot chain configfile fshelp help lvm
>

As far as I remember (it has been a long time since I last created  
the core.img file) the order is important. Try

grub-mkimage -o /boot/grub/core.img pc lvm ext2 _chain

> and this is the most far I got:
>
> grub-setup -d /boot/grub -v -r '(lvm2_core-boot)' -m /boot/grub/ 
> device.map '(lvm2_core-boot)'
>

Use the real disk here and not the lvm VG.

grub-setup -r '(fatoftheland-main)' '(hd0)'.


This works for me.

Kind regards,
Michael






