Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWw90-0003EJ-UP
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 13:16:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWw8z-0003DZ-8x
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:16:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWw8u-0003BC-Ak
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:16:04 -0500
Received: from [199.232.76.173] (port=49030 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWw8u-0003B5-5l
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:16:00 -0500
Received: from mercav16.na.sas.com ([149.173.6.153]:52492)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <oss@teragram.com>) id 1NWw8t-00052u-OT
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:15:59 -0500
X-TM-IMSS-Message-ID: <44f76e1a00110071@mercav16.na.sas.com>
Received: from tempo.in.teragram.com ([172.25.89.16]) by mercav16.na.sas.com
	([10.19.9.246]) with ESMTP (TREND IMSS SMTP Service 7.0;
	TLS: TLSv1/SSLv3,256bits,AES256-SHA) id 44f76e1a00110071 ;
	Mon, 18 Jan 2010 13:15:57 -0500
Received: from vmw0314.na.sas.com ([10.32.13.105] helo=vmw0314 ident=dgomez)
	by tempo with esmtp (Exim 4.63) (envelope-from <oss@teragram.com>)
	id 1NWw8q-0002eA-Mp
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:15:56 -0500
From: "Daniel Richard G." <oss@teragram.com>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
References: <000001ca9756$fae87380$f0b95a80$@com>	<4B532073.2000706@isaac.cedarswampstudios.org>	<000701ca97b5$f39bcff0$dad36fd0$@com>	<20100118000715.GT5847@riva.ucam.org>	<000e01ca97e1$3406ff30$9c14fd90$@com>
	<20100118123813.GU5847@riva.ucam.org>
In-Reply-To: <20100118123813.GU5847@riva.ucam.org>
Date: Mon, 18 Jan 2010 13:15:56 -0500
Organization: Teragram Linguistic Technologies (a division of SAS)
Message-ID: <001001ca986a$4790fcc0$d6b2f640$@com>
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: AcqYO5vtQQC9Una+T9++fGS3t2/h7AAJr2tQ
Content-Language: en-us
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: RE: Trouble booting from a large USB hard drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Jan 2010 18:16:05 -0000

Colin Watson wrote:
>
> Unfortunately it seems that often even recent machines
> suffer from them.
> The date doesn't appear to be a good guideline.

BIOS barriers for IDE/SATA/SCSI disks, still? Nine years on since 137GB?

Now that's just laziness...

> I believe, but am not sure, that ata.mod is not quite
> stable enough for
> universal use yet.  If it were I imagine we'd be using
> it instead of
> biosdisk.mod.
>
> I don't believe there's room for both methods at once,
> but one or the
> other should just about fit.

There's also the need to interface with the USB bus. If all that can be 
squeezed in before the first partition, then heck, this whole issue goes away.

> I just have no idea even how to assess what is
> reasonable to warn about
> here, and am reluctant to make changes based on
> guesswork.  I also
> really, *really* don't want to scare people into
> attempting to make
> complicated and perhaps even risky partitioning
> changes when in fact
> their BIOS would support their current layout just
> fine.  This is why
> I've never done anything about this problem, although
> it and its friends
> have been around for some time.

For that reason, I would lean toward only doing it for USB disks (and only 
then for new partition tables). Aside from those being inherently mobile, an 
installation of Ubuntu to a USB disk can be presumed to be a "portable 
desktop" use case (the larger cousin of the live-desktop thumbdrive scenario), 
and guiding the user toward a partition layout that is compatible with some 
least-common-denominator BIOS would be to their benefit.

Consider a traveler, hooking up their trusty USB-based Ubuntu system to a 
hotel PC in Tijuana, booting it up, and getting the "unknown filesystem" 
error...

> I'd much rather do this in manual partitioning.
> Canned layout options
> are highly contended and I want to reserve them only
> for the most
> important and widespread options.

Okay. It'll take some thinking to figure out what widget(s) would best expose 
that functionality.

> I'm not sure what's reasonable yet, but feel free to
> file a wishlist bug
> on the partman-base package in Ubuntu for some kind of
> way to renumber
> partitions.  If you referenced this thread, that would
> be good for when
> we come back to this in the future (as I'm not sure
> I'll be able to
> attend to this straight away).

Okay, I'll put something together for that.


--Daniel




