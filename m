Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsbfm-0008VO-BH
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 07:46:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsbfk-0008V7-Qx
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:46:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsbfj-0008Un-6k
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:46:55 -0400
Received: from [199.232.76.173] (port=39266 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsbfj-0008Uk-0F
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:46:55 -0400
Received: from [74.93.104.97] (port=37211 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lsbfi-00039u-K1
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:46:54 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 055E635C4AC;
	Sat, 11 Apr 2009 04:46:45 -0700 (PDT)
Date: Sat, 11 Apr 2009 04:46:44 -0700 (PDT)
Message-Id: <20090411.044644.82196010.davem@davemloft.net>
To: grub-devel@gnu.org, okuji@enbug.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <200904111923.23652.okuji@enbug.org>
References: <20090411.010831.253612421.davem@davemloft.net>
	<200904111923.23652.okuji@enbug.org>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Allow to control objcopy '-B' argument from
 foo.rmk files.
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
X-List-Received-Date: Sat, 11 Apr 2009 11:46:57 -0000

From: "Yoshinori K. Okuji" <okuji@enbug.org>
Date: Sat, 11 Apr 2009 19:23:23 +0900

> On Saturday 11 April 2009 17:08:31 David Miller wrote:
>> This patch allows a platform to specify the image file output
>> format, it also adds the --strip-unneeded option to the objcopy
>> invocation as well.
> 
> IIRC, --strip-unneeded was dangerous.

I would like to have information about this :-)

We do want to retain symbols (and potentially even debugging
information) in the foo.exec files.  But the final images are pure
binary blobs and there is no real use for any of the symbol
information.

In fact, the the way i386 uses this, it outputs "binary" format
images.  I can't even think of where it would place any symbol
tables :-)

On sparc64 this will actually matter, because we need to use
a.out format images for the boot blocks.  If I leave the symbols
in there, this brings the boot block over it's required 512-byte
size.

>> I've left the i386-pc.mk portion of this patch out of the posting,
>> but rest assured I will check that part in once this gets an ACK :-)
> 
> I don't like "IMG_FMT". How about "FORMAT"? If too ambiguous, "IMAGE_FORMAT". 
> I prefer not to use uncommon abbrevs.

That's fine with me, I'll update the patch once the strip issue
is resolved.


