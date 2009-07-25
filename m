Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUkXi-0006Te-6V
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:56:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUkXf-0006QA-QO
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:56:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUkXb-0006I5-9T
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:56:15 -0400
Received: from [199.232.76.173] (port=38802 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUkXa-0006Hj-Sq
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:56:10 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:62479)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUkXa-0002X4-9z
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:56:10 -0400
Received: by fxm12 with SMTP id 12so1538338fxm.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 09:56:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=W6K3hXOCKnDAtw3qkUuE4gPgEYeSinJMtqR+clvMZHA=;
	b=wLqW5IP6WC30Tzr0pHdnWzMeezEni1RmX0wCOYDr2+69U4rg5o/Q3+jNyGtyX+uwYx
	7MNedcBi717tBtZblxrjkXJKaMgPmx313Hv+DUIorPivViZ8RSBT+CtDzkBbUK5T6Nzf
	5+riw1isgTUtXxYQwn+u/uKEBWRwhe+PdaPuU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=B+ynjAmQ+BiJwhB99PsU9dUwujlnIgV+3Yvz3eat3tgt0T9PDb46MpmL+648S0aUk3
	6m97CQf965/CiPAeQfTxKSbKMcxaYlGIaXR2YqLOpZJ+KqdjWND9oI0VE3x8BWAeEH0Y
	b3FqQJdbHL0+tkKWv11rNAgtU2vo4JGeBXOn0=
MIME-Version: 1.0
Received: by 10.204.59.145 with SMTP id l17mr1071024bkh.28.1248540969053; Sat, 
	25 Jul 2009 09:56:09 -0700 (PDT)
In-Reply-To: <20090725163636.GL12326@thorin>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <20090725163636.GL12326@thorin>
Date: Sat, 25 Jul 2009 18:56:09 +0200
Message-ID: <d7ead6de0907250956j10e12acbl90c868c443bd6496@mail.gmail.com>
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
X-List-Received-Date: Sat, 25 Jul 2009 16:56:16 -0000

On Sat, Jul 25, 2009 at 6:36 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jul 24, 2009 at 09:24:31PM +0200, Felix Zielcke wrote:
>> + =A0loop =3D 0;
>> + =A0while (loop < 100000)
>> [...]
>> + =A0if (loop =3D=3D 100000)
>> + =A0 =A0return grub_error (GRUB_ERR_BAD_PART_TABLE, "Corrupted partitio=
n table found.");
>
> What does this 100000 represent? =A0It looks like heuristic, but I'm miss=
ing
> some context (I'm not familiar with extended partition layout).
It is a heuristic.It's a number bigger than highest number of "sane"
partitions but an amount of iteration which a computer can handle
easily.
I know that it's an arbitrary limit butusing a correct algorithm (e.g.
record all visited extended partitions offsets) would take place
almost uselessly and other solutions risk to have other problems (as
"invisible" partitions)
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


