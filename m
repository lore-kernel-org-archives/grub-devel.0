Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSFPw-0003dC-Oe
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 15:17:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSFPv-0003bo-Ez
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:17:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSFPq-0003W6-Tf
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:17:54 -0400
Received: from [199.232.76.173] (port=55276 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSFPp-0003Vu-W6
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:17:50 -0400
Received: from aybabtu.com ([69.60.117.155]:51569)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSFPp-0008Lb-KK
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:17:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSEKO-0003E1-Ln
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:08:10 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSFPh-0003c7-Lj
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:17:41 +0200
Date: Sat, 18 Jul 2009 21:17:41 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718191741.GM8867@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090717165140.GN11691@riva.ucam.org>
	<20090718184555.GH8867@thorin>
	<d7ead6de0907181201u2dd9d04cqc6caf07be9c16c86@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907181201u2dd9d04cqc6caf07be9c16c86@mail.gmail.com>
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
X-List-Received-Date: Sat, 18 Jul 2009 19:17:55 -0000

On Sat, Jul 18, 2009 at 09:01:38PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Sat, Jul 18, 2009 at 8:45 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Fri, Jul 17, 2009 at 05:51:40PM +0100, Colin Watson wrote:
> >> On Fri, Jul 17, 2009 at 06:41:59PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> > Sometimes a media that can be partioned isn't really partioned. E.g.
> >> > usb sticks. This is a patch to handle this situation. Unfortunately
> >> > such medium is often formated with a flavour of FAT which shares its
> >> > signature with MBR so it may be easily misidentified as
> >> > pc_partition_table. Furthermore the same signature is shared with
> >> > bootsectors including grub. One possibility is to try interpret disk
> >> > as known filesystems and see if we succeed. But the problem is that
> >> > the check for FAT are light and may result in false positives too. The
> >> > only more or less advanced check there is a check for FATXX string.
> >> > But I was about to propose to eliminate this check since I encountered
> >> > a FAT filesystem without this string on friend's SD card formatted
> >> > with symbian which he wanted to use as liveusb. Does anyone has a
> >> > better idea?
> >>
> >> When checking for an MBR filesystem label, parted checks whether each of
> >> partitions 1-4 has a boot indicator that's either 0 or 0x80, since as
> >> you point out checking for the FAT signature suffers false positives; I
> >> believe this algorithm matches that in the Linux kernel. Look at
> >> libparted/labels/dos.c:msdos_probe(), which is already FSF-copyrighted
> >> and GPLv3+. GRUB should use the same algorithm, and then the worst case
> >> is that things will fail consistently.
> >
> > I might be missing something about this check, but GRUB doesn't require that
> > the boot flag is present.  Therefore, its non presence doesn't imply this is
> > not a real msdos label.
> >
> He refers to boot flag as a byte in msdos structure which can only be
> 0x00 (not set) or 0x80 (set)

Yes.  GRUB's boot.img doesn't do anything with it AFAICT.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


