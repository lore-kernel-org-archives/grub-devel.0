Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UCavH-0000Ee-Sm
	for mharc-grub-devel@gnu.org; Mon, 04 Mar 2013 14:19:43 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UCavE-00008R-KB
	for grub-devel@gnu.org; Mon, 04 Mar 2013 14:19:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UCavC-00017M-4E
	for grub-devel@gnu.org; Mon, 04 Mar 2013 14:19:40 -0500
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:39314)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UCavB-00016U-Pu
	for grub-devel@gnu.org; Mon, 04 Mar 2013 14:19:37 -0500
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 3E8FB2075D
	for <grub-devel@gnu.org>; Mon,  4 Mar 2013 14:19:35 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 04 Mar 2013 14:19:35 -0500
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 4 Mar 2013 14:19:35 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB3 3TB HDD boot
Message-ID: <20130304191935.GF20462@csclub.uwaterloo.ca>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
	<1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Mar 2013 19:19:42 -0000

On Mon, Mar 04, 2013 at 08:27:41PM +0400, Bob Lemar wrote:
> Thank you for your replies.
> 
> 
> Yes, it is definitely BIOS problems as it doesn't allow to boot from
> external drive directly (via BIOS boot order settings). It doesn't
> show this drive at <F10> boot menu even after soft reboot. So BIOS
> doesn't provide access to GRUB like to any other drives or USB
> flashes.
> 
> And I suppose to think that it is not a bug, it is a feature. And
> feature of external drive, not a BIOS. Vendors of spinning external
> drive try to limit "uptime" of theirs HDD. External HDD could start as
> soon as USB is powered but do not want to do it. It only starts when
> OS tell it to start up (this commands are magic for me).
> 
> Facts:
> 
> - External drive is logically 4K (not a 512e thing). It is not a problem yet.
> 
> - USB 3 is not a problem yet. The drive doesn't work with USB 2 just
> the same way. So it is not "nativeness" BIOS-USB hub communication
> problem.
> 
> - BIOS behavior is correct (it power up USB);
> 
> - external drive behavior is correct (it is powered but starts only on
> demand and it is sleeping in many cases including PC start);
> 
> - GRUB behavior is correct (it boots from drives that BIOS told him
> about; only OS can detect this device as mass storage because it was
> designed that way).
> 
> - Ales, you were absolutely right with floppy for booting CD trick
> example. While MB, HDD firmwares and bootloader have predictable and
> correct behavior some users would like to have bootloader feature
> (GRUB command) that wake up external HDDs and re-detect drives.
> 
> Resolution:
> 
> - Boot USB thumb and use kexec to boot external HDD.
> I did: (1) clone linux to external drive; (2) correct fstab at
> external; (3) boot into internal drive OS; (4) mount external HDD
> which became visible; (5) kexec images and boot external drive. // I
> am not sure that only external drive files were used at second boot --
> need to do clear experiment with minimal os at internal device or
> thumb flash. kboot and petitboot are possible solve this problem.
> 
> - It is good point to create feature request at BugTracker. I wish
> GRUB has command to power up external USB HDD and do manual redetect.
> But I don't know what is happening technically when OS do it. I guess
> I should find out it to be more specific while filling bug.

The fact it is 3TB would mean it uses GPT, not old style DOS partition
table.  Maybe the BIOS doesn't support booting from a GPT partitioned
drive.  If it had a hybrid partition table, then it might work assuming
other things are not also causing problems.

After all some bioses only list a drive as bootable if they see a
partition marked bootable in a dos style partition table.

-- 
Len Sorensen

