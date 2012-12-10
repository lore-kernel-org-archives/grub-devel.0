Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ti7Tx-0005wj-15
	for mharc-grub-devel@gnu.org; Mon, 10 Dec 2012 12:49:33 -0500
Received: from eggs.gnu.org ([208.118.235.92]:53966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Ti7To-0005ay-1n
	for grub-devel@gnu.org; Mon, 10 Dec 2012 12:49:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Ti7Th-0008H1-Hk
	for grub-devel@gnu.org; Mon, 10 Dec 2012 12:49:23 -0500
Received: from smtp.volny.cz ([62.44.29.27]:58010)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Ti7Th-0008G9-7w
	for grub-devel@gnu.org; Mon, 10 Dec 2012 12:49:17 -0500
Received: from [192.168.6.160] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: starous)
	by smtp.volny.cz (Postfix) with ESMTPSA id ABCBA260AF2
	for <grub-devel@gnu.org>; Mon, 10 Dec 2012 18:49:14 +0100 (CET)
Subject: Re: [PATCH] Long USB transfers problem
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <50C5C028.7000700@gmail.com>
References: <1354402009.2479.108.camel@pracovna> <50C5C028.7000700@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 10 Dec 2012 18:49:08 +0100
Message-ID: <1355161748.2527.94.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 62.44.29.27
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
X-List-Received-Date: Mon, 10 Dec 2012 17:49:31 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v Po 10. 12. 20=
12 v 11:57
+0100:
> On 01.12.2012 23:46, Ale=C5=A1 Nesrsta wrote:
>=20
> > Hi,
> > I found some USB problem:
> >=20
> > Some part of GRUB wants read "long" data block from USB mass storage
> > device when GRUB opens USB disk, e.g. when "ls" command is entered fi=
rst
> > time after EHCI/UHCI/OHCI module is loaded.
> > "Long" means data block of 0x8000 bytes length - it is not too much
> > nowadays :-)
> >=20
> > But:
> > Some USB devices have too low limit of bulk data packet size, e.g. 32
> > bytes or less - so, in such case the USB driver needs to use lot of
> > Transfer Descriptors (TDs) to transfer 32Kbytes of data.
> > Unfortunately, number of TDs is limited in GRUB driver(s) - and there=
 is
> > not enough TDs in this situation.
> > The result is internal error, no data transfer is initiated by driver
> > and error code is returned to calling function from usbms.c.
> >=20
>=20
> Can this be computed from the device info rather than hardwired to 2K?
That is very good question but I probably cannot say definite answer.
Theoretically we have two possible low limits related to each USBMS
device:
- SCSI device block size (sector size)
- USB device maximal packet size

I think - according to general USB specification - that the partial
intermediate bulk transfer of "large" data block can be any multiple of
endpoint wMaxPacketSize which is lower than or equal to unread length of
data.
But wMaxPacketSize itself is too low value in case of USB 1 devices, we
need some larger value to be more effective - i.e. at least we should
choose some multiplier...

So, probably better will be to use SCSI device block (sector) size.
Valid SCSI device block size should be included in data structure
returned by device as answer to Read Capacity X - this value is read by
grub_scsi_open function during USBMS device initialization.

Using of SCSI block size will be possible only in case of USB mass
storage device - but it is probably not problem, see my answer to Your
second question.


> Also do we have any other use for long USB transfers? If not, it's
> easier to put this logic in scsi.c rather than adding it another time i=
n
> USB subsystem.
Currently GRUB supports only these three kind of USB devices:
- mass storage
- keyboard
- two USB-serial converters
Keyboard uses very short interrupt data blocks, serial converter
probably should not use longer bulk transfer than its internal buffer
size, i.e. around 256 bytes.
So, there is probably only one source of "long" transfers - mass storage
device, e.g. we can put splitting logic in scsi.c.

There is only one question, if scsi.c is really right place - scsi.c
could be potentially used for another kind of devices than USBMS and if
we split "long" transfers in scsi.c, we can lost performance on such
another devices.

As this problem is together USB implementation specific and USB mass
storage specific, I suggest to do splitting in usbms.c.
Functions grub_usbms_read and grub_usbms_write have access to related
grub_scsi structure, i.e. splitting in these functions can use SCSI
device block size of related USB mass storage device without any
additional modifications.

BR,
Ales


