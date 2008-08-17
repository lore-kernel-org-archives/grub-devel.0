Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUlHI-00077f-Hg
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 12:38:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUlHG-000775-Un
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:38:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUlHF-00076q-Ha
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:38:49 -0400
Received: from [199.232.76.173] (port=49220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUlHF-00076n-BD
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:38:49 -0400
Received: from aybabtu.com ([69.60.117.155]:40170)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUlHF-0001CI-1R
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:38:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUl8h-0007da-Uy
	for grub-devel@gnu.org; Sun, 17 Aug 2008 18:30:00 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUlG1-0001oE-4d
	for grub-devel@gnu.org; Sun, 17 Aug 2008 18:37:33 +0200
Date: Sun, 17 Aug 2008 18:37:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080817163733.GB10862@thorin>
References: <1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
	<20080814175415.GA5614@thorin> <1218899178.4036.3.camel@fz.local>
	<20080817150708.GC9153@thorin> <1218986647.4080.19.camel@fz.local>
	<20080817153419.GB9696@thorin> <1218988023.4080.31.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218988023.4080.31.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Sun, 17 Aug 2008 16:38:51 -0000

On Sun, Aug 17, 2008 at 05:47:03PM +0200, Felix Zielcke wrote:
> Am Sonntag, den 17.08.2008, 17:34 +0200 schrieb Robert Millan:
> > Hiding errors is a very bad practice.  And hiding them because the output
> > is ugly or because something is reporting false positives is even worse
> > IMHO.
> > 
> > This "out of disk" sounds like a false positive indeed.  It's a bug,
> > somewhere.  Something is handling errors in a place where this particular
> > error shouldn't be reported.  Maybe it should handle them somewhere else,
> > or maybe they should be handled selectively.
> 
> This is because of my nForce 4 Hardware RAID 0 (i.e. dmraid).
> Linux sees 2 disks (sda,sdb) and the partition table of the first is for
> the 2 disks combined.
> Both disk have only 80 GB but both combined have 160 GB.

If I understood correctly, nvidia's is a _software_ RAID solution which is
implemented in Linux, in BIOS and in Windows (via non-native drivers), and
is marketed as if it were hardware RAID.

Anyway, this doesn't answer the question on where is this "out of disk"
error issued, and why.

> Oh I should have said in my case.
> The BIOS presents GRUB only one (hd0) for the combined 2 disks.

Ah, I see.  Sounds like a very nasty situation.  We'll probably need special
logic at install time to sort this out?  At least, just to skip raid.mod
inclussion and use UUIDs for the rest.

Anyway, how is this related to the "out of disk" error?

> This doestn't look that good either ;)
> 
> [...]
> error: out of disk
> Installation finished. No error reported.

This "No error reported" seems to assume non-critical errors aren't
possible.  How about we remove that part of the message?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


