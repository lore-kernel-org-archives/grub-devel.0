Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYYFt-0001M3-D3
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 07:09:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51039)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYYFp-0001HP-Qk
	for grub-devel@gnu.org; Wed, 24 Feb 2016 07:09:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYYFl-00015E-SW
	for grub-devel@gnu.org; Wed, 24 Feb 2016 07:09:17 -0500
Received: from mail-io0-x232.google.com ([2607:f8b0:4001:c06::232]:33323)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYYFl-000155-Ni
	for grub-devel@gnu.org; Wed, 24 Feb 2016 07:09:13 -0500
Received: by mail-io0-x232.google.com with SMTP id z135so34395847iof.0
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 04:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=M7f2qK3f62aXp8TYAnQBflAmke65KU8BKBlBXgBNRRI=;
	b=QZrJF73DpdXrE8gPjquZbX8WFv22xSYit8yxCi2S+yUlNMRgVrUSOdm5Fl3DILHqMF
	FYW89EwE3ZXq5RMKtGlYrLVaFThlYafaVFbGcnRCvgmKeASZJWyxCc6YjArW/82iGsFM
	MqFLSROLecGfyA3UkZ4JOOHWF2ZZ74JCcRXYlgumGg8sXBk1id9qtcaqWpOOV42pU3jE
	MAyc7sRyFLs/NHmcGpbnOiizAncKyDGlLJZpUgStsJIQzQ5CjmBwsFQuDl+q/2dzXZ7w
	8wpbuIygL8RV/fhxgXhhtONZmy3QzJ07F+OLOLtxCb/e+zyBG9HJz+5TzbFwa+eJVuM2
	S40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=M7f2qK3f62aXp8TYAnQBflAmke65KU8BKBlBXgBNRRI=;
	b=ExQEdA4KP1msNQ6eZwFAUNWXB9fbCeYAS77uB58NdeWCnR3LrAYBGLjXZsYjMi4QMK
	gpoaYw6foQy4XiMYNKShGzJpuG2vX+MtxVWwbxI0OM2NZij2d4bKd9FmLhkstNjyTRZ9
	dImvPFb/eouX4Sj8KO//PSBOPYJbcyx75HgYqBFP4/RapN0lCuCBHGSXg8WzZ4DwrBw4
	pKpoZmEvrn8h9gixKWUU+sswxpxk8b4/DVd9lJHeBSII9JDr8Eah68g+ay3gvwF/Te3L
	OsrVhZZaBcm72Lx0vJOo8u9Yj/PnIG6xKgaoytAkoUPDjl/V9C2MSyc3zLMveUiqfYnh
	UzCQ==
X-Gm-Message-State: AG10YOQbDg3JVqK/+qhkTG/y94v/Ya5Psv9LwAFfLnZ7Abw6U7bp7fU2W9DVUmudEu0FNQJhaTTfnUniClWfeQ==
MIME-Version: 1.0
X-Received: by 10.50.55.71 with SMTP id q7mr20913443igp.27.1456315753338; Wed,
	24 Feb 2016 04:09:13 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Wed, 24 Feb 2016 04:09:13 -0800 (PST)
In-Reply-To: <20160224115921.GU1159@bivouac.eciton.net>
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com>
	<20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com>
	<20160224115921.GU1159@bivouac.eciton.net>
Date: Wed, 24 Feb 2016 15:09:13 +0300
Message-ID: <CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::232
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
X-List-Received-Date: Wed, 24 Feb 2016 12:09:19 -0000

On Wed, Feb 24, 2016 at 2:59 PM, Leif Lindholm <leif.lindholm@linaro.org> w=
rote:
> On Mon, Feb 22, 2016 at 07:56:25PM +0300, Andrei Borzenkov wrote:
>> 22.02.2016 17:02, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > On Mon, Feb 22, 2016 at 10:57:24AM +0300, Andrei Borzenkov wrote:
>> >> 19.02.2016 19:18, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> >>> Some disk types have allocation requirements beyond normal grub_mall=
oc.
>> >>> Add a function pointer to grub_disk_t and a wrapper function in
>> >>> kern/disk.c making use of that function if available, to enable thes=
e
>> >>> disk drivers to implement their own malloc.
>> >>
>> >> The problem is not (only) grub_disk_read_small(), but this part in
>> >> grub_disk_read:
>> >>
>> >>       if (agglomerate)
>> >>         {
>> >>           grub_disk_addr_t i;
>> >>
>> >>           err =3D (disk->dev->read) (disk, transform_sector (disk, se=
ctor),
>> >>                                    agglomerate << (GRUB_DISK_CACHE_BI=
TS
>> >>                                                    + GRUB_DISK_SECTOR=
_BITS
>> >>                                                    - disk->log_sector=
_size),
>> >>                                    buf);
>> >>
>> >> which reads directly into user supplied buffer. May be we can allocat=
e
>> >> contiguous cache block here but put pointers to multiple chunks insid=
e
>> >> it. Possible implementation is to have second layer of reference coun=
ted
>> >> memory blocks with cache entries containing pointer + offset into the=
m.
>> >
>> > Whoops!
>> >
>> > Understood.
>> >
>> > So how about merging the two concepts?
>> > Including a patch to go with (after) the previous two to catch any
>> > remaining unaligned accesses in grub_efidisk_readwrite().
>> > With this applied, I get no fixups from a normal Linux boot (linux +
>> > initrd), but see them when exploring filesystems from the command
>> > line.
>> >
>> > Whilst a bit clunky, this seems much short-term preferable to going
>> > back and redesigning the disk subsystem to understand that alignment
>> > matters. Although given the number of exceptions we seem to be
>> > amassing, that does not sound like a bad idea for future.
>> >
>>
>> Could you test attached patch with your alignment fixes on top. This
>> implements my idea of using shared buffers. Seems to work in naive testi=
ng.
>
> Testing this with a grub-mkstandalone image, I get:
>
> kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20
> kern/dl.c:649: module name: tar
> kern/dl.c:650: init function: 0x9ffb5b220
> kern/disk.c:217: Opening `memdisk'...
> kern/fs.c:56: Detecting tarfs...
>
> And then spectacular crash in UEFI due to an EL2 translation fault.
>

To be sure - is it with my patch alone or with your patches? If some
more patches are used - could you send exact diff to trunk to avoid
misunderstanding?

