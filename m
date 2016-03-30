Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1alCZy-0000fz-OH
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2016 05:38:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44718)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1alCZq-0000ef-VU
	for grub-devel@gnu.org; Wed, 30 Mar 2016 05:38:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1alCZk-0005VU-Oj
	for grub-devel@gnu.org; Wed, 30 Mar 2016 05:38:14 -0400
Received: from mail-io0-x22e.google.com ([2607:f8b0:4001:c06::22e]:32859)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1alCZk-0005VN-Gm
	for grub-devel@gnu.org; Wed, 30 Mar 2016 05:38:08 -0400
Received: by mail-io0-x22e.google.com with SMTP id a129so56658403ioe.0
	for <grub-devel@gnu.org>; Wed, 30 Mar 2016 02:38:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=QG1p6kpJrU81CY4f6SniEatj9vDNM4Wn9vHtoM8xBw0=;
	b=wP7EbSfi6sgkKENif/EObVAYblAQS5r54bTPL1lSA2VsixDtMxjah6Xlpy9SGK1w0/
	t44zmS8G6iCD1jrcSrlGAOwkV018qX/Ysg+e7x6fNtkNEhhySUTb0i+lnlcD5j7GwRzO
	w9E8/CpNvf6qWGS0xMcxn77iz8aCxNuAFawkzIxpJusyEAbcpWoVI4wJkmVfy+orxXe7
	mCxz/AXqOwBoMXQoK2Q4QRD1IOXtonxKgh1aPfY5eHG3zTz3Gv+TDfWyA5nCp+UEhsi9
	OEo55By2eqDOetTPUFN+kcno2sHGOaTwJXDroT1Nung9YEGWGejZvyY/oJWjnfLbxv4Z
	Zpmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=QG1p6kpJrU81CY4f6SniEatj9vDNM4Wn9vHtoM8xBw0=;
	b=N8o71hymTwrVTNTM7yvUcrkK3I3RyHhFQuugpfUUsKJs2KT4xJrD3iiH19iE9Ml8Jg
	r0KPBF14/RS8l8dy9H3/7+WPSb8PCq1R+ASPfcfnJtsv07pAysV5nBb/qNiLQ9r8nWvr
	RQmJHMP4Pzmr8aW08WuN2bY2DOoQ9msJzAgTESTybW9ig/5qo/RkvpXILZTrTbnk868f
	3bz1Iu9sE1ZAqZs5xJ+JD7+A7LsLS143NYqDJF9cgr9OT/YyFEkZX5fqw77O64CSp1fe
	af03uGhm8jJtisS/in9GdoDjis5TFsoQDzQaKurpEq/HeC16zZ4800eN51+A8CCRsXTv
	SG5A==
X-Gm-Message-State: AD7BkJK1ot8CK9wVp+ESsCiqX0qgT+ZQj7Pv+kia6VD2ZTx8FXnx8tvFPj5WleyT9lGokhoaRR9Q6J0A4x4fAQ==
MIME-Version: 1.0
X-Received: by 10.107.157.70 with SMTP id g67mr7526965ioe.38.1459330687861;
	Wed, 30 Mar 2016 02:38:07 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Wed, 30 Mar 2016 02:38:07 -0700 (PDT)
In-Reply-To: <CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
Date: Wed, 30 Mar 2016 12:38:07 +0300
Message-ID: <CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22e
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
X-List-Received-Date: Wed, 30 Mar 2016 09:38:21 -0000

On Wed, Mar 30, 2016 at 11:47 AM, Ignat Korchagin <ignat@cloudflare.com> wr=
ote:
> Well the code was copied from handling unhashed subpackets and has
> same assumptions. I do agree that it does not handle arbitrary length
> data. But if you consider it wrong, it should be changed for both
> hashed and unhashed packets. Currently, for example, if the length of
> unhashed subpackets will be longer than READBUF_SIZE, the signature
> check will fail as well.
>

Yes, looking at RFC 4880, unhashed subpackets can exceed 4K. Still it
is no excuse for deliberately breaking what was correct.

Given that max size is just 64K, may be increasing READBUF_SIZE is the
simplest solution for now, as long as this is the only packet format
version supported anyway. It is of course possible to implement
running detection of keyid, but I'm not sure whether this is worse it.

Please also factor out keyid check in separate function too to avoid
code duplication.

Could you also add regression test with signature that did not work for you=
?

> On Wed, Mar 30, 2016 at 5:44 AM, Andrei Borzenkov <arvidjaar@gmail.com> w=
rote:
>>
>> 29.03.2016 22:02, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > Currently GRUB2 verify logic searches PGP keyid only in unhashed subpa=
ckets of PGP signature packet. As a result, signatures generated with GoLan=
g openpgp package (https://godoc.org/golang.org/x/crypto/openpgp) could not=
 be verified, because this package puts keyid in hashed subpackets and GRUB=
 code never initializes the keyid variable, therefore is not able to find "=
verification key" with id 0x0.
>> >
>> > diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
>> > index 166d0aa..dde37c4 100644
>> > --- a/grub-core/commands/verify.c
>> > +++ b/grub-core/commands/verify.c
>> > @@ -532,33 +532,15 @@
>> >
>> >      hash->write (context, &v, sizeof (v));
>> >      hash->write (context, &v4, sizeof (v4));
>> > -    while (rem)
>> > -      {
>> > -     r =3D grub_file_read (sig, readbuf,
>> > -                         rem < READBUF_SIZE ? rem : READBUF_SIZE);
>> > -     if (r < 0)
>> > -       goto fail;
>> > -     if (r =3D=3D 0)
>> > -       break;
>> > -     hash->write (context, readbuf, r);
>> > -     rem -=3D r;
>> > -      }
>> > -    hash->write (context, &v, sizeof (v));
>> > -    s =3D 0xff;
>> > -    hash->write (context, &s, sizeof (s));
>> > -    hash->write (context, &headlen, sizeof (headlen));
>> > -    r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
>> > -    if (r !=3D sizeof (unhashed_sub))
>> > +    if (rem > READBUF_SIZE)
>> > +      goto fail;
>>
>> This changes behavior. It accepted hashed subpackets of arbitrary length
>> before. If this was not appropriate, please explain why.
>>
>> > +    r =3D grub_file_read (sig, readbuf, rem);
>> > +    if (r !=3D rem)
>> >        goto fail;
>> >      {
>> >        grub_uint8_t *ptr;
>> >        grub_uint32_t l;
>> > -      rem =3D grub_be_to_cpu16 (unhashed_sub);
>> > -      if (rem > READBUF_SIZE)
>> > -     goto fail;
>> > -      r =3D grub_file_read (sig, readbuf, rem);
>> > -      if (r !=3D rem)
>> > -     goto fail;
>> > +
>> >        for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
>> >       {
>> >         if (*ptr < 192)
>> > @@ -581,6 +563,46 @@
>> >           keyid =3D grub_get_unaligned64 (ptr + 1);
>> >       }
>> >      }
>> > +    hash->write (context, readbuf, r);
>> > +    hash->write (context, &v, sizeof (v));
>> > +    s =3D 0xff;
>> > +    hash->write (context, &s, sizeof (s));
>> > +    hash->write (context, &headlen, sizeof (headlen));
>> > +    r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
>> > +    if (r !=3D sizeof (unhashed_sub))
>> > +      goto fail;
>> > +    if (keyid =3D=3D 0)
>> > +      {
>> > +        grub_uint8_t *ptr;
>> > +        grub_uint32_t l;
>> > +        rem =3D grub_be_to_cpu16 (unhashed_sub);
>> > +        if (rem > READBUF_SIZE)
>> > +       goto fail;
>> > +        r =3D grub_file_read (sig, readbuf, rem);
>> > +        if (r !=3D rem)
>> > +       goto fail;
>> > +        for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
>> > +       {
>> > +         if (*ptr < 192)
>> > +           l =3D *ptr++;
>> > +         else if (*ptr < 255)
>> > +           {
>> > +             if (ptr + 1 >=3D readbuf + rem)
>> > +               break;
>> > +             l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 19=
2;
>> > +             ptr +=3D 2;
>> > +           }
>> > +         else
>> > +           {
>> > +             if (ptr + 5 >=3D readbuf + rem)
>> > +               break;
>> > +             l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
>> > +             ptr +=3D 5;
>> > +           }
>> > +         if (*ptr =3D=3D 0x10 && l >=3D 8)
>> > +           keyid =3D grub_get_unaligned64 (ptr + 1);
>> > +       }
>> > +      }
>> >
>> >      hash->final (context);
>> >
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

