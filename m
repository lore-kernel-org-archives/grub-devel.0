Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PiqKJ-00017s-5F
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 10:33:31 -0500
Received: from [140.186.70.92] (port=45787 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PiqKF-00015X-9F
	for grub-devel@gnu.org; Fri, 28 Jan 2011 10:33:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PiqKE-0004oc-6f
	for grub-devel@gnu.org; Fri, 28 Jan 2011 10:33:27 -0500
Received: from mail-ew0-f41.google.com ([209.85.215.41]:55083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PiqKE-0004oC-2I
	for grub-devel@gnu.org; Fri, 28 Jan 2011 10:33:26 -0500
Received: by ewy27 with SMTP id 27so1484438ewy.0
	for <grub-devel@gnu.org>; Fri, 28 Jan 2011 07:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=HoNA6brESBzWuMXQvHq76NNJXCncmu+rHkmemjXiR4A=;
	b=RzIFoQ+/0k56QLBTD8GEy9UrtmCRK5o4v2BOW21+8dqx4v2mqK5DU+N07EuQNHtGvP
	UFa2Jg1dSWbJAFBbH0NaR22cMwhRy10vVAkle8Tc8jktXQM4pV+ZzbO3LlKWyrVXsbJd
	RyRZcfVEIkqL/Pa9RUZuBVOX9rlDu9hcVXSvo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ER6jHN7AeZtB/SO4ibglASC6w+uzUg1HtUFXlr2IHHHIuip7ssT4WJ6H4r5OVBB5B/
	seeVuzAMJnVNXyDKiROtNbvQ9goOqxVkrHekuVyPfN4WfDvJrel2hiHvRfSDelc1uwJC
	qAOjueRzYTrsqOrAltzZxrFW+zPNXpyt9zvRE=
MIME-Version: 1.0
Received: by 10.216.47.19 with SMTP id s19mr7908914web.56.1296228799681; Fri,
	28 Jan 2011 07:33:19 -0800 (PST)
Received: by 10.216.16.40 with HTTP; Fri, 28 Jan 2011 07:33:19 -0800 (PST)
Date: Fri, 28 Jan 2011 22:33:19 +0700
Message-ID: <AANLkTi=RiLJ7QPGd84zrx8RK_CzqpMJ44VOG=OwYOqR=@mail.gmail.com>
From: hansbkk@gmail.com
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Subject: Suggestion from a noob
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Jan 2011 15:33:28 -0000

Sorry if this has already been discussed here; I did search first.

I've got some filers with a very large number of disks and partitions,
and as you know the device numbers are pretty much random these days
with modern kernels. GRUB adds to this issue, in that I've discovered
it's hd# order is completely different from every other OS I'm using -
beside the server production ones, I use various distros for
maintenance tasks, mostly booting LiveCD from ISO copied to my
dedicated GRUB2 partitions.

Of course UUIDs are one answer to this - but not "the answer", as they
aren't very human-friendly - I personally prefer labeling my
partitions and using those. But what scheme to use for the labels? My
answer - GRUB2's order, because it's relatively stable (BIOS order,
right?) and operating-system independent. FYI I use g0102 for
(hd0,msdos2) - the g's to remind me it's grub's ordering, I used to
use sysresccd to set the standard, but have found that the v2 release
has started randomizing the sd#'s as badly as say Ubuntu does.

So here's my suggestion - please allow users to actually SET the
labels right from the grub CLI! Right now, I'm putting files into my
partitions and using grub's search -f facility to identify its
ordering, and then I have to boot up into an OS to set the labels,
then back to grub to check I got it right.

I realize the different filesystems have different label structures,
but if you were able to handle say dos/ntfs plus the top four Linux
filesystems that should cover 99% of the needs out there.

Just an idea, if it's a stupid one, please let me know why - and if
you've got a better suggestion than the above kludge for figuring out
which disk is which please fill me in! (for most of my servers all the
disks have identical partitioning)

Thanks in advance. . .

PS BTW booting from RAID arrays of course makes all this go away, but
I ran into problems with booting-from-ISO with certain distros, so I'm
sticking to regular partitions for now.

