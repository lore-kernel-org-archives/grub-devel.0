Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUjro-0005oX-Ii
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUjrl-0005n2-NM
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUjrk-0005mZ-PZ
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:25 -0400
Received: from [199.232.76.173] (port=43845 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUjrk-0005mW-LD
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:24 -0400
Received: from aybabtu.com ([69.60.117.155]:60410)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUjrk-0002YG-4x
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:24 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUjjE-0007N1-0k
	for grub-devel@gnu.org; Sun, 17 Aug 2008 16:59:36 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUjqW-0002WF-8x
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:07:08 +0200
Date: Sun, 17 Aug 2008 17:07:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080817150708.GC9153@thorin>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
	<20080814175415.GA5614@thorin> <1218899178.4036.3.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218899178.4036.3.camel@fz.local>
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
X-List-Received-Date: Sun, 17 Aug 2008 15:08:26 -0000

On Sat, Aug 16, 2008 at 05:06:18PM +0200, Felix Zielcke wrote:
> Am Donnerstag, den 14.08.2008, 19:54 +0200 schrieb Robert Millan:
> 
> > Anyway, please let's not waste time in this discussion.  It's only a matter
> > on which patch goes first.  If Bean wants to checkin his code first, then
> > it just means we'll need to adjust the raid.c part a bit, and that's all.
> > 
> This is with the current SVN without any patches except Marco's atap
> scsi one.
> This is on my real system, i.e. with my 2 SATA RAID 0 disks.
> 
> Does it get now clear why I want a discussion about this whole topic?
> 
> fz:~# update-grub
>         error: out of disk
>         error: out of disk
>         Updating /boot/grub/grub.cfg ...

This just means someone is reporting this error and shouldn't.  It's a bug.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


