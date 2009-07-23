Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MU0Pc-0001CK-0O
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 11:40:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MU0Pa-0001Ap-TI
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:40:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MU0PW-000156-7y
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:40:50 -0400
Received: from [199.232.76.173] (port=55711 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MU0PW-00014r-3E
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:40:46 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:48798)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MU0PV-00006U-9J
	for grub-devel@gnu.org; Thu, 23 Jul 2009 11:40:45 -0400
Received: by fxm12 with SMTP id 12so182731fxm.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 08:40:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IPRJ2ejx055RDFErZrZvIZOXX1073DJszMj6uS3StRw=;
	b=kM2iPAra8gKIArSIcssE0s347HOtyDaA5kJDBG+sHtLA872a3I3rpiPsE2UBT6KDXp
	O81mJdp4LmiucCyWe4ZQ4++2p+V2ZXhhYbEPIin2CX0eg2htjGr4HGLTVt7PK9asjmaE
	aOe5cEVr3AZHA5f0YyDXv7kIamDdMlOfDXA9U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MCJU51qYScl8buv5Bx98F5e5ZPw1l9XzCkkgaxOazcUpn4xv3m0z+dGHGUjEEzxl4k
	UzRXPc6M2PGyZUuEnMY2Z0QIKz6007lyVV5hhqTIZ8Ih8ImU+xnPqtQ5s/OfDUpWKWV3
	i6OMB9EpHwz/NhlXzMFK8RmkZ0EcyrKyWrYwY=
MIME-Version: 1.0
Received: by 10.204.112.205 with SMTP id x13mr2158839bkp.170.1248363644326; 
	Thu, 23 Jul 2009 08:40:44 -0700 (PDT)
In-Reply-To: <1248363011.4660.157.camel@accesodirecto.casa>
References: <1248347411.4660.81.camel@accesodirecto.casa>
	<1248359851.7855.2.camel@mj>
	<1248363011.4660.157.camel@accesodirecto.casa>
Date: Thu, 23 Jul 2009 17:40:44 +0200
Message-ID: <d7ead6de0907230840r63fe2b5dt69c45ad7a3ea0a3b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Check for the appropriate condition in types.h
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
X-List-Received-Date: Thu, 23 Jul 2009 15:40:51 -0000

> Thanks. I have though of an additional change: if it seems acceptable,
> apply the "new" version of the patch that I attach with this message. If
> it is not, just use the old version in the original post and I'll send
> the new change as another patch.
>
> The additional change is the refactoring of the UINT_TO_PTR macro. Given
> that we have a grub_addr_t type fulfilling a role similar to the
> standard uintptr_t (an integral type "long enough to hold a pointer and
> back"), there is no need for the conditional definition of UINT_TO_PTR
> as either casting to a 32 or 64-bit type: grub_addr_t is defined exactly
> like that.
I'm fine with that
>
> Furthermore, I have added a PTR_TO_UINT macro as a means to perform
> safer* "hard" pointer arithmetic that frequently comes up in low-level
> code without having to think of the types to cast to and back. This way,
> this random code: (in acpi.c)
> =A0 =A0 =A0 =A0target =3D (grub_uint8_t *) ((((long) target - 1) | 0xf) +=
 1);
> Would become:
> =A0 =A0 =A0 =A0target =3D UINT_TO_PTR(((PTR_TO_UINT(target) - 1) | 0xf) +=
 1);
Actualy I should have used ALIGN_UP here

>
> Regarding the ChangeLog entry, I always have problems with them. What
> about this one?:
> 2009-07-23 Javier Martin <lordhabbit@gmail.com>
> =A0 =A0 =A0 =A0* include/grub/types.h (GRUB_CPU_SIZEOF_VOID_P): substitut=
e for
This would suggest that you modify GRUB_CPU_SIZEOF_VOID_P macro which
isn't the case. I would prefer something like:
[GRUB_CPU_SIZEOF_VOID_P =3D=3D 8]: Changed to ...
[GRUB_CPU_SIZEOF_LONG =3D=3D 8]: ... this.
> =A0 =A0 =A0 =A0 =A0GRUB_CPU_SIZEOF_LONG where appropriate
> =A0 =A0 =A0 =A0 =A0(UINT_TO_PTR): move outside wordsize conditionals

> =A0 =A0 =A0 =A0 =A0(PTR_TO_UINT): new macro

>
> --
> -- Lazy, Oblivious, Recurrent Disaster -- Habbit
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


