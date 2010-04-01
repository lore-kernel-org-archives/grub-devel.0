Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxRFL-0006bk-3a
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 16:44:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxRFJ-0006bR-5W
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:44:09 -0400
Received: from [140.186.70.92] (port=38908 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxRFG-0006as-Lv
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:44:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1NxRFD-0006XJ-JK
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:44:04 -0400
Received: from mail.gmx.net ([213.165.64.20]:56668)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1NxRFD-0006Ww-4P
	for grub-devel@gnu.org; Thu, 01 Apr 2010 16:44:03 -0400
Received: (qmail invoked by alias); 01 Apr 2010 20:44:00 -0000
Received: from 165.126.46.212.adsl.ncore.de (HELO 192.168.2.69)
	[212.46.126.165]
	by mail.gmx.net (mp040) with SMTP; 01 Apr 2010 22:44:00 +0200
X-Authenticated: #2145628
X-Provags-ID: V01U2FsdGVkX19mTV4Sr9Zm1Sch2+0x/jjsLaKvYpS3RQRhUh0POA
	lcMNHEFA9tE07h
Date: Thu, 01 Apr 2010 22:43:12 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
References: <1270150090.5654.3.camel@oddman.donahues.us.>
In-Reply-To: <1270150090.5654.3.camel@oddman.donahues.us.>
Message-Id: <105802505211081@192.168.2.69>
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.56000000000000005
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
X-List-Received-Date: Thu, 01 Apr 2010 20:44:09 -0000

Hi,

Drake Donahue wrote:
> Attached is a script I use to make a legacy grub booting cd that
> provides an alternate way to boot the system it was built on. 
> [...]
> mkisofs -R -b boot/grub/stage2_eltorito -no-emul-boot -boot-load-size 4
> -boot-info-table -o grub.iso iso

This resembles a reply of Joerg Schilling to the
example given by Robert Millan. Joerg wrote
January 10 on cdwrite@other.debian.org mailing
list:
>>   mkisofs -V "$volid" -o xxx.iso -R -b boot/grub/stage2_eltorito
>> -no-emul-boot -boot-load-size 4 -boot-info-table somedir

Is that GRUB2 or GRUB-Legacy ?
(I'd like to support both. But GRUB2 is of
 course first goal.)

Well, i see the same options as with ISOLINUX.
So this gesture should already be possible
by xorriso:
  xorriso -as mkisofs ...above.options...

Is there by chance a resulting image available
which i could test and examine ?
(The smaller the better. Booting up to a GRUB
 menu would suffice.)


Have a nice day :)

Thomas



