Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TVFgu-0003FK-AP
	for mharc-grub-devel@gnu.org; Mon, 05 Nov 2012 00:57:44 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47612)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Elliott@hp.com>) id 1TVFgq-0003Ee-LR
	for grub-devel@gnu.org; Mon, 05 Nov 2012 00:57:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Elliott@hp.com>) id 1TVFgo-0001Nv-M5
	for grub-devel@gnu.org; Mon, 05 Nov 2012 00:57:40 -0500
Received: from g1t0026.austin.hp.com ([15.216.28.33]:28550)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Elliott@hp.com>) id 1TVFgo-0001Mz-E3
	for grub-devel@gnu.org; Mon, 05 Nov 2012 00:57:38 -0500
Received: from G1W3635G.americas.hpqcorp.net (g1w3635g.austin.hp.com
	[16.193.48.86]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g1t0026.austin.hp.com (Postfix) with ESMTPS id B7A79C235
	for <grub-devel@gnu.org>; Mon,  5 Nov 2012 05:57:31 +0000 (UTC)
Received: from G1W3626G.americas.hpqcorp.net (16.193.48.84) by
	G1W3635G.americas.hpqcorp.net (16.193.48.86) with Microsoft SMTP Server
	(TLS) id 14.2.283.4; Mon, 5 Nov 2012 05:57:01 +0000
Received: from G1W3652.americas.hpqcorp.net ([169.254.12.18]) by
	G1W3626G.americas.hpqcorp.net ([16.193.48.84]) with mapi id
	14.02.0283.004; Mon, 5 Nov 2012 05:57:01 +0000
From: "Elliott, Robert (Server Storage)" <Elliott@hp.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: How many sectors for GRUB 2
Thread-Topic: How many sectors for GRUB 2
Thread-Index: AQHNupHDgmyaO/3aW0yENX5HhY01qJfavT8g
Date: Mon, 5 Nov 2012 05:57:00 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40294C3434DA@G1W3652.americas.hpqcorp.net>
References: <50945DB2.7090903@gmx.de>
	<20121103132052.74bd4e47@opensuse.site>	<509522A8.20900@gmx.de>
	<20121103180415.27b6be3f@opensuse.site>	<509528ED.7090105@gmx.de>
	<20121103184636.70d8b574@opensuse.site>	<50953A5C.1070002@gmx.de>
	<20121103195806.7d14a130@opensuse.site>	<50954871.7000300@gmx.de>
	<20121103210559.7b75a923@opensuse.site>	<50959CB5.1030605@gmx.de>
	<20121104080219.562a0054@opensuse.site> <50966FFB.2060201@gmx.de>
In-Reply-To: <50966FFB.2060201@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [15.217.50.22]
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 15.216.28.33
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
X-List-Received-Date: Mon, 05 Nov 2012 05:57:42 -0000

Starting a partition on LBA 63 (historically common for MBR) or LBA 34 (his=
torically common for GPT)  is a real bad idea for:
- HDDs implementing large physical sectors (e.g., 4 KiB)
- SSDs (page sizes are 4 KiB, 8 KiB, or larger)
- Logical drives presented by a RAID controller (strip sizes in powers of t=
wo ranging up to 256 KiB or even 1 MiB are common)

1 MiB is a simple choice that works well on all those types of storage.  Yo=
u can retrieve more precise alignment tips from the SCSI Block Limits VPD p=
age, but tuning the image for one drive could leave it non-optimal if image=
 copied to another drive.

1 MiB may not be optimal for a RAID logical drive's stripe (with an "e") si=
ze, but that's a secondary concern to aligning to the strip size.


-----Original Message-----
From: grub-devel-bounces+elliott=3Dhp.com@gnu.org [mailto:grub-devel-bounce=
s+elliott=3Dhp.com@gnu.org] On Behalf Of Ulf Zibis
Sent: Sunday, November 04, 2012 6:39 AM
To: Andrey Borzenkov
Cc: help-grub@gnu.org; grub-devel@gnu.org
Subject: Re: How many sectors for GRUB 2


Am 04.11.2012 05:02, schrieb Andrey Borzenkov:
> =F7 Sat, 03 Nov 2012 23:37:41 +0100
> Ulf Zibis <Ulf.Zibis@gmx.de> =D0=C9=DB=C5=D4:
>
>> Am 03.11.2012 18:05, schrieb Andrey Borzenkov:
>>> core.img is the part that is installed in MBR gap, but it does not
>>> mean that it was this particular file. grub-install creates core.img
>>> in /boot/grub and embeds it in the same run, but it is also
>>> possible to directly use
>>>
>>> grub-mkimage -o /tmp/foo.img ...
>>> grub-bios-setup -c /tmp/foo.img ...
>>>
>>> You wanted to be absolutely safe and sure. The only way to be is to
>>> reinstall grub using grub-install.
>> You mean, after I would have shrinked th MBR gap?
> No, before. Then you can be more or less sure it is the same file.

Ah thanks. I now understand what you wanted to say.
My focus  was only the question on how to determine the size of the used by=
tes in the MBR gap, not=20
if they are exactly the same of /boot/grub/core.img.

>
>> That's the problem!
>> What will happen, if the gap is too small?
> grub-install will complaint and the only possibility will be to use
> block list (i.e. point boot sector directly to core.img on filesystem).
>
>> For that reason I *before* wanted to know how much space is needed.
>>
> To be honest, I do not understand what your goal is.

Well, after installing Windows 7 + Ubuntu on a new big (500 GB) harddisk, I=
 was "disgusted" about=20
the waste of 2048 sectors ahead the 1st partition, which I respect, that co=
uld be seen as nitpicking=20
;-) This lead me to the assumption, that GRUB could use more than 62 sector=
s of the MBR gap if=20
available, to avoid some kind of 2-step loading. Theoretically there could =
be a possibility to use=20
GRUB without any dependency on an existing Linux installation/partition on =
the disk.
My initial goal was to manually shrink the MBR gap to the "usual" 63 sector=
s to avoid this "waste".
A 2nd goal: reducing the size of my MBR+GRUB backup. As you know, installin=
g whatever Microsoft OS=20
will destroy that data. So why saving 1 MiB (=3D2048 sectors) if ~26 kB are=
 sufficient?
3rd: To my knowledge, some old OS, e.g. MS-DOS, require the old CHS alignme=
nt of sectors on the=20
disk, where the maximum for a cylinder is 63 sectors. I suspect, if it is p=
ossible to install MS-DOS=20
on a 2048-sector-aligned disk.
4th: the remaining space could be used for some other sophisticated purpose=
s. This is not of my=20
current interest, but theoretically may be for other people.

>> I tried:
>> your bootinfoscript
>> --> bootinfoscript.txt
>> your findgrub
>> --> findgrub.txt
>> Ubuntu's boot_info_script from Ubuntu Software Center
>> --> RESULTS.txt
>>
>> As you can see in the attachment, none of these provided the size of
>> the used bytes in MBR gap :-(
>>
> Yes, you are right. Hmm ... may be something to add. But it is not that
> trivial, it may also not be contiguous. Although I am not that sure how
> useful this information really is.

1.) see above.
2.) I had installed Ubuntu on a USB-pendrive. There the MBR gap was only 32=
 sectors (=3D16184 Bytes).=20
So I came to the assumption, that the hidden-sectors part of GRUB must be s=
maller than that, and the=20
core.img file in the file system must be 2nd part of the GRUB bootstrap. An=
d behind that, I wanted=20
to check out, if I could additionally install Windows by help of Bart PE on=
 the same pendrive, using=20
GRUB as boot manager.

@ developers:

I do not understand, why all this information must be grabbed by a complica=
ted error-prone script,=20
instead of providing a command, maybe like "grub-info".

-Ulf


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

