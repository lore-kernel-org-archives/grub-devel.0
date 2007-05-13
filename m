Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HnHHB-0007If-RJ
	for mharc-grub-devel@gnu.org; Sun, 13 May 2007 12:50:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HnHHA-0007FW-Eu
	for grub-devel@gnu.org; Sun, 13 May 2007 12:50:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HnHH8-0007Bi-S3
	for grub-devel@gnu.org; Sun, 13 May 2007 12:50:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HnHH8-0007B8-LZ
	for grub-devel@gnu.org; Sun, 13 May 2007 12:50:26 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HnH9S-0004Dm-U1
	for grub-devel@gnu.org; Sun, 13 May 2007 12:42:31 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HnH9R-0001ZA-0a; Sun, 13 May 2007 18:42:29 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HnHB1-00030H-SG; Sun, 13 May 2007 18:44:07 +0200
Date: Sun, 13 May 2007 18:44:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Sam Morris <sam@robots.org.uk>
Message-ID: <20070513164407.GA11143@aragorn>
References: <1178710623.4102.37.camel@xerces> <20070509135853.GA31878@aragorn>
	<1178719368.4102.48.camel@xerces> <20070509151643.GB16077@aragorn>
	<1178725065.4102.65.camel@xerces> <20070509161344.GA25183@aragorn>
	<1179004601.3922.4.camel@xerces> <1179054146.4014.9.camel@xerces>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1179054146.4014.9.camel@xerces>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org, 422851@bugs.debian.org,
	Thomas Stewart <thomas@stewarts.org.uk>
Subject: Re: "grub-probe -t partmap" doesn't work with software RAID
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
X-List-Received-Date: Sun, 13 May 2007 16:50:28 -0000

On Sun, May 13, 2007 at 12:02:26PM +0100, Sam Morris wrote:
> On Sat, 2007-05-12 at 22:16 +0100, Sam Morris wrote:
> > On Wed, 2007-05-09 at 18:13 +0200, Robert Millan wrote:
> > > I'm forwarding you a bug report from Debian.  It seems that the grub-probe
> > > -t partmap feature I just added doesn't play nice with RAID.  Unfortunately,
> > > I have no idea how software RAID is implemented.  Is it okay to just exit
> > > succesfuly and install core.img without any partmap module?

... so apparently it isn't.  We still need to detect this somehow, or maybe we
could just print "pc gpt".. anyone can cast some light on this?

> I experimented some more. At the command prompt I entered 'insmod raid'
> and got the message 'error: out of disk'. I assume that is because the
> partition containing my RAID1 array extends past the area readably by
> BIOS functions. However, I was able to ignore the message: if I then ran
> 'ls', '(md0)' showed up in the list of devices just fine!

How strange.  If you can't access the disk, you wouldn't be able to insmod
anything.  Can you check the following (before running 'insmod raid'):

  - That raid is not already loaded (with lsmod).
  - The 'prefix' variable (with set).
  - Whether you can access (ls) the directory pointed to by 'prefix'.

> I had to do one more thing to boot up correctly: edit the command line.
> It had 'root=md0' but it needed 'root=/dev/md0'. It appears that
> 'grub-probe -t device /boot/grub' outputs 'md0' when it should be
> outputting '/dev/md0' (just as it outputs e.g., '/dev/hde1' instead of
> 'hde1' for 'grub-probe -t device /mnt'). Shall I file a separate bug for
> that?

Please do.

> BTW, it would be convenient if I could override the detected GRUB_DEVICE
> by editing /etc/default/grub; however it seems that update-grub ignores
> the environment variable and always overrides it with the value output
> by grub-probe. It might be useful to allow the user to specify the grub
> device manually in this manner.

Another bug please? :-)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


