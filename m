Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTZyO-0008Nz-2I
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 04:50:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTZyL-0008MM-US
	for grub-devel@gnu.org; Mon, 25 Feb 2008 04:50:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTZyI-0008In-B2
	for grub-devel@gnu.org; Mon, 25 Feb 2008 04:50:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTZyI-0008IW-5Z
	for grub-devel@gnu.org; Mon, 25 Feb 2008 04:50:06 -0500
Received: from mail.prosoft.sk ([217.75.75.68] helo=mail2.prosoft.sk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <Matthew@centrum.sk>) id 1JTZyH-0007RV-BT
	for grub-devel@gnu.org; Mon, 25 Feb 2008 04:50:05 -0500
Received: (qmail 29252 invoked by uid 89); 25 Feb 2008 09:50:01 -0000
Received: from pd1.ntdomain.prosoft.sk (HELO ?192.168.0.192?)
	(martin.fabus@prosoft.sk@192.168.0.192)
	by mail.prosoft.sk with ESMTPA; 25 Feb 2008 09:50:01 -0000
Message-ID: <47C28F57.9080101@centrum.sk>
Date: Mon, 25 Feb 2008 10:50:15 +0100
From: Matthew <Matthew@centrum.sk>
User-Agent: Thunderbird 2.0.0.6 (X11/20071022)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <47B9545C.1010009@centrum.sk> <1203339130.11754.3.camel@dv>
In-Reply-To: <1203339130.11754.3.camel@dv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub 2 and booting xen dom0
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
X-List-Received-Date: Mon, 25 Feb 2008 09:50:10 -0000


Pavel Roskin wrote:
> "kernel" is "multiboot" in GRUB 2, not "linux", but "module" is still
> "module".  Also, you may want to try uncompressed images and modules.
>   
The multiboot hint was very usefull, thanks...
But strange undeterministic things happen now... :(

snippet from my grub.cfg:

menuentry "xen" {
        multiboot /boot/xen-3.0.gz dom0_mem=512M
        module /boot/vmlinuz-2.6.22-14-xen root=/dev/mapper/mainVG-rootLV ro
        module /boot/initrd.img-2.6.22-14-xen
}


when I try to boot this directly, it says:
    "error: you need to load multiboot kernel first"

When I type manually (go to the grub command line after bios boot)
    multiboot /boot/xen-3.0.gz dom0_mem=512M
       it loads the xen and complains about not having any xenlinux 
kernel specified

When I type:
    multiboot /boot/xen-3.0.gz dom0_mem=512M
    module /boot/vmlinuz-2.6.22-14-xen
       It starts booting, but complains about the root device (which is 
obvious)

But when I type:
    multiboot /boot/xen-3.0.gz dom0_mem=512M
    module /boot/vmlinuz-2.6.22-14-xen root=/dev/mapper/mainVG-rootLV ro
       It starts booting but sometimes the error message is same as 
previous one (like there is no root option), sometimes there is wierd 
characters in root=....
       It looks like grub is not passing the arguments after file in 
module command correctly to the kernel. (But take it just as my guess)


Has anybody some hints what to do/try next?


Martin


