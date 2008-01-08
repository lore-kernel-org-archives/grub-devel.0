Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCO2B-0005UC-OE
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 18:39:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCO29-0005SZ-PW
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:39:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCO28-0005RI-K9
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:39:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCO28-0005R4-Es
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:39:00 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCO28-0006LE-6T
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:39:00 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCO25-0002yE-Hg
	for grub-devel@gnu.org; Wed, 09 Jan 2008 00:38:59 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCO0U-0002o6-3d
	for grub-devel@gnu.org; Wed, 09 Jan 2008 00:37:18 +0100
Date: Wed, 9 Jan 2008 00:37:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108233718.GB10662@thorin>
References: <20080108105057.GA24604@thorin> <1199816665.30874.13.camel@dv>
	<20080108202455.GA22878@thorin> <1199833036.21357.12.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199833036.21357.12.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: contradiction in boot/i386/pc/boot.S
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
X-List-Received-Date: Tue, 08 Jan 2008 23:39:02 -0000

On Tue, Jan 08, 2008 at 05:57:16PM -0500, Pavel Roskin wrote:
> 
> We can save 4 more bytes if we do "orb $0x80, %dl" unconditionally for
> the hard drives.  However, I'm not sure if there are BIOSes that pass 1
> in %dl and how critical it would be if it becomes 0x81.

I think the assumption is that if the BIOS passes 0x01, etc, it's
garbage and should be ignored completely.

> That's
> something I'll rather not do without seeing the original bug reports.

Same here.  Maybe Okuji will know..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


