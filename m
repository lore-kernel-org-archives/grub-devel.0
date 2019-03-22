Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7FfC-0001Jn-Un
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 04:36:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42086)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h7FfA-0001J2-1B
	for grub-devel@gnu.org; Fri, 22 Mar 2019 04:36:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h7Ff8-0001EM-Ue
	for grub-devel@gnu.org; Fri, 22 Mar 2019 04:36:27 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232]:43131)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jesusdf@gmail.com>) id 1h7Ff8-0001Bu-IW
	for grub-devel@gnu.org; Fri, 22 Mar 2019 04:36:26 -0400
Received: by mail-lj1-x232.google.com with SMTP id f18so1295934lja.10
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 01:36:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=hstIXkT+XTsOZf0A6dQUk+W4CDSk6mktj7oAOyzMPKo=;
	b=gX/u9FPjDN8tF/DbYY0hFMK/62WUVb29wgyrd4i6vC0xNNj6jTx799xbXXkd0JoBg7
	vd0LNu4xDi8ZWNCA4sMznybsQpj4aft+n9LTidjiSZyvikIE4DJQPiKk8hEuNAmWZAs9
	6zo0nY/di4Er1f6zsaLW5Rf2baKegJEWl+itAnq1PYgf72CItn+9LF5G6QeTX0S5wdfm
	AKqpPLCk6CG4K5GS5Uy9k0gUmRTeb5a4FzaSbYAxo3a2JATU2HNStT8Z4Q2Wt4T48RET
	d0aqhZ8Iu9ukcsZqrEwmw7x2AT2qBXT8KSgzb2tx0Iebgsvw0ckyqNJmlM8ohZ8UsiJJ
	g6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=hstIXkT+XTsOZf0A6dQUk+W4CDSk6mktj7oAOyzMPKo=;
	b=PqrHg4V0Cxn4x6b7FTzoMNTFePyOjw72YIb9pzdBFEKvC4ZkW10axuJN2xZ/utePzN
	Zcz8ZbxddZHCWOuuj+XRfJo8C8atXswv1L+H31HgzOZJQSCbHwtOrb/w5E4b3MP+WSfk
	7HP3BUXY2FO679nGb0+7H3JZi9lZ+bsgvQFNEcJSvD5LeLHZqscURLVSMW6cg+Gmwy1W
	kgKQu+5QhXHYmYPV4E3ARquQMqZAZAw0JA1HXwoE/Hp5CYv+PPz0UlvmgVF1FqGlgVkp
	w2p4VEPiE6lXfzU76ysU6ZqXywe8rxJth8D1Pfh6NWe1tapHZWa9Tx11w69nMLOt4808
	9pXQ==
X-Gm-Message-State: APjAAAWiXJCblUi6eIoUk6E2JNAbK0ScFqQo5Tw/qFtc8G4UUMeppFXl
	8ltoEppH125Iinhu1z+4+oubjy6I/cQqzRopk84=
X-Google-Smtp-Source: APXvYqzGUN7FzmzBHdXxMDnNzijdias+XJ5l6hmFYeAoIDpQVwmYgKIij7LoLnmWk9kVQrMMlIsg2D0T+0dI5XciIyA=
X-Received: by 2002:a2e:5c7:: with SMTP id 190mr4422474ljf.108.1553243784330; 
	Fri, 22 Mar 2019 01:36:24 -0700 (PDT)
MIME-Version: 1.0
References: <20190308002637.31530-1-jesusdf@gmail.com>
	<20190308002637.31530-3-jesusdf@gmail.com>
	<94E704D1-69AE-4B1F-8F07-338918114FDC@oracle.com>
In-Reply-To: <94E704D1-69AE-4B1F-8F07-338918114FDC@oracle.com>
From: =?UTF-8?B?SmVzw7pzIERG?= <jesusdf@gmail.com>
Date: Fri, 22 Mar 2019 09:36:12 +0100
Message-ID: <CAPo7o_6BWgg2uyS44_iD2BW+9WtpCKHn8c68FywRMTKYio3+oA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] Add new MSR modules (rdmsr/wrmsr)
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Mar 2019 08:36:30 -0000

El vie., 22 mar. 2019 a las 0:24, Eric Snowberg
(<eric.snowberg@oracle.com>) escribi=C3=B3:
>
>
> > On Mar 7, 2019, at 5:26 PM, Jes=C3=BAs Di=C3=A9guez Fern=C3=A1ndez <jes=
usdf@gmail.com> wrote:
> >
> > In order to be able to read from and write to model-specific registers,
> > two new modules are added. They are i386 specific, as the cpuid module.

[...]

> > +extern __inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_=
t msr_value)
>
> Also here:
>
> In file included from commands/i386/wrmsr.c:29:0:
> ../include/grub/i386/wrmsr.h:27:20: error: no previous prototype for _gru=
b_msr_write_ [-Werror=3Dmissing-prototypes]
>  extern inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_t ms=
r_value)
>                     ^
> cc1: all warnings being treated as errors
>
> I believe it would be best to either provide a global definition for the =
function, or declare the functions as static inline, or move them into the =
c file, since neither is used elsewhere. If you would like me to fix it, le=
t me know the approach you would like to see done.
>

I would add the missing prototype. If you can fix it, I appreciate it.
If you are busy I can send the patch late this night or tomorrow.

Thank you.

> > +{
> > +    grub_uint32_t low =3D msr_value, high =3D msr_value >> 32;
> > +
> > +    asm volatile ( "wrmsr" : : "c"(msr_id), "a"(low), "d"(high) );
> > +}
> > +
> > +#endif /* GRUB_WRMSR_H */
> > --
> > 2.17.1
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>

