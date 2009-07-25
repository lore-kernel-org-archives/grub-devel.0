Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUenn-0007qI-KI
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 06:48:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUeni-0007nz-6P
	for grub-devel@gnu.org; Sat, 25 Jul 2009 06:48:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUenc-0007ly-8O
	for grub-devel@gnu.org; Sat, 25 Jul 2009 06:48:25 -0400
Received: from [199.232.76.173] (port=52210 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUenb-0007la-SB
	for grub-devel@gnu.org; Sat, 25 Jul 2009 06:48:19 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:52219)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUena-0003Hl-LH
	for grub-devel@gnu.org; Sat, 25 Jul 2009 06:48:19 -0400
Received: by bwz17 with SMTP id 17so897628bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 03:48:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=tOK9pUQrM9pGcIZeUjonPu7a4TxBWcd76clkoKVyQHg=;
	b=G+mHvJOvv/GJudd9EI+RDAVxJY2EifDUkpwEgu3rlBJU4u4dbL06BekZcaT9tGidOH
	KNx/sFiaKJzG9ZKRvbjvIl34dnDd6e2QkktdnKMKTYcKvwChXzvt42IhplBAXC0ayoDL
	Gdm0UNgURTnxj/Ef93asLmHV7kSmyxUoMkBZE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kemobka6jEPP1LVaT2ggOkF/felLvf77Sq7prAcZiL0SxbvsRsP1htsXLu3Qe3c6bW
	+PO86pyvbXF9uOp/5WO4oQWOngQ0GPBqZT4Pcmy5s+rp3ilcB1vmUdm1eex3kUZJHHcc
	mdVbvCVEZTRi05O+eTLqPKGKrYb2c6COv0gYE=
MIME-Version: 1.0
Received: by 10.204.64.136 with SMTP id e8mr759110bki.46.1248518897748; Sat, 
	25 Jul 2009 03:48:17 -0700 (PDT)
In-Reply-To: <1248469425.6620.29.camel@mj>
References: <1248454704.3510.67.camel@fz.local> <1248465392.6620.10.camel@mj>
	<d7ead6de0907241335i63b73f63n50a4cf0e12b8f4d3@mail.gmail.com>
	<1248469425.6620.29.camel@mj>
Date: Sat, 25 Jul 2009 12:48:17 +0200
Message-ID: <d7ead6de0907250348k5f622682r5fcd4ced0dda5901@mail.gmail.com>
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
X-List-Received-Date: Sat, 25 Jul 2009 10:48:27 -0000

On Fri, Jul 24, 2009 at 11:03 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Fri, 2009-07-24 at 22:35 +0200, Vladimir 'phcoder' Serbinenko wrote:

> This is still allowed:
>
> MBR =A0----------------> =A0Ext
> =A0 =A0 =A0 =A0Logical =A0<-----/
AFAIK this isn't even possible since e->start is unsigned and
references to logical partitions from ext label are relative to
position of ext while ext->ext reference are relative to the first
position of ext.
>
> This is what I want to forbid:
>
> MBR =A0----------------> =A0Ext
> =A0 =A0 =A0 =A0 =A0 =A0 Ext =A0<----/
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0\--------------> =A0Logical
>
> I don't think any tool would create that insanity.
>
If I remember correctly DiskDrake created something like
MBR----------------> Ext --> Logical

\-------------------------------------------------->Ext -----> Logical
                                                 Ext<----------------------=
--/
                                                   \----->Logical
>> A big problem with pc partitions is that AFAIK there is no normative
>> standard for it, only descriptive documents
>
> Yes, it's a typical "industry standard" :-(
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


