Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXExh-0003aH-2F
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 09:49:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXExf-0003aB-4J
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:49:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXExa-0003Zn-IG
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:49:22 -0400
Received: from [199.232.76.173] (port=42639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXExa-0003Zj-FY
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:49:18 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:45682)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXExY-0004ff-KL
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:49:16 -0400
Received: by bwz22 with SMTP id 22so2146759bwz.42
	for <grub-devel@gnu.org>; Sat, 01 Aug 2009 06:49:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=lCWiL1sXrXhi4xFJGjoRE0OCrohIGQ7ebawS36CVZcw=;
	b=sHk7TmGbcEiYWT5LCi5RVtFXGilgVYTXZ1WnXga2NrKfU7PCuF0W1j9i9cH+hE0ZPn
	Ost/4QIZ+6PIOEP3FnfmG/+76+Kyk7RFsu/6lmFH4UcG9dtuTCu/CxqhL9X27BGF4avn
	vDZqfVqIMvrPD8hiXGbiaIY0tnRBfbsXRLncw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=F8wbyXQcm9oxzxiUGXxNoQWG3StxZDhROPYjKVbB1zx7KAZ3zPkovwFvfSSgZiF9PK
	nB23BunGYuq7//6jn4d1/CCdh6/eo3nDs+54fpK0HHLfD3AfTLcBhAG7D9qoFQGZ/PiG
	otjaScF9WOpAYtNhmQwNYhAO4/dkO4dN0E7KA=
MIME-Version: 1.0
Received: by 10.204.78.131 with SMTP id l3mr1156754bkk.186.1249134555506; Sat, 
	01 Aug 2009 06:49:15 -0700 (PDT)
In-Reply-To: <20090801134014.GA22565@thorin>
References: <20090801134014.GA22565@thorin>
Date: Sat, 1 Aug 2009 15:49:15 +0200
Message-ID: <d7ead6de0908010649g1c87a325jc7bfd3347b23506a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix usability problem in FreeBSD loader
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
X-List-Received-Date: Sat, 01 Aug 2009 13:49:23 -0000

On Sat, Aug 1, 2009 at 3:40 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
> There's a minor usability problem with FreeBSD loader. =A0E.g. if user ru=
ns
> freebsd_module first, the error message is confusing.
>
-static int kernel_type;
+static int kernel_type; /* 0 =3D=3D KERNEL_TYPE_NONE */
I would prefer either
static int kernel_type =3D KERNEL_TYPE_NONE;
And it would be better to use an enum here rather than defines.

+                      "You need to load the kernel first.");
+
   if (kernel_type !=3D KERNEL_TYPE_FREEBSD)
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
                       "only freebsd support module");
It seems that we have a bitrot in error message styles. We should
agree on one style and use it everywhere
Other than these two remarks patch is good.
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


