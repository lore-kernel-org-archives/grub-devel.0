Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MURUn-0000z9-EC
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 16:36:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MURUk-0000v4-DQ
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:35:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MURUf-0000ov-DU
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:35:57 -0400
Received: from [199.232.76.173] (port=46052 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MURUe-0000oM-W9
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:35:53 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:45544)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MURUe-0006HW-6a
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:35:52 -0400
Received: by bwz17 with SMTP id 17so635885bwz.42
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 13:35:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vqLS6Ur1bCqnClHx2+h63iiih0QuoxYXaxwmmqinV6Y=;
	b=CpuDoU16lpD8uS/hPQ+rFFnPUm4xBuy36u0qu+Numu+ruoy+Ndg4Tjs1UfplYGh56f
	JyMi5yfg8D6pBXvn5jDxg00L5V0vy+dlfjHGoi0tEsK8pGvya2yKT9HgB+AEsYU+rIfR
	BlZIY4J8kKvUGfScr/NcoSaVhyBLZWH8IAib4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ShCJIOfx1xvBYtUSreiHtHFbGPxku0R5XfnBLlzevO9nUTMWHBgl//GZkhXz5kksWs
	YeG6sJnKXy9Vz086suy/m2PKog/PssNg2zHYf/sEwCSNyREPOktB+DYyFgNGhkKFLSIE
	cfNPtN1QqTg0GJRVp1HfJrpWVH3vwPg/34Tbg=
MIME-Version: 1.0
Received: by 10.204.97.204 with SMTP id m12mr109245bkn.185.1248467746020; Fri, 
	24 Jul 2009 13:35:46 -0700 (PDT)
In-Reply-To: <1248465392.6620.10.camel@mj>
References: <1248454704.3510.67.camel@fz.local> <1248465392.6620.10.camel@mj>
Date: Fri, 24 Jul 2009 22:35:46 +0200
Message-ID: <d7ead6de0907241335i63b73f63n50a4cf0e12b8f4d3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Fri, 24 Jul 2009 20:35:59 -0000

Hello
>> This patch fixes it, but probable there's a better fix.
>
> We could require that all references to extended partitions are only
> considered if they lead to a sector after the one currently being
> processed.
I already thought about this and spoke about it on IRC. Unfortunately
backward pointers do exist. I had it few years ago when I used
diskdrake. It put the logical partition at the end of the chain even
if partition itself was in the middle of the disk. I don't know if it
still has this behaviour but partition schemes have sometimes tendency
to stay a long time. I don't like they idea of user not being able to
boot his mandriva or some partitions not being accessible.
A big problem with pc partitions is that AFAIK there is no normative
standard for it, only descriptive documents
>
> Actually, no partition table should point to any partition (extended or
> not) in an earlier sector, but it's enough to exclude backward links
> between extended partitions to break the loop.
>
> ChangeLog:
>
> =A0 =A0 =A0 =A0* partmap/pc.c (pc_partition_map_iterate): Only allow refe=
rences
> =A0 =A0 =A0 =A0to subsequent sectors in extended partition entries.
> ---
> =A0partmap/pc.c | =A0 =A08 +++++++-
> =A01 files changed, 7 insertions(+), 1 deletions(-)
>
> diff --git a/partmap/pc.c b/partmap/pc.c
> index 6f68ecf..cd119c0 100644
> --- a/partmap/pc.c
> +++ b/partmap/pc.c
> @@ -208,7 +208,13 @@ pc_partition_map_iterate (grub_disk_t disk,
>
> =A0 =A0 =A0 =A0 =A0if (grub_pc_partition_is_extended (e->type))
> =A0 =A0 =A0 =A0 =A0 =A0{
> - =A0 =A0 =A0 =A0 =A0 =A0 p.offset =3D pcdata.ext_offset + grub_le_to_cpu=
32 (e->start);
> + =A0 =A0 =A0 =A0 =A0 =A0 grub_disk_addr_t new_offset;
> +
> + =A0 =A0 =A0 =A0 =A0 =A0 /* Only allow references subsequent sectors */
> + =A0 =A0 =A0 =A0 =A0 =A0 new_offset =3D pcdata.ext_offset + grub_le_to_c=
pu32 (e->start);
> + =A0 =A0 =A0 =A0 =A0 =A0 if (new_offset <=3D p.offset)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 continue;
> +
> =A0 =A0 =A0 =A0 =A0 =A0 =A0if (! pcdata.ext_offset)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0pcdata.ext_offset =3D p.offset;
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


