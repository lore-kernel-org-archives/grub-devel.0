Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSdBK-0005c4-8n
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 16:40:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSdBI-0005b5-SI
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:40:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSdBE-0005aU-Az
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:40:24 -0400
Received: from [199.232.76.173] (port=41724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSdBE-0005aR-7w
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:40:20 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:53749)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSdBD-0005wu-NF
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:40:20 -0400
Received: by bwz19 with SMTP id 19so2050352bwz.42
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 13:40:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=dqdZKTP6qRrTTD5EHItedABc4uNJmLO58yPK2kjzI7Y=;
	b=YjsxfIq/c1+PkU6KNkq3a/2dbflHmrSwwfaAK5THpzaxUfvjbYhRXms/st3Mqr///d
	KI0pZ78bUqOiJFtk3qEhF9CqFGFj1MEdb0z2F5O6YU32JlJcszDZxjPlMfMuzOMt5dms
	xftgkb/OG/SsLWveRe6dyXFJW0GG4wZHVQal0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FPW31CENsdHCy0+Loet9Y5K/+ULJtGX0U5XkJR3PaKW15/brBGHntjKBRqR/QSmxFH
	Cnfp0rWnBl0aRxbGVf3RIQo9QQ/5J1JN/49W5rA5XN01ElOfAkWe0MTrLRFbZNmkzCLp
	hMzm3dGjoLOAS0DDcbgM3vKoHjitM9O60/isY=
MIME-Version: 1.0
Received: by 10.204.71.82 with SMTP id g18mr3538248bkj.120.1248036018555; Sun, 
	19 Jul 2009 13:40:18 -0700 (PDT)
In-Reply-To: <1248035572.2519.34.camel@mj>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
	<20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
	<d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
	<d7ead6de0907190834o6a4ede59m3d1eae6ba490b688@mail.gmail.com>
	<1248033367.2519.11.camel@mj>
	<d7ead6de0907191323o7d2e8c0aidd75cad779d9af2a@mail.gmail.com>
	<1248035572.2519.34.camel@mj>
Date: Sun, 19 Jul 2009 22:40:18 +0200
Message-ID: <d7ead6de0907191340x2415c1cbi9c1e27522067c298@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] AFS fixes and improvements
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
X-List-Received-Date: Sun, 19 Jul 2009 20:40:25 -0000

> I prefer not to fix minor memory leaks by huge patches. =A0I have a patch=
,
> I just wanted to look at the possibility to use grub_kzalloc() and
> allocating data as part of the partition.
Well nested partition patch changes the way how partitions are handled
and fix for memory leak probably wouldn't stay long and will just
cause an unnecessary rediffing. I prefer to commit a big patch and
then look if memory leak remains and if it's the case fix the memory
leak
>
> Anyway, here is the preliminary version.
>
> Fix memory leak in grub_disk_close()
>
> =A0 =A0 =A0 =A0* kern/disk.c (grub_disk_close): Free disk->partition->dat=
a.
> =A0 =A0 =A0 =A0* partmap/acorn.c (acorn_partition_map_probe): Set data to=
 NULL.
> =A0 =A0 =A0 =A0* partmap/amiga.c (amiga_partition_map_iterate): Likewise.
> =A0 =A0 =A0 =A0* partmap/apple.c (apple_partition_map_iterate): Likewise.
> =A0 =A0 =A0 =A0* partmap/gpt.c (gpt_partition_map_iterate): Likewise. =A0=
We never
> =A0 =A0 =A0 =A0use it.
Wrong. It's used in grub-setup.c. I already stepped into this pitfall
myself. I'll check if  I actually sent the last version (same as in my
repo) of nested partition patch
> ---
> =A0kern/disk.c =A0 =A0 | =A0 =A03 +++
> =A0partmap/acorn.c | =A0 =A01 +
> =A0partmap/amiga.c | =A0 =A01 +
> =A0partmap/apple.c | =A0 =A01 +
> =A0partmap/gpt.c =A0 | =A0 =A02 +-
> =A05 files changed, 7 insertions(+), 1 deletions(-)
>
> diff --git a/kern/disk.c b/kern/disk.c
> index e463626..e6d6ab6 100644
> --- a/kern/disk.c
> +++ b/kern/disk.c
> @@ -338,6 +338,9 @@ grub_disk_close (grub_disk_t disk)
> =A0 /* Reset the timer. =A0*/
> =A0 grub_last_time =3D grub_get_time_ms ();
>
> + =A0if (disk->partition)
> + =A0 =A0grub_free (disk->partition->data);
> +
> =A0 grub_free (disk->partition);
> =A0 grub_free ((void *) disk->name);
> =A0 grub_free (disk);
> diff --git a/partmap/acorn.c b/partmap/acorn.c
> index 42fd61f..ef12043 100644
> --- a/partmap/acorn.c
> +++ b/partmap/acorn.c
> @@ -164,6 +164,7 @@ acorn_partition_map_probe (grub_disk_t disk, const ch=
ar *str)
> =A0 p->len =3D map[partnum].size;
> =A0 p->offset =3D 6;
> =A0 p->index =3D partnum;
> + =A0p->data =3D NULL;
> =A0 return p;
>
> =A0fail:
> diff --git a/partmap/amiga.c b/partmap/amiga.c
> index ffb807f..91289d4 100644
> --- a/partmap/amiga.c
> +++ b/partmap/amiga.c
> @@ -124,6 +124,7 @@ amiga_partition_map_iterate (grub_disk_t disk,
>
> =A0 =A0 =A0 part.offset =3D (grub_off_t) next * 512;
> =A0 =A0 =A0 part.index =3D partno;
> + =A0 =A0 =A0part.data =3D NULL;
> =A0 =A0 =A0 part.partmap =3D &grub_amiga_partition_map;
>
> =A0 =A0 =A0 if (hook (disk, &part))
> diff --git a/partmap/apple.c b/partmap/apple.c
> index fce2f2c..6d673ad 100644
> --- a/partmap/apple.c
> +++ b/partmap/apple.c
> @@ -146,6 +146,7 @@ apple_partition_map_iterate (grub_disk_t disk,
> =A0 =A0 =A0 part.len =3D grub_be_to_cpu32 (apart.blockcnt);
> =A0 =A0 =A0 part.offset =3D pos;
> =A0 =A0 =A0 part.index =3D partno;
> + =A0 =A0 =A0part.data =3D NULL;
>
> =A0 =A0 =A0 grub_dprintf ("partition",
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"partition %d: name %s, type %s, s=
tart 0x%x, len 0x%x\n",
> diff --git a/partmap/gpt.c b/partmap/gpt.c
> index d646d41..35a979d 100644
> --- a/partmap/gpt.c
> +++ b/partmap/gpt.c
> @@ -92,7 +92,7 @@ gpt_partition_map_iterate (grub_disk_t disk,
> =A0 =A0 =A0 =A0 =A0part.offset =3D entries;
> =A0 =A0 =A0 =A0 =A0part.index =3D i;
> =A0 =A0 =A0 =A0 =A0part.partmap =3D &grub_gpt_partition_map;
> - =A0 =A0 =A0 =A0 part.data =3D &entry;
> + =A0 =A0 =A0 =A0 part.data =3D NULL;
>
> =A0 =A0 =A0 =A0 =A0grub_dprintf ("gpt", "GPT entry %d: start=3D%lld, leng=
th=3D%lld\n", i,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(unsigned long long) part.=
start,
>
>
> --
> Regards,
> Pavel Roskin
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


