Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IKEX5-0001ij-Cx
	for mharc-grub-devel@gnu.org; Sun, 12 Aug 2007 10:35:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IKEX4-0001ie-NG
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:35:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IKEX2-0001iR-CZ
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:35:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IKEX2-0001iO-6s
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:35:04 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IKEX1-0002I6-Tb
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:35:04 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IKEWv-0004u4-My
	for grub-devel@gnu.org; Sun, 12 Aug 2007 16:34:58 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IKEas-0000bE-B2
	for grub-devel@gnu.org; Sun, 12 Aug 2007 16:39:02 +0200
Date: Sun, 12 Aug 2007 16:39:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070812143902.GA2260@aragorn>
References: <7227F365611042D89420B88A6CA2B980@MediaDator>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7227F365611042D89420B88A6CA2B980@MediaDator>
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
X-List-Received-Date: Sun, 12 Aug 2007 14:35:06 -0000

On Wed, Aug 08, 2007 at 05:08:18AM +0200, Magnus Granberg wrote:
> >Sounds like I made the wrong guess, then.  You need to figure out where's
> >that null pointer coming from.  Doesn't seem to be root_dev..
> 
> #1  0x08049385 in setup (prefix=0x80670b0 "(md0)(vg-boot)/grub",
> dir=0x8067008 "/boot/grub",
>    boot_file=<value optimized out>, core_file=0x805cb2a "core.img",
> root=0x8067050 "vg-boot", dest=0x0, must_embed=1)
>    at util/i386/pc/grub-setup.c:223
> 
> Has somthing to do with dest=0x0 ?

Yes, that null pointer looks suspicious.  I'm not very familiar with the
RAID/LVM stuff though.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


