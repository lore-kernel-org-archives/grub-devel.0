Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7e0N-0004vU-Kr
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 18:50:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7e0L-0004tB-1w
	for grub-devel@gnu.org; Mon, 09 Nov 2009 18:50:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7e0G-0004nu-43
	for grub-devel@gnu.org; Mon, 09 Nov 2009 18:50:36 -0500
Received: from [199.232.76.173] (port=52515 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7e0F-0004nj-Ta
	for grub-devel@gnu.org; Mon, 09 Nov 2009 18:50:31 -0500
Received: from mail-fx0-f225.google.com ([209.85.220.225]:35359)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1N7e0F-0002KS-Ce
	for grub-devel@gnu.org; Mon, 09 Nov 2009 18:50:31 -0500
Received: by fxm25 with SMTP id 25so1473381fxm.26
	for <grub-devel@gnu.org>; Mon, 09 Nov 2009 15:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=qCPiOSqxgJGWHim9Fdjw5/W1nz163KRFeKUGhD4mj68=;
	b=hJyILLCnvNMtAi2BhF2ZUDe6RUPT91Rlcg0VfGumPehmDx7TT00MsBrlfq2P1JJiL2
	8wh7tD+lnCWL3BPiGk2Bc5EbO6uAJ1stHU3pdJeyDXOODa2/i+qSYv4jgSv6s84Bpzca
	K6ujv6dbByXpfmkSHhMGQegI1PCuB4N6bxePo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gfzg8019Qt8d7rS94iVvqmlk51CROh/HGyWdhPzrhBPQBZlkOuz/HhGwm2QyCQJmdf
	qwBEIahw7GzJ0EU0uDafhytv++40L/YKWLpjvvaSQZ6FrXgFZLxentwNHj2PAIi+lR6i
	sXdzi9c0z5islikIzIJNJ2xC8N03p0rxeR284=
MIME-Version: 1.0
Received: by 10.239.184.150 with SMTP id y22mr922727hbg.21.1257810630322; Mon, 
	09 Nov 2009 15:50:30 -0800 (PST)
In-Reply-To: <4AF8A12B.1030908@griffin.net>
References: <4AF85568.7080105@duboucher.eu>
	<ca0f59980911091036n36a74f10r12fbe67434eeaf8d@mail.gmail.com>
	<4AF86387.7090307@gmail.com>
	<ca0f59980911091049u2114ac5ft5bcf17178a3d2b77@mail.gmail.com>
	<4AF885EE.7000709@duboucher.eu> <4AF88AEF.8010102@gmail.com>
	<4AF88D14.2030108@duboucher.eu> <20091109220654.GA22226@thorin>
	<4AF89BC1.5040608@duboucher.eu> <4AF8A12B.1030908@griffin.net>
Date: Mon, 9 Nov 2009 17:50:30 -0600
Message-ID: <2e59e6970911091550l7b1d6f87r240c1dbe7de11ec1@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Imminent bugfix release (1.97.1)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2009 23:50:37 -0000

> Hello,
>
> I'd be concerned about (s1 !=3D s2). =C2=A0Depending on how efficiently t=
his
> compiles, could not branch prediction make this faster for match vs. not
> match, etc?. =C2=A0I'd be worried about all the ways (and future ways) co=
mpilers
> might help us and introduce time differences.

I was avoiding suggesting new conditionals for that reason, but didn't
see the one already there.  Good find.

>
> I'd feel most comfortable with the time delay, but why not stick to compl=
ete
> artithmetic?

I agree.  But I think you've inverted the return value (strcmp returns
0 on perfect match).

>
>
> int i;
> int acc =3D 0;
>
> for(i=3D0;i<MAX_LEN;i++,s1++,s2++)
> {
> =C2=A0 acc |=3D (*s1 ^ *s2);
>
> =C2=A0 if (*s1 =3D=3D 0)
> =C2=A0 =C2=A0 =C2=A0break;
> }
>
> return (acc =3D=3D 0);
>
>
> Also, these strcmp functions don't properly return < or >. =C2=A0Just =3D=
 / !=3D.
> =C2=A0However, my context being so new is quite limited.
>
>
> Darron
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


