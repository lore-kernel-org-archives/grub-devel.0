Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSEsM-0005Dw-Ox
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:43:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSEsJ-0005B8-Sz
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:43:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSEsF-00057m-7i
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:43:11 -0400
Received: from [199.232.76.173] (port=56604 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSEsF-00057j-1N
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:43:07 -0400
Received: from aybabtu.com ([69.60.117.155]:60387)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSEsE-00087s-Eh
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:43:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSDmm-0003CM-3B
	for grub-devel@gnu.org; Sat, 18 Jul 2009 19:33:26 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSEs3-0003XC-OF
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:42:55 +0200
Date: Sat, 18 Jul 2009 20:42:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718184255.GG8867@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Sat, 18 Jul 2009 18:43:12 -0000

On Fri, Jul 17, 2009 at 06:41:59PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Sometimes a media that can be partioned isn't really partioned. E.g.
> usb sticks. This is a patch to handle this situation.

But we had a check for this already, is it not working?

  if (! dest_dev->disk->has_partitions)
    { 
      grub_util_warn ("Attempting to install GRUB to a partitionless disk.  This is a BAD idea.");
      goto unable_to_embed;
    }

> Unfortunately
> such medium is often formated with a flavour of FAT which shares its
> signature with MBR so it may be easily misidentified as
> pc_partition_table. Furthermore the same signature is shared with
> bootsectors including grub. One possibility is to try interpret disk
> as known filesystems and see if we succeed. But the problem is that
> the check for FAT are light and may result in false positives too. The
> only more or less advanced check there is a check for FATXX string.
> But I was about to propose to eliminate this check since I encountered
> a FAT filesystem without this string on friend's SD card formatted
> with symbian which he wanted to use as liveusb. Does anyone has a
> better idea?

I'm not sure there's much we can do about this.  Using heuristics sounds like
it will make the solution worse than the problem.  I don't care much about
Microsoft filesystems, but I'd hate to see GRUB fail on a completely sane
ext3 inside msdos label because it happened to look like FAT in raw disk at
the same time.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


