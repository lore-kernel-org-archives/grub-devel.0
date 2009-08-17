Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md3IR-0002ap-4O
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 10:34:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md3IO-0002Yl-NN
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:34:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md3IK-0002VK-8l
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:34:48 -0400
Received: from [199.232.76.173] (port=47656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md3IJ-0002Ux-Rx
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:34:44 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:59648)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md3IJ-0001sv-F4
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:34:43 -0400
Received: by bwz18 with SMTP id 18so2232331bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 07:34:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rjhazelvssPNz8mUx+m1x9gci6QXuW0XO3RM3qjSZA4=;
	b=Z+CBmHDYBSbSlsS0khMOwPl2ZAT2nw+6j8ol0yUkcEEeMNf3lvjHO2IURh/Fd1RWAz
	4NJ5eUwg8gGQ5zr9R9gnPEUoOgixwIkzF3gKElD87LdVUvY9VMQw+sUzR/qtK4S80Z4L
	88C4aO6lasEKL18g+fIiA7tPIUzGcWBcxG9yE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Eknqjeg12blJljF06Lz5I2mCbkIvmbaAIjd0USMQTDnVbIJh8cuNgNYGEh20F//jDD
	CiR3lEIFErwgFZNlWRTtpdj5FXM8dgMpe6SJ+J489eYZTr4ZZAev+e6DaJGWuu5UC4yW
	iFfO81ucyvEYRrP5UP9BPZ68XhmveXaYDXRoM=
MIME-Version: 1.0
Received: by 10.204.39.210 with SMTP id h18mr2745012bke.63.1250519682060; Mon, 
	17 Aug 2009 07:34:42 -0700 (PDT)
In-Reply-To: <20090817140657.GP32551@thorin>
References: <d7ead6de0906110851w2c309341p9f7dc20e9f82228f@mail.gmail.com>
	<d7ead6de0907161352n34fa7ce6se64416fead1a7b02@mail.gmail.com>
	<20090802220236.GG15139@thorin>
	<d7ead6de0908021509v52a5aae7s34c55f25bbea6b35@mail.gmail.com>
	<20090802222505.GI15139@thorin>
	<d7ead6de0908021544n7f11494aud56ff65b07d2d43e@mail.gmail.com>
	<20090804201512.GA15811@thorin>
	<d7ead6de0908170600p418e4badu885a8245f2c33ce1@mail.gmail.com>
	<20090817140657.GP32551@thorin>
Date: Mon, 17 Aug 2009 16:34:41 +0200
Message-ID: <d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Mon, 17 Aug 2009 14:34:49 -0000

On Mon, Aug 17, 2009 at 4:06 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 17, 2009 at 03:00:52PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Rediff and few fixes
>
> Please note that after what we discussed on IRC, we need to find a soluti=
on
> that wouldn't make boot time increase linearly with the number of filesys=
tems
> or partmaps GRUB supports.
>
It probe time scales linearly no matter what we do. Fortunately with
disk cache few first sectors are read and checked for different
signatures which is fast. As for module autoload with search patch it
doesn't happen except in the failure to access requested device.
> I really think supporting every sort of combination is too extreme. =A0Fo=
r
> example who would want an msdos/msdos chain? =A0OpenSolaris creates one, =
but
> it's a false positive.
>
minix does it and it's not a false positive.
> The overall idea *is* nice. =A0Some combinations (e.g. msdos/bsd) are cle=
aner
> this way, but supporting everything doesn't scale well.
AFAIK no partmap goes beyond first 16K for signature checking. Time
for signature checking can be neglected and 16K would be read for
filesystem probe too. Additionally e.g. (hd0,1) is probed for
subpartitions only if (hd0,1,X) is requested or we're scanning through
partitions. In last case we're likely to fsprobe partition anyway so
it doesn't create any overhead
>
> Perhaps we can explicitly list which combinations make sense? =A0So when =
an
> msdos label is found, its partitions are probed for bsd labels too, but n=
ot
> for msdos labels again, etc.
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


