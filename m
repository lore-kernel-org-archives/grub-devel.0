Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CgL55-0000cz-Sn
	for mharc-grub-devel@gnu.org; Mon, 20 Dec 2004 05:47:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CgL53-0000cn-Fq
	for grub-devel@gnu.org; Mon, 20 Dec 2004 05:47:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CgL52-0000cQ-52
	for grub-devel@gnu.org; Mon, 20 Dec 2004 05:47:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CgL51-0000cM-8U
	for grub-devel@gnu.org; Mon, 20 Dec 2004 05:47:55 -0500
Received: from [129.132.97.6] (helo=xsmtp.ethz.ch)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CgKu1-0001tV-C8
	for grub-devel@gnu.org; Mon, 20 Dec 2004 05:36:33 -0500
Received: from EX4.d.ethz.ch ([82.130.70.27]) by xsmtp.ethz.ch with Microsoft
	SMTPSVC(6.0.3790.211); Mon, 20 Dec 2004 11:36:32 +0100
x-mimeole: Produced By Microsoft Exchange V6.5.7226.0
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 20 Dec 2004 11:36:32 +0100
Message-ID: <32F2CB56169B424CA93DE8003B9D89AB1D50CB@EX4.d.ethz.ch>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Boot isoimages from HD?
Thread-Index: AcTmdE9xL11tTRb6TWe20gV4Ljja8AACp4lr
From: "Bettler, Thomas" <bettlert@student.ethz.ch>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 20 Dec 2004 10:36:32.0448 (UTC)
	FILETIME=[C5A69400:01C4E67F]
Subject: AW: Boot isoimages from HD?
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
X-List-Received-Date: Mon, 20 Dec 2004 10:47:58 -0000

Or would it work maybe to write the ISOimage raw to a partition instead?
Like this the kernel could be accessed via loopback or elsewhere, and my =
next question:
- Is the Linux kernel able to detect and mount a HDpartition as iso9660?
=20
For this solution I only need a 700MB partition reserved for raw =
ISOimages.
=20
Any feedback on this proposition is welcome...
=20
Thomas Bettler

________________________________

Von: grub-devel-bounces+bettlert=3Dstudent.ethz.ch@gnu.org im Auftrag =
von Marco Gerards
Gesendet: Mo 12/20/2004 10:03
An: The development of GRUB 2
Betreff: Re: Boot isoimages from HD?



Thomas Bettler <bettlert@student.ethz.ch> writes:

> Will it be possible to boot isoimages from HD with grub2?
> This would be a really crazy feature!

Crazy indeed. ;)

The problem would be that you would have to load the entire image into
memory or a blocklist, which can be huge as well, depending on the
fragmentation.

After that el torito emulation is required.  In that case all
operating systems that can deal with it will be able to boot from this
image.  But most sane operating systems will just access the hardware
directly, GNU/Linux for example.  In that case it will just ignore the
emulated CDROM drive.

So the best thing we can do is writing some "loopback" support for GRUB
2.  This is on my long term todo list already.  Using this "loopback"
support you can load files like kernels, etc. from a CDROM image.  But
this does not make it possible to boot from a CDROM image, just to
load a kernel or so from there.

So basically, the answer is no unless someone else has a good idea how
to implement this.

--
Marco



