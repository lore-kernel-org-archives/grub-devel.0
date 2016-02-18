Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWNGI-0004kO-5j
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 07:00:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46692)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aWNGE-0004hd-23
	for grub-devel@gnu.org; Thu, 18 Feb 2016 07:00:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aWNGB-00032C-PK
	for grub-devel@gnu.org; Thu, 18 Feb 2016 07:00:41 -0500
Received: from mail-ig0-x236.google.com ([2607:f8b0:4001:c05::236]:38271)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aWNGB-00031m-Hf
	for grub-devel@gnu.org; Thu, 18 Feb 2016 07:00:39 -0500
Received: by mail-ig0-x236.google.com with SMTP id y8so10857554igp.1
	for <grub-devel@gnu.org>; Thu, 18 Feb 2016 04:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=heeabMzIayXEEWg4l8Z9Z5fkr06jUSv181Q/MBnUZwc=;
	b=zV/+WEZpfEgXut8bAxWwH/QgY/jF1dsq32FfGzrmldkdqctjR3oxgnJTweZ5rE7qhd
	e8QCvDYpE2rBrwVZxXE6n5QxVMluGV52aiuRZMjFO+tirv6asrSKkEcgt2uBf8wZeubn
	Fk1ya+f35dN5BJqHqHS4QDgioHaNBFTVTyMjIuCioNpYfCEGCZler53CiOG2xf62eFOh
	idCtunWGNFkZ4m+2ueNmfXQhNdxR0yT/xYyuL79GJ4xjded9TWWly57/qPO0sotzf1v2
	C9vwNVp9AXkJDlcH7INe9JEchQUq2jx5EDP10kepwUGTPCfSieBABFWquT033fV745/u
	PHXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=heeabMzIayXEEWg4l8Z9Z5fkr06jUSv181Q/MBnUZwc=;
	b=X5qx5AHJFfEeCQtn+AVy1Fe1nPFoAa4igUiN1VRUkiqQQBeN2MWOEcrP9W2+5bRu6c
	lUISULlUBshn48WGBHmRtvvmgQfm0bgz6kr9www8T5fcpppLl4vXcS8soCLigVxWllzY
	o3HLFe0Fmj/ASVcwreXYNWDEK9WW6IRNfLLdEYCB0ePEc9mX3fL05EFf+UmTs9cwa4r1
	gakGw7OWZggnTPcAKe/udcovW0mDArzvDqRi51srlv7inS4MLOuaD3oNNT8QS4kZtbFS
	cmNr3fMjd2EfBjf03XB7i/rv1b7fTopA3KpmE7O4IGRrR+TbbCDNJyQsT0ymPSMXoFhE
	kjzg==
X-Gm-Message-State: AG10YOQUevNeqd/suFInjNdCXsKRyFWTv1oU+6dsjiNvCyqHGvtbXZS7o4E64XTObIgZxfhCoWNjtFmYoOx5OQ==
MIME-Version: 1.0
X-Received: by 10.50.50.144 with SMTP id c16mr2694847igo.82.1455796838799;
	Thu, 18 Feb 2016 04:00:38 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Thu, 18 Feb 2016 04:00:38 -0800 (PST)
In-Reply-To: <20160218102110.GF1159@bivouac.eciton.net>
References: <56C49E90.3070307@gmail.com>
	<1455738274-20469-1-git-send-email-leif.lindholm@linaro.org>
	<56C53C26.5000406@gmail.com>
	<20160218102110.GF1159@bivouac.eciton.net>
Date: Thu, 18 Feb 2016 15:00:38 +0300
Message-ID: <CAA91j0VBmzfvZRHH74dtbwTNgU94iUWdxboP45ztruxwfYPjqA@mail.gmail.com>
Subject: Re: [PATCH] efidisk: Respect block_io_protocol buffer alignment
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::236
Cc: Jeremy Linton <jeremy.linton@arm.com>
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
X-List-Received-Date: Thu, 18 Feb 2016 12:00:43 -0000

On Thu, Feb 18, 2016 at 1:21 PM, Leif Lindholm <leif.lindholm@linaro.org> w=
rote:
> On Thu, Feb 18, 2016 at 06:36:06AM +0300, Andrei Borzenkov wrote:
>> 17.02.2016 22:44, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > Returned from the OpenProtocol operation, the grub_efi_block_io_media
>> > structure contains the io_align field, specifying the minimum alignmen=
t
>> > required for buffers used in any data transfers with the device.
>> >
>> > Make grub_efidisk_readwrite() allocate a temporary buffer, aligned to
>> > this boundary, if the buffer passed to it does not already meet the
>> > requirements.
>> >
>> > Reported-by: Jeremy Linton <jeremy.linton@arm.com>
>> > ---
>> >
>> > This modified version is contained entirely within the efidisk driver.
>> > There is some excessive copying going on, but it removes the risk of
>> > the changes interfering with other disk drivers.
>> >
>> >  grub-core/disk/efi/efidisk.c | 37 ++++++++++++++++++++++++++++++++---=
--
>> >  1 file changed, 32 insertions(+), 5 deletions(-)
>> >
>> > diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk=
.c
>> > index 1c00e3e..901133f 100644
>> > --- a/grub-core/disk/efi/efidisk.c
>> > +++ b/grub-core/disk/efi/efidisk.c
>> > @@ -524,15 +524,42 @@ grub_efidisk_readwrite (struct grub_disk *disk, =
grub_disk_addr_t sector,
>> >  {
>> >    struct grub_efidisk_data *d;
>> >    grub_efi_block_io_t *bio;
>> > +  grub_efi_status_t status;
>> > +  grub_size_t io_align, num_bytes;
>> > +  char *aligned_buf;
>> >
>> >    d =3D disk->data;
>> >    bio =3D d->block_io;
>> >
>> > -  return efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio=
,
>> > -                bio->media->media_id,
>> > -                (grub_efi_uint64_t) sector,
>> > -                (grub_efi_uintn_t) size << disk->log_sector_size,
>> > -                buf);
>> > +  /* Set alignment to 1 if 0 specified */
>> > +  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
>>
>> We probably should sanity check that it is power of two in
>> grub_efidisk_open.
>
> The UEFI specification says:
> "IoAlign values of 0 and 1 mean that the buffer can be placed anywhere
> in memory. Otherwise, IoAlign must be a power of 2, and the
> requirement is that the start address of a buffer must be evenly
> divisible by IoAlign with no remainder."
>
> So we certainly could sanity check it, but what's the fallback if
> firmware presents an invalid value? Scream loudly that things are
> likely to break and then bail out, or silently round up to the
> nearest power of two?
>

grub_efidisk_open() fails if sector size is bad, I guess we should
follow the suite. Please also add alignment print to grub_dprintf
there.

It may be interesting to optionally keep stats how often we hit
non-aligned buffer. I wonder what alignment requirement your system
has - is it sector size?

> Of the two, the former seems more palatable.
>
>> > +  num_bytes =3D size << disk->log_sector_size;
>> > +
>> > +  if ((unsigned long) buf & (io_align - 1))
>>
>> grub_addr_t?
>
> Yeah, sorry, got lost in refactoring.
>
>> > +    {
>> > +      aligned_buf =3D grub_memalign (io_align, num_bytes);
>> > +      if (! aligned_buf)
>> > +   return GRUB_EFI_OUT_OF_RESOURCES;
>> > +      if (wr)
>> > +   grub_memcpy (aligned_buf, buf, num_bytes);
>> > +    }
>> > +  else
>> > +    {
>> > +      aligned_buf =3D buf;
>> > +    }
>> > +
>> > +  status =3D  efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks)=
, bio,
>> > +                   bio->media->media_id, (grub_efi_uint64_t) sector,
>> > +                   (grub_efi_uintn_t) num_bytes, aligned_buf);
>> > +
>> > +  if ((unsigned long) buf & (io_align - 1))

And here too of course.

>> > +    {
>> > +      if (!wr)
>> > +   grub_memcpy (buf, aligned_buf, num_bytes);
>> > +      grub_free (aligned_buf);
>> > +    }
>> > +
>> > +  return status;
>> >  }
>> >
>> >  static grub_err_t
>> >

