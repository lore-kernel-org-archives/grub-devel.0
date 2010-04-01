Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxSEb-0007Ft-5B
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 17:47:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxSEZ-0007E3-12
	for grub-devel@gnu.org; Thu, 01 Apr 2010 17:47:27 -0400
Received: from [140.186.70.92] (port=35169 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxSEX-0007Cm-Md
	for grub-devel@gnu.org; Thu, 01 Apr 2010 17:47:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <donahue95@comcast.net>) id 1NxSEV-0002qy-I3
	for grub-devel@gnu.org; Thu, 01 Apr 2010 17:47:25 -0400
Received: from qmta08.westchester.pa.mail.comcast.net ([76.96.62.80]:60187)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <donahue95@comcast.net>) id 1NxSEU-0002qs-Uv
	for grub-devel@gnu.org; Thu, 01 Apr 2010 17:47:23 -0400
Received: from omta04.westchester.pa.mail.comcast.net ([76.96.62.35])
	by qmta08.westchester.pa.mail.comcast.net with comcast
	id 0BjJ1e0050ldTLk58MnPlh; Thu, 01 Apr 2010 21:47:23 +0000
Received: from [192.168.0.4] ([69.242.201.158])
	by omta04.westchester.pa.mail.comcast.net with comcast
	id 0MnP1e0023RZVhR3QMnPq7; Thu, 01 Apr 2010 21:47:23 +0000
From: Drake Donahue <donahue95@comcast.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <105802505211081@192.168.2.69>
References: <1270150090.5654.3.camel@oddman.donahues.us.>
	<105802505211081@192.168.2.69>
Content-Type: text/plain
Date: Thu, 01 Apr 2010 17:47:21 -0400
Message-Id: <1270158441.5744.1.camel@oddman.donahues.us.>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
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
X-List-Received-Date: Thu, 01 Apr 2010 21:47:27 -0000

On Thu, 2010-04-01 at 22:43 +0200, Thomas Schmitt wrote:
> Hi,
> 
> Drake Donahue wrote:
> > Attached is a script I use to make a legacy grub booting cd that
> > provides an alternate way to boot the system it was built on. 
> > [...]
> > mkisofs -R -b boot/grub/stage2_eltorito -no-emul-boot -boot-load-size 4
> > -boot-info-table -o grub.iso iso
> 
> This resembles a reply of Joerg Schilling to the
> example given by Robert Millan. Joerg wrote
> January 10 on cdwrite@other.debian.org mailing
> list:
> >>   mkisofs -V "$volid" -o xxx.iso -R -b boot/grub/stage2_eltorito
> >> -no-emul-boot -boot-load-size 4 -boot-info-table somedir
> 
> Is that GRUB2 or GRUB-Legacy ?
> (I'd like to support both. But GRUB2 is of
>  course first goal.)
> 
> Well, i see the same options as with ISOLINUX.
> So this gesture should already be possible
> by xorriso:
>   xorriso -as mkisofs ...above.options...
> 
> Is there by chance a resulting image available
> which i could test and examine ?
> (The smaller the better. Booting up to a GRUB
>  menu would suffice.)
> 
> 
run the script it generates the image, presuming on a linux system
> Have a nice day :)
> 
> Thomas
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



