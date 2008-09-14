Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KeuVW-0006oA-UB
	for mharc-grub-devel@gnu.org; Sun, 14 Sep 2008 12:31:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KeuVU-0006kN-Dd
	for grub-devel@gnu.org; Sun, 14 Sep 2008 12:31:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KeuVS-0006hZ-Ko
	for grub-devel@gnu.org; Sun, 14 Sep 2008 12:31:26 -0400
Received: from [199.232.76.173] (port=45121 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KeuVS-0006hE-FE
	for grub-devel@gnu.org; Sun, 14 Sep 2008 12:31:26 -0400
Received: from aybabtu.com ([69.60.117.155]:53346)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KeuVE-0005w8-Mr
	for grub-devel@gnu.org; Sun, 14 Sep 2008 12:31:25 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KeuJd-00049o-Gu
	for grub-devel@gnu.org; Sun, 14 Sep 2008 18:19:13 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KeuTS-0006Mp-15
	for grub-devel@gnu.org; Sun, 14 Sep 2008 18:29:22 +0200
Date: Sun, 14 Sep 2008 18:29:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080914162921.GA24349@thorin>
References: <78f747be0809102016y7a5a1208t632760e4ee8f0b5f@mail.gmail.com>
	<48CA801B.6080607@nic.fi>
	<vhtrp5-h3m.ln1@CPE-124-182-251-164.sa.bigpond.net.au>
	<873ak3am11.fsf@squeak.fifthhorseman.net> <48CCC0E3.30208@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48CCC0E3.30208@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: setting the system clock before launching operating system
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
X-List-Received-Date: Sun, 14 Sep 2008 16:31:28 -0000

On Sun, Sep 14, 2008 at 10:44:35AM +0300, Vesa Jääskeläinen wrote:
> Daniel Kahn Gillmor wrote:
> > On Sat 2008-09-13 00:52:47 -0400, Arthur Marsh wrote:
> > 
> >> Vesa Jääskeläinen wrote, on 2008-09-13 00:13:
> >>> Geoff Karl wrote:
> >>>> I would like to be able to set the clock to a particular time
> >>>> automatically before launching an operating system.
> >>>>
> >>>> Anyone have any ideas if this can be done during the boot loader process?
> >>> Yes it can be done. But why?
> >> Some machines (e.g. a Compaq Armada 1750) don't have the option to set
> >> the time via BIOS or set-up boot floppy.
> >>
> >> When the time had been lost, I'd have start-up problems with fsck
> >> checking when the file system had last been checked.
> > 
> > The same is true for many older PowerPC machines whose mainboard
> > batteries have begun to fail.  Being able to automate the bootloader
> > to say "look, if the hardware clock thinks it is 1904 (or 1900, or
> > 1970, or anytime before the turn of the century) it is probably wrong;
> > set it to at least 2008" at every boot would be pretty useful.
> 
> Well... replace the battery ;)
> 
> > This is especially useful on 32-bit architectures with a default
> > hardware epoch date so far in the past that crappier NTP
> > implementations think that it's actually in the future.  I've dealt
> > with this at the OS level (for various OSes) on older PowerPC
> > machines, and it's doable, but a pain.  Being able to guarantee that
> > no matter what OS you're booting, the initial clock will be at least
> > set to time X would be pretty handy.
> 
> ...and update your NTP software ;)
> 
> Should we one day support NTP time synchronization within GRUB 2, then
> it would be usable. Personally I do not see need for this.
> 
> I would propose that you use your OS startup script to handle this case
> in case you refuse to/can't replace your battery.

I agree. Having ad-hoc code to workaround limitations somewhere else sucks.

But if we can support it simply by having an interface to get/set the date
(which we already do), and generic scripting support, why not?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


