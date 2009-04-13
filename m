Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtGmM-0006iF-Kn
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 03:40:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtGmL-0006iA-2H
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:40:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtGmG-0006hj-BG
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:40:28 -0400
Received: from [199.232.76.173] (port=54649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtGmG-0006hg-7t
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:40:24 -0400
Received: from rv-out-0708.google.com ([209.85.198.241]:1577)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtGmF-0005pS-QC
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:40:24 -0400
Received: by rv-out-0708.google.com with SMTP id f25so2286478rvb.6
	for <grub-devel@gnu.org>; Mon, 13 Apr 2009 00:40:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=YYzEJGNThFP3N72owoYSROUoOiMkjMWZvTsWUUb5xU4=;
	b=Rsi5RlBA8yLyu01sOd+w7iZ5KJhbWE1nW8AGLH1/I0nM87rwu97CCBV7dev3+kXiC/
	dMZgqOnQSKT/gGq9+SAvOaABRVTxVobVDp3mQqidF2jObyuErLwk+grcphRWPQXRl0h8
	2Q1slMfUvdyWiZjF1Ltg47V+WETOgVLsOy/C8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=OW5/TQgucaEpbNWtUgvXE2lun6wFPyyLFrnW5N7qaKQOJnv/MrqPDXpn3HzJrAnuR9
	wzxM7oK4PN3aBZT371MaLN20RH9vmx1qxMC2m5uTE4SdqPDBk7q9FYJFon+4hSDZzZiG
	Ky+JRSemYrb/zvD04NEb/bU0vlKMtR8gAp3Cg=
MIME-Version: 1.0
Received: by 10.142.191.5 with SMTP id o5mr2512809wff.326.1239608422864; Mon, 
	13 Apr 2009 00:40:22 -0700 (PDT)
In-Reply-To: <20090412.235354.211857775.davem@davemloft.net>
References: <20090412.235354.211857775.davem@davemloft.net>
Date: Mon, 13 Apr 2009 17:40:22 +1000
Message-ID: <7abf96460904130040i4842c6earb0f1cc6929166ffa@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH]: grub: Add Sun partition support to grub-probe and 
	grub-fstest.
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
X-List-Received-Date: Mon, 13 Apr 2009 07:40:29 -0000

Hello

When you mention 'Sun Partition' what file-system are you specifying?

ZFS?
UFS?

On Mon, Apr 13, 2009 at 4:53 PM, David Miller <davem@davemloft.net> wrote:
>
> Should be self-explanatory, these tools will be used on sparc64 just
> like they are on i386-pc
>
> 2009-04-12 =A0David S. Miller =A0<davem@davemloft.net>
>
> =A0 =A0 =A0 =A0* conf/common.rmk (grub_probe_SOURCES): Add Sun partition =
module.
> =A0 =A0 =A0 =A0(grub_fstest_SOURCES): Likewise.
> ---
> =A0conf/common.rmk | =A0 =A05 +++--
> =A01 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/conf/common.rmk b/conf/common.rmk
> index b0a78b0..185779c 100644
> --- a/conf/common.rmk
> +++ b/conf/common.rmk
> @@ -19,7 +19,7 @@ grub_probe_SOURCES =3D util/grub-probe.c =A0 =A0 =A0 =
=A0\
> =A0 =A0 =A0 =A0fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c =A0 =A0 =A0=
 =A0 =A0\
> =A0 =A0 =A0 =A0fs/ufs.c fs/xfs.c fs/afs.c fs/tar.c =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 \
> =A0 =A0 =A0 =A0\
> - =A0 =A0 =A0 partmap/pc.c partmap/apple.c partmap/gpt.c =A0 =A0 =A0 =A0 =
=A0 =A0 =A0\
> + =A0 =A0 =A0 partmap/pc.c partmap/apple.c partmap/sun.c partmap/gpt.c\
> =A0 =A0 =A0 =A0kern/fs.c kern/env.c fs/fshelp.c =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0\
> =A0 =A0 =A0 =A0disk/raid.c disk/mdraid_linux.c disk/lvm.c grub_probe_init=
.c
>
> @@ -40,7 +40,8 @@ grub_fstest_SOURCES =3D util/grub-fstest.c util/hostfs.=
c util/misc.c =A0 =A0\
> =A0 =A0 =A0 =A0fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 =A0 =A0\
> =A0 =A0 =A0 =A0fs/ufs.c fs/xfs.c fs/afs.c fs/tar.c =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 \
> =A0 =A0 =A0 =A0\
> - =A0 =A0 =A0 kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c=
 =A0 =A0 \
> + =A0 =A0 =A0 kern/partition.c partmap/pc.c partmap/apple.c partmap/sun.c=
 =A0 =A0 \
> + =A0 =A0 =A0 partmap/gpt.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 \
> =A0 =A0 =A0 =A0kern/fs.c kern/env.c fs/fshelp.c disk/raid.c =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0\
> =A0 =A0 =A0 =A0disk/raid5_recover.c disk/raid6_recover.c =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 \
> =A0 =A0 =A0 =A0disk/mdraid_linux.c disk/dmraid_nvidia.c disk/lvm.c =A0 =
=A0 =A0 =A0 =A0 =A0 \
> --
> 1.6.2.3
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


