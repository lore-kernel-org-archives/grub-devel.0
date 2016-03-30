Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1alBmn-0002Co-BO
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2016 04:47:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33380)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1alBmh-0002A8-75
	for grub-devel@gnu.org; Wed, 30 Mar 2016 04:47:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1alBmf-0001Hi-UT
	for grub-devel@gnu.org; Wed, 30 Mar 2016 04:47:27 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:33147)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1alBmf-0001HW-PR
	for grub-devel@gnu.org; Wed, 30 Mar 2016 04:47:25 -0400
Received: by mail-yw0-x22e.google.com with SMTP id h65so49917995ywe.0
	for <grub-devel@gnu.org>; Wed, 30 Mar 2016 01:47:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=7WHzlFCi1HUA54mVUPPI+5FEg5hxaTW59g2D7o3xMwA=;
	b=lLqMFZJtBdc36T6ETTXdrvWFhJgi428u99UtLjZ75AGiPqCY37ENdMdXogg8UHiM6N
	PNyw/mkfDDywNBGmjjJy7GZYzVK/f/FyuQaR3pzqLsoTCxZI1kD3HEhDqdJSyi/L0oAO
	5le1WY6snz5Hi7z1froLjBCqwCDIs+wc4zJbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=7WHzlFCi1HUA54mVUPPI+5FEg5hxaTW59g2D7o3xMwA=;
	b=irnWnyzr8X45ljIBGVGWv0KUHHpKgyuVOg05m7FnyhxAEemICYD9uGTWCMloUGNRv6
	TyV7ktpBSaYZdI8PpXH215oikEzGJTgZN6O49IEUc4EUSUV5N8qv2yslkE8vi/pw6pLx
	eZhdI6sthlfNDIkN6Wscvw2Dn2Dm+EslRSaUEuupyrmw5kcaNs7co7IIoOcJIC9j0e3f
	5jQRGalWmRncvB2b4gXKVewydL7zV7s2djsXOZB5JW0dqDM+GFeAXRuWhLNU8sYy/Kfp
	h97S3K5u6IGX4R4teV/KiLmdRrw4+nuMglULjqwIquUVu8E4CM3p61yMIVANcdDQNavy
	3AVA==
X-Gm-Message-State: AD7BkJIs7r2VSCa598hIIg08ratKOfXRpNXewxskKmFmypo4CC+4Q1XXekvsR5XI12KzZCP0uPmrdeBaztelTOf1
MIME-Version: 1.0
X-Received: by 10.129.158.83 with SMTP id v80mr3644395ywg.193.1459327645240;
	Wed, 30 Mar 2016 01:47:25 -0700 (PDT)
Received: by 10.129.153.216 with HTTP; Wed, 30 Mar 2016 01:47:25 -0700 (PDT)
In-Reply-To: <56FB59AD.9020804@gmail.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
Date: Wed, 30 Mar 2016 09:47:25 +0100
Message-ID: <CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Wed, 30 Mar 2016 08:47:32 -0000

Well the code was copied from handling unhashed subpackets and has
same assumptions. I do agree that it does not handle arbitrary length
data. But if you consider it wrong, it should be changed for both
hashed and unhashed packets. Currently, for example, if the length of
unhashed subpackets will be longer than READBUF_SIZE, the signature
check will fail as well.

On Wed, Mar 30, 2016 at 5:44 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
>
> 29.03.2016 22:02, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Currently GRUB2 verify logic searches PGP keyid only in unhashed subpac=
kets of PGP signature packet. As a result, signatures generated with GoLang=
 openpgp package (https://godoc.org/golang.org/x/crypto/openpgp) could not =
be verified, because this package puts keyid in hashed subpackets and GRUB =
code never initializes the keyid variable, therefore is not able to find "v=
erification key" with id 0x0.
> >
> > diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
> > index 166d0aa..dde37c4 100644
> > --- a/grub-core/commands/verify.c
> > +++ b/grub-core/commands/verify.c
> > @@ -532,33 +532,15 @@
> >
> >      hash->write (context, &v, sizeof (v));
> >      hash->write (context, &v4, sizeof (v4));
> > -    while (rem)
> > -      {
> > -     r =3D grub_file_read (sig, readbuf,
> > -                         rem < READBUF_SIZE ? rem : READBUF_SIZE);
> > -     if (r < 0)
> > -       goto fail;
> > -     if (r =3D=3D 0)
> > -       break;
> > -     hash->write (context, readbuf, r);
> > -     rem -=3D r;
> > -      }
> > -    hash->write (context, &v, sizeof (v));
> > -    s =3D 0xff;
> > -    hash->write (context, &s, sizeof (s));
> > -    hash->write (context, &headlen, sizeof (headlen));
> > -    r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
> > -    if (r !=3D sizeof (unhashed_sub))
> > +    if (rem > READBUF_SIZE)
> > +      goto fail;
>
> This changes behavior. It accepted hashed subpackets of arbitrary length
> before. If this was not appropriate, please explain why.
>
> > +    r =3D grub_file_read (sig, readbuf, rem);
> > +    if (r !=3D rem)
> >        goto fail;
> >      {
> >        grub_uint8_t *ptr;
> >        grub_uint32_t l;
> > -      rem =3D grub_be_to_cpu16 (unhashed_sub);
> > -      if (rem > READBUF_SIZE)
> > -     goto fail;
> > -      r =3D grub_file_read (sig, readbuf, rem);
> > -      if (r !=3D rem)
> > -     goto fail;
> > +
> >        for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
> >       {
> >         if (*ptr < 192)
> > @@ -581,6 +563,46 @@
> >           keyid =3D grub_get_unaligned64 (ptr + 1);
> >       }
> >      }
> > +    hash->write (context, readbuf, r);
> > +    hash->write (context, &v, sizeof (v));
> > +    s =3D 0xff;
> > +    hash->write (context, &s, sizeof (s));
> > +    hash->write (context, &headlen, sizeof (headlen));
> > +    r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
> > +    if (r !=3D sizeof (unhashed_sub))
> > +      goto fail;
> > +    if (keyid =3D=3D 0)
> > +      {
> > +        grub_uint8_t *ptr;
> > +        grub_uint32_t l;
> > +        rem =3D grub_be_to_cpu16 (unhashed_sub);
> > +        if (rem > READBUF_SIZE)
> > +       goto fail;
> > +        r =3D grub_file_read (sig, readbuf, rem);
> > +        if (r !=3D rem)
> > +       goto fail;
> > +        for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
> > +       {
> > +         if (*ptr < 192)
> > +           l =3D *ptr++;
> > +         else if (*ptr < 255)
> > +           {
> > +             if (ptr + 1 >=3D readbuf + rem)
> > +               break;
> > +             l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192=
;
> > +             ptr +=3D 2;
> > +           }
> > +         else
> > +           {
> > +             if (ptr + 5 >=3D readbuf + rem)
> > +               break;
> > +             l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> > +             ptr +=3D 5;
> > +           }
> > +         if (*ptr =3D=3D 0x10 && l >=3D 8)
> > +           keyid =3D grub_get_unaligned64 (ptr + 1);
> > +       }
> > +      }
> >
> >      hash->final (context);
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

