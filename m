Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JR7OG-0000bI-Gc
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2008 09:54:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JR7OE-0000as-0W
	for grub-devel@gnu.org; Mon, 18 Feb 2008 09:54:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JR7OA-0000aU-9C
	for grub-devel@gnu.org; Mon, 18 Feb 2008 09:54:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JR7OA-0000aR-6g
	for grub-devel@gnu.org; Mon, 18 Feb 2008 09:54:38 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JR7O9-00015H-Oa
	for grub-devel@gnu.org; Mon, 18 Feb 2008 09:54:37 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JR7O5-0005Rn-1P
	for grub-devel@gnu.org; Mon, 18 Feb 2008 15:54:36 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JR7M9-0002qW-Ru
	for grub-devel@gnu.org; Mon, 18 Feb 2008 15:52:33 +0100
Date: Mon, 18 Feb 2008 15:52:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080218145233.GB10877@thorin>
References: <47B9545C.1010009@centrum.sk> <1203339130.11754.3.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1203339130.11754.3.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Mon, 18 Feb 2008 14:54:42 -0000

On Mon, Feb 18, 2008 at 07:52:10AM -0500, Pavel Roskin wrote:
> On Mon, 2008-02-18 at 10:48 +0100, Matthew wrote:
> 
> > The xen docs instruct to use:
> > 
> > title Xen 3.0 / XenLinux 2.6
> > 	kernel /boot/xen-3.0.gz dom0_mem=262144
> > 	module /boot/vmlinuz-2.6-xen0 root=/dev/sda4 ro console=tty0
> > 	module /boot/my_initrd.gz
> > 
> > 
> > for specifying the xenLinux kernel and initrd. For kernel we have the
> > linux command in grub2, but what (or how) to use insted of the module
> > (of course, with the former meaning as in grub legacy).
> 
> "kernel" is "multiboot" in GRUB 2, not "linux",

Well, it can even be "linux"!  Too bad "kernel" in GRUB Legacy meant so
many things ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


