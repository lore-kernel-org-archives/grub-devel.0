Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MibDW-0006sS-Bs
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 17:48:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MibDU-0006sE-9d
	for grub-devel@gnu.org; Tue, 01 Sep 2009 17:48:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MibDT-0006rU-9L
	for grub-devel@gnu.org; Tue, 01 Sep 2009 17:48:39 -0400
Received: from [199.232.76.173] (port=46631 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MibDS-0006rQ-Tv
	for grub-devel@gnu.org; Tue, 01 Sep 2009 17:48:39 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:27240)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MibDS-0007GF-E7
	for grub-devel@gnu.org; Tue, 01 Sep 2009 17:48:38 -0400
Received: by fg-out-1718.google.com with SMTP id 22so205502fge.12
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 14:48:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9IQ2q47QXV+3GAVi4hy4J/I0Ux7GCrGl+p+U1QcIkbE=;
	b=SsdvGt3zpaTkGkfIJHsjwmpZUzG6FrWKIA+1ZV+xglCzL0kZr4WmUtOvgNVaF0y7ZU
	cXgbPNjw05bwel2qXXVHkey784O9epVXI2ziEWKjtWNt7K7PWo6QajKqoMM0fzdmr1hZ
	0FSHYAAkO9Czx09ipz+3ldF11oaZyUXR1xwgY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=erbZ2W1hh5DDhaOGjCmCOad/4t1jnvdlcKiT+LCAll9ZEPRaGWeH/9GcB7wo4ch+Td
	QigjCh5TI9ixGie9QsXXpbFU0S2MYPk5XK/EFRtSjEjS2LwwkcCa/GCyMOp/sZKRV7qS
	bnOZYZ83hXIC+qUwzu86slXO/0Jc7vCQD9oGk=
MIME-Version: 1.0
Received: by 10.239.145.163 with SMTP id s35mr699588hba.42.1251841716400; Tue, 
	01 Sep 2009 14:48:36 -0700 (PDT)
In-Reply-To: <200909012346.21400.zorry@ume.nu>
References: <200909012346.21400.zorry@ume.nu>
Date: Tue, 1 Sep 2009 16:48:36 -0500
Message-ID: <2e59e6970909011448n238e61ebgc000ae07d08266f1@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Some distributions ship compilers that include -fPIE in
	the default specs (Gentoo Hardened)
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
X-List-Received-Date: Tue, 01 Sep 2009 21:48:40 -0000

Why not just check if the compiler accepts -fno-PIE and use it?  No
harm done if -fPIE wasn't default, right?

On Tue, Sep 1, 2009 at 4:46 PM, Magnus Granberg<zorry@ume.nu> wrote:
> Hi
>
> On Gentoo Hardened we compile with -fPIE in the default specs and
> grub fails to compile.
> This patch check if the compiler use -fPIE in the default specs and add
> -fno-PIE to TARGET_CFLAGS.
>
> --- aclocal.m4.zorry =C2=A0 =C2=A02008-02-03 14:11:28.000000000 +0100
> +++ aclocal.m4 =C2=A02009-08-22 01:05:56.000000000 +0200
> @@ -362,3 +362,31 @@
> =C2=A0 AC_MSG_RESULT([no])
> =C2=A0[fi]
> =C2=A0])
> +
> +dnl Check if the C compiler supports `-fPIE'.
> +AC_DEFUN(grub_CHECK_PIE,[
> +[# Position independent executable.
> +pie_possible=3Dyes]
> +AC_MSG_CHECKING([whether `$CC' has `-fPIE' as default])
> +# Is this a reliable test case?
> +AC_LANG_CONFTEST([[
> +#ifdef __PIE__
> +int main() {
> + =C2=A0 =C2=A0 =C2=A0 return 0;
> +}
> +#else
> +#error NO __PIE__ DEFINED
> +#endif
> +]])
> +
> +[# `$CC -c -o ...' might not be portable. =C2=A0But, oh, well... =C2=A0I=
s calling
> +# `ac_compile' like this correct, after all?
> +if eval "$ac_compile -S -o conftest.s" 2> /dev/null; then]
> + =C2=A0AC_MSG_RESULT([yes])
> + =C2=A0[# Should we clear up other files as well, having called `AC_LANG=
_CONFTEST'?
> + =C2=A0rm -f conftest.s
> +else
> + =C2=A0pie_possible=3Dno]
> + =C2=A0AC_MSG_RESULT([no])
> +[fi]
> +])
> --- configure.ac.zorry =C2=A02008-02-03 14:41:51.000000000 +0100
> +++ configure.ac =C2=A0 =C2=A0 =C2=A0 =C2=A02009-09-01 01:05:34.000000000=
 +0200
> @@ -251,6 +251,14 @@
> =C2=A0# Compiler features.
> =C2=A0#
>
> +# Position independent executable.
> +grub_CHECK_PIE
> +[# Need that, because some distributions ship compilers that include
> +# `-fPIE' in the default specs.
> +if [ x"$pie_possible" =3D xyes ]; then
> + =C2=A0TARGET_CFLAGS=3D"$TARGET_CFLAGS -fno-PIE"
> +fi]
> +
> =C2=A0# Smashing stack protector.
> =C2=A0grub_CHECK_STACK_PROTECTOR
> =C2=A0[# Need that, because some distributions ship compilers that includ=
e
>
> ---
> Hardened-Development Overlay
> Magnus Granberg (Zorry) <zorry@ume.nu>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


