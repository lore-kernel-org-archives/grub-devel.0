Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I2COp-0000by-C8
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2007 16:40:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I2COm-0000Zi-SA
	for grub-devel@gnu.org; Sat, 23 Jun 2007 16:40:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I2COk-0000ZL-Ru
	for grub-devel@gnu.org; Sat, 23 Jun 2007 16:39:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I2COk-0000ZC-Jm
	for grub-devel@gnu.org; Sat, 23 Jun 2007 16:39:58 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I2COk-0007d8-9o
	for grub-devel@gnu.org; Sat, 23 Jun 2007 16:39:58 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I2COi-0000uT-Ub
	for grub-devel@gnu.org; Sat, 23 Jun 2007 22:39:57 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I2CQK-0003W5-54
	for grub-devel@gnu.org; Sat, 23 Jun 2007 22:41:36 +0200
Date: Sat, 23 Jun 2007 22:41:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070623204136.GA13417@aragorn>
References: <20070623081011.GA12126@aragorn> <87wsxv0w46.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87wsxv0w46.wl@dekkers.cx>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Spam-Score: -1.4 (-)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: update-grub on LVM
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
X-List-Received-Date: Sat, 23 Jun 2007 20:40:01 -0000

On Sat, Jun 23, 2007 at 01:05:13PM +0200, Jeroen Dekkers wrote:
> At Sat, 23 Jun 2007 10:10:11 +0200,
> Robert Millan wrote:
> > This seems a bit strange:
> > 
> > rmh@orthanc:~$ sudo grub-probe -t drive /
> > (orthanc-root)
> > rmh@orthanc:~$ grep " / " /proc/mounts
> > rootfs / rootfs rw 0 0
> > /dev/mapper/orthanc-root / ext3 rw,data=ordered 0 0
> > 
> > Is it the intended?  It (partly) breaks update-grub.  Makes it think that / is
> > accessible and adds unifont stuff, etc.
> 
> But / is accessible, right?

No.  I booted grub, then loaded raid and lvm modules, and tried to access
(orthanc-root) without success.  When listing devices I don't see anything
that could be identified as / either.

Is this string (orthanc-root) the intended identifier for my lvm, or is the
problem in grub-probe ?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


