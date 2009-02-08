Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWE74-0003Lj-Jz
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 13:10:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWE72-0003Kg-6s
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:10:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWE70-0003Jx-Ji
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:10:35 -0500
Received: from [199.232.76.173] (port=57591 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWE70-0003Ji-8k
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:10:34 -0500
Received: from aybabtu.com ([69.60.117.155]:43961)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1LWE6t-0000wS-Uq; Sun, 08 Feb 2009 13:10:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1LWE1Z-0005Rd-Fh; Sun, 08 Feb 2009 19:04:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1LWE6L-0005sH-F4; Sun, 08 Feb 2009 19:09:53 +0100
Date: Sun, 8 Feb 2009 19:09:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090208180953.GA22285@thorin>
References: <497376DE.1030302@t-online.de> <874ozvsisy.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <874ozvsisy.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: coreboot@coreboot.org, marco@gnu.org
Subject: USB support merge (Re: [PATCH] (ata.mod) Fix ATAPI protocol)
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
X-List-Received-Date: Sun, 08 Feb 2009 18:10:36 -0000

On Mon, Jan 19, 2009 at 11:15:41AM +0100, Marco Gerards wrote:
> Perhaps my USB code might help in some occasions
> for scsi.c, I am not completely sure if they are in sync.  I sent in
> the USB code earlier.  This code can be committed, although endianess
> is not handled correctly at all places.

Hi,

Alright then.  I just checked in your last USB patch, after reviewing it:

  http://lists.gnu.org/archive/html/grub-devel/2008-08/msg00604.html

I agree it's best to commit it.  It has a few minor problems, but this is
much better than leaving it to bitrot.  Then we can work on fixing them more
easily.

Let's enumerate them again:

  - OHCI works on qemu but hasn't been tested on real hardware.

  - --enable-grub-emu-usb isn't yet known to work.

  - There might be endianess issues affecting powerpc (note: we aren't
    building it there yet, we'd have to move PCI support to i386.rmk first)

  - A few parts of it are marked "XXX".

I'll add one more to the list: keyboard support wasn't included in this
patch.  I'll look into your other pieces of code and retrieve a working
keyboard driver.

Other than this, massive storage on UHCI should work fine.  See
http://grub.enbug.org/USBSupport for details on how to use it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


