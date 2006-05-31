Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FlMYC-0007uP-UW
	for mharc-grub-devel@gnu.org; Wed, 31 May 2006 04:59:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FlMYA-0007tW-4U
	for grub-devel@gnu.org; Wed, 31 May 2006 04:59:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FlMY7-0007sv-Sq
	for grub-devel@gnu.org; Wed, 31 May 2006 04:59:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FlMY7-0007ss-NE
	for grub-devel@gnu.org; Wed, 31 May 2006 04:59:31 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FlMe6-0007Vp-BK
	for grub-devel@gnu.org; Wed, 31 May 2006 05:05:42 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 28EA390
	for <grub-devel@gnu.org>; Wed, 31 May 2006 10:59:29 +0200 (CEST)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Wed, 31 May 2006 10:59:29 +0200 (CEST)
Message-ID: <1287.213.192.3.1.1149065969.squirrel@drak.ucw.cz>
In-Reply-To: <200605310302.20147.okuji@enbug.org>
References: <200605262104.55720.okuji@enbug.org>
	<200605310302.20147.okuji@enbug.org>
Date: Wed, 31 May 2006 10:59:29 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: configure host and target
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
X-List-Received-Date: Wed, 31 May 2006 08:59:34 -0000

So if I understand it correctly:
  Grub & modules (i.e., everything that is run w/o OS) is target.
  Grub-emu (i.e., everythhing that is run in some OS) is host.
  We don't have "make-tools" in c-code nor asm. (This is host in
some projects:
    tools that are first compiled and then used while compiling another
    parts)


On 31 Kv=ECten 2006, 3:02, Yoshinori K. Okuji napsal(a):
> I describe the new build system a bit here. Maybe this should be writte=
n
> in
> somewhere else (such as INSTALL) as well...
>
> GRUB uses "target" and "host". "build" is not explicitly used. A target
> represents a native environment where GRUB runs. In reality, the target
> type
> affects:
>
> - the cpu type
>
> - the executable format (for now, must be ELF)
>
> The vendor and the operating system in a target type does not really
> matter,
> except for the choice of programs and supported executable formats,
> because
> you should specify a platform (such as firmware) by --with-platform to
> configure.
>
> A host type specifies an environment where utilities are executed. Unle=
ss
> you
> are cross-compiling GRUB, you do not have to care very much.
>
> The usage of compiler flags is the following:
>
> - CC, CFLAGS, CPPFLAGS, ASFLAGS and LDFLAGS are used for the host type.
>
> - If you need to specify non-standard locations for header files or
> libraries,
> you should specify CPPFLAGS or LDFLAGS.
>
> - If you cross-compile GRUB, you can set CC explicitly, but optionally.
>
> - You do not need to struggle with CFLAGS or ASFLAGS. This is required
> only if
> you intend to debug GRUB, or you want to optimize GRUB differently for =
an
> unknown reason.
>
> - TARGET_CC, TARGET_CFLAGS, TARGET_CPPFLAGS, TARGET_ASFLAGS and
> TARGET_LDFLAGS
> are used for the target type.
>
> - You might need to specify TARGET_CC explicitly, if you cross-compile
> GRUB.
>
> - You should not touch other TARGET_* variables, unless you understand
> what
> you are doing.
>
> Besides these flags, GRUB uses target-specific flags (here, "target" me=
ans
> a
> Makefile target, but not a target type in autoconf). This allows us to
> apply
> flags specific to each object. This design is based on automake, since =
the
> makefile generator in GRUB was influenced by automake significantly.
>
> For example, when compiling normal.mod, normal_mod_CFLAGS,
> normal_mod_LDFLAGS,
> etc. are applied as well as TARGET_CFLAGS, TARGET_LDFLAGS, etc. This pa=
rt
> is
> important only for developers, as the user is not supposed to tweak the=
se
> target-specific flags manually.
>
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



