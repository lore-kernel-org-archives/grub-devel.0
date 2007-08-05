Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IHcrN-0008Io-H3
	for mharc-grub-devel@gnu.org; Sun, 05 Aug 2007 05:57:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IHcrL-0008Eh-Lq
	for grub-devel@gnu.org; Sun, 05 Aug 2007 05:57:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IHcrJ-000892-Fv
	for grub-devel@gnu.org; Sun, 05 Aug 2007 05:57:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IHcrJ-00088j-AZ
	for grub-devel@gnu.org; Sun, 05 Aug 2007 05:57:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IHcrH-0007JK-A6
	for grub-devel@gnu.org; Sun, 05 Aug 2007 05:57:11 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IHcr5-0003P8-Dl
	for grub-devel@gnu.org; Sun, 05 Aug 2007 11:56:59 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IHcuV-0006jp-H2
	for grub-devel@gnu.org; Sun, 05 Aug 2007 12:00:31 +0200
Date: Sun, 5 Aug 2007 12:00:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070805100031.GB25768@aragorn>
References: <D2366BA2D3A049EBBAA1F1BAC17891E6@MediaDator>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <D2366BA2D3A049EBBAA1F1BAC17891E6@MediaDator>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: grub-setup Segmentation fault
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
X-List-Received-Date: Sun, 05 Aug 2007 09:57:15 -0000

On Sat, Aug 04, 2007 at 08:13:21PM +0200, Magnus Granberg wrote:
> >>    boot_file=<value optimized out>, core_file=0x805cb2a "core.img", 
> >> root=0x8067050 "vg-boot", dest=0x0, must_embed=1)
> >>    at util/i386/pc/grub-setup.c:223
> >> #2  0x0804a0bc in main (argc=Cannot access memory at address 0xb
> >> ) at util/i386/pc/grub-setup.c:733
> >> (gdb)
> >
> >Could you try the attached patch?
> >
> >-- 
> >Robert Millan
> >
> It did't fix the Segmentation fault :(

It wasn't supposed to.  Did you see what the patch is doing?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


