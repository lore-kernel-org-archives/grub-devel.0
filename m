Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGG8B-0002em-Qc
	for mharc-grub-devel@gnu.org; Sun, 23 May 2010 14:42:35 -0400
Received: from [140.186.70.92] (port=45843 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGG88-0002c2-J4
	for grub-devel@gnu.org; Sun, 23 May 2010 14:42:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1OGG76-0004jD-7Y
	for grub-devel@gnu.org; Sun, 23 May 2010 14:41:29 -0400
Received: from mail.gmx.net ([213.165.64.20]:36079)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1OGG75-0004j1-LN
	for grub-devel@gnu.org; Sun, 23 May 2010 14:41:28 -0400
Received: (qmail invoked by alias); 23 May 2010 18:41:24 -0000
Received: from 165.126.46.212.adsl.ncore.de (HELO 192.168.2.69)
	[212.46.126.165]
	by mail.gmx.net (mp027) with SMTP; 23 May 2010 20:41:24 +0200
X-Authenticated: #2145628
X-Provags-ID: V01U2FsdGVkX18sR0N2w9ssl/0oesq+UXYr9Ic9ECJBG/Tc9r5BPo
	sAwi5CMCwuO5EE
Date: Sun, 23 May 2010 20:40:49 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
References: <1274636540.6742.29.camel@pracovna>
In-Reply-To: <1274636540.6742.29.camel@pracovna>
Message-Id: <106301786918023@192.168.2.69>
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: multiple problems with usb devices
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
X-List-Received-Date: Sun, 23 May 2010 18:42:33 -0000

Hi,

> > Is MMC-2 subclass of cardreaders?
> If you are looking for the SCSI command set used by ATAPI CD-ROM or DVD
> devices then you should go to the T10 site and find the MMC or MMC-2

Yes, MMC is the CD/DVD/Blu-ray part of SCSI.
Released is MMC-5 meanwhile. MMC-6 is the current
development version, afaik.
No references to other devices except the general
storage media model for SCSI disks.

The complete command set for CD/DVD/BD is covered
by SPC-3 (for general commands), SBC-2 (for
load/eject) and MMC-5.
They include older specs like MMC-2 but omit
deprecated parts. So for CD it pays off to
also read MMC-1 to MMC-3.

SPC-3 mentions
  SCSI Specification for Optical Card Reader/Writer OCRW [ISO/IEC 14776-381]
but that sounds somewhat exotic. Aren't memory
cards based on electrical memory ?


> Unfortunately you should be a member of T10 to get access to many
> documents, MMC-2 is one of them...

In the past, the development drafts were free
- and mature in their latest versions. The final
standards were published as expensive books
for 200 to 300 dollar per standard.
But now T10 changed policy to 30 dollar per PDF
and no free drafts any more.

On the other hand, there is nothing new on the
market since the last free drafts were published.


Have a nice day :)

Thomas


