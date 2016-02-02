Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQgt4-0004gY-IR
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2016 14:45:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32972)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aQgt1-0004g9-PE
	for grub-devel@gnu.org; Tue, 02 Feb 2016 14:45:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aQgt0-0005J7-2P
	for grub-devel@gnu.org; Tue, 02 Feb 2016 14:45:15 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:33495)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aQgsz-0005It-LN
	for grub-devel@gnu.org; Tue, 02 Feb 2016 14:45:14 -0500
Received: by mail-wm0-x233.google.com with SMTP id l66so132995460wml.0
	for <grub-devel@gnu.org>; Tue, 02 Feb 2016 11:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=wiI8YoqrCOcxIx/6zbP5jPaB6Ks8i4g2su0Z3/L9SsQ=;
	b=u1sgi4Dt2ag60p6nsvE4fENqQNPiP/P9hy5UB58efrzfeeTIoi6zXsIKJ1JOWV8Qkg
	RsFWtMp0bNUXgc0cNrJy9SmF3De1FVSDb0B0G2RaiSBZYVq1Zz+DNrav4Ypyto4QdjlA
	AjwZFeBUHyLpe6Z9KCDwIS6WTXpoO4DtAQlYSWFe43YkT4eO1BqbhhspRN5Coc17pmSr
	Yq/9MV0+RMcR9VhEsM2lWBKmxhkf1dnpFYqwCVzKh42W2Ke958/u2NeCOUglK0qguFGC
	g3xHOUz2vk/0xW/uaR0sJ5GanO5H1FLJKz4QYfB3xEHJgDv9GhdmFJPCAKfV55/v1Rj9
	TAuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=wiI8YoqrCOcxIx/6zbP5jPaB6Ks8i4g2su0Z3/L9SsQ=;
	b=lYLo0vHfRvxCpbXokdst8op/lIyvFs6t1T1fNtntFsNdB7+K3nRuU+lwgCZB8I8QOw
	kHpaK9YP+bQpwg6x46ItY9ccteM8V6FKQgnOE7RvjoP/Fgz3RS2CmZrSFRnNwpCx+iLY
	w5jt0ZD2CfsttCnJarivDHwEMlY9b5a/AZL4ETJtr1wccEVwrrmljfcdG6J6XZHOh/B8
	/J6FSgbaAc74uPwAWF2m3dA0HTVXixE0YoUjaavF3v1gnwakG5+lfI9rJagsRpypJzxL
	D7VWDVfh2b1zUcfMIKefehX0reJD7CIFMAZwKFuesKLgDzq1RqaqJJBu4MUb+JagfVI2
	r3rA==
X-Gm-Message-State: AG10YOSQxbGgFoANoqvgXhME02Coy1r+V73X8/70egoZUvAjcOGUN6+EeG3OZtAbPFruRW5GU0y0PXwK+JIw5Q==
X-Received: by 10.28.111.10 with SMTP id k10mr12160393wmc.86.1454442312434;
	Tue, 02 Feb 2016 11:45:12 -0800 (PST)
MIME-Version: 1.0
References: <1454442090-23054-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1454442090-23054-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 02 Feb 2016 19:45:02 +0000
Message-ID: <CAEaD8JNhjZP1pyfSM=mbYNpXoa8_SW4vk3ox=3cvmPTCFgykzQ@mail.gmail.com>
Subject: Re: [PATCH] support modules without symbol table
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146e17c610acf052acebdab
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
Cc: bergerkos@yahoo.co.uk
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
X-List-Received-Date: Tue, 02 Feb 2016 19:45:17 -0000

--001a1146e17c610acf052acebdab
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Can you also add a check for non-NULL before every reference to
mod->symtab? It's possible for modules to get corrupted after the build

Le mar. 2 f=C3=A9vr. 2016 20:41, Andrei Borzenkov <arvidjaar@gmail.com> a =
=C3=A9crit :

> all_video module does not have any code or data and exists solely for
> .moddeps section to pull in dependencies. This makes all symbols unneeded=
.
>
> While in current binutils (last released version as of this commit is 2.2=
6)
> ``strip --strip-unneeded'' unintentionally adds section symbols for each
> existing section, this behavior was considered a bug and changed in commi=
t
> 14f2c699ddca1e2f706342dffc59a6c7e23e844c to completely strip symbol table
> in this case.
>
> Older binutils (verified with 2.17) and some other toolchains (at least
> elftoolchain r3223M), both used in FreeBSD, remove symbol table in
> all_video
> as well.
>
> Relax run-time check and do not return error for modules without symbol
> table.
> Add additional checks to module verifier to make sure such modules
>
> a) have non-empty .moddeps section. Without either externally visible
> symbols
> or .moddeps modules are completely useless and should not be built.
>
> b) do not have any relocations.
>
> Closes: 46986
>
> ---
>  grub-core/kern/dl.c           |  5 ++++-
>  util/grub-module-verifierXX.c | 19 ++++++++++++++++++-
>  2 files changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
> index 59a6ef4..5ce6fed 100644
> --- a/grub-core/kern/dl.c
> +++ b/grub-core/kern/dl.c
> @@ -333,8 +333,11 @@ grub_dl_resolve_symbols (grub_dl_t mod, Elf_Ehdr *e)
>      if (s->sh_type =3D=3D SHT_SYMTAB)
>        break;
>
> +  /* Module without symbol table may still be used to pull in
> dependencies.
> +     We verify at build time that such modules do not contain any
> relocations
> +     that may reference symbol table. */
>    if (i =3D=3D e->e_shnum)
> -    return grub_error (GRUB_ERR_BAD_MODULE, N_("no symbol table"));
> +    return GRUB_ERR_NONE;
>
>  #ifdef GRUB_MODULES_MACHINE_READONLY
>    mod->symtab =3D grub_malloc (s->sh_size);
> diff --git a/util/grub-module-verifierXX.c b/util/grub-module-verifierXX.=
c
> index f612d51..f8c15b0 100644
> --- a/util/grub-module-verifierXX.c
> +++ b/util/grub-module-verifierXX.c
> @@ -176,7 +176,7 @@ get_symtab (const struct grub_module_verifier_arch
> *arch, Elf_Ehdr *e, Elf_Word
>        break;
>
>    if (i =3D=3D grub_target_to_host16 (e->e_shnum))
> -    grub_util_error ("no symbol table");
> +    return NULL;
>
>    sym =3D (Elf_Sym *) ((char *) e + grub_target_to_host (s->sh_offset));
>    *size =3D grub_target_to_host (s->sh_size);
> @@ -191,7 +191,21 @@ check_symbols (const struct grub_module_verifier_arc=
h
> *arch, Elf_Ehdr *e)
>    Elf_Word size, entsize;
>    unsigned i;
>
> +  /* Module without symbol table and without .moddeps section is useless
> +     at boot time, so catch it early to prevent build errors */
>    sym =3D get_symtab (arch, e, &size, &entsize);
> +  if (!sym)
> +    {
> +      Elf_Shdr *s =3D find_section (arch, e, ".moddeps");
> +
> +      if (!s)
> +       grub_util_error ("no symbol table and no .moddeps section");
> +
> +      if (!s->sh_size)
> +       grub_util_error ("no symbol table and empty .moddeps section");
> +
> +      return;
> +    }
>
>    for (i =3D 0;
>         i < size / entsize;
> @@ -243,6 +257,8 @@ section_check_relocations (const struct
> grub_module_verifier_arch *arch, void *e
>    Elf_Word symtabsize, symtabentsize;
>
>    symtab =3D get_symtab (arch, ehdr, &symtabsize, &symtabentsize);
> +  if (!symtab)
> +    grub_util_error ("relocation without symbol table");
>
>    for (rel =3D (Elf_Rel *) ((char *) ehdr + grub_target_to_host
> (s->sh_offset)),
>          max =3D (Elf_Rel *) ((char *) rel + grub_target_to_host
> (s->sh_size));
> @@ -272,6 +288,7 @@ section_check_relocations (const struct
> grub_module_verifier_arch *arch, void *e
>           break;
>        if (arch->short_relocations[i] =3D=3D -1)
>         grub_util_error ("unsupported relocation 0x%x", type);
> +
>        sym =3D (Elf_Sym *) ((char *) symtab + symtabentsize * ELF_R_SYM
> (grub_target_to_host (rel->r_info)));
>
>        if (is_symbol_local (sym))
> --
> tg: (7290bb5..) bug/46986 (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1146e17c610acf052acebdab
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Can you also add a check for non-NULL before every reference=
 to mod-&gt;symtab? It&#39;s possible for modules to get corrupted after th=
e build</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0mar. 2 f=C3=A9vr. 2=
016 20:41,=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com"=
>arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">all_video module does not have any code or data and exists so=
lely for<br>
.moddeps section to pull in dependencies. This makes all symbols unneeded.<=
br>
<br>
While in current binutils (last released version as of this commit is 2.26)=
<br>
``strip --strip-unneeded&#39;&#39; unintentionally adds section symbols for=
 each<br>
existing section, this behavior was considered a bug and changed in commit<=
br>
14f2c699ddca1e2f706342dffc59a6c7e23e844c to completely strip symbol table<b=
r>
in this case.<br>
<br>
Older binutils (verified with 2.17) and some other toolchains (at least<br>
elftoolchain r3223M), both used in FreeBSD, remove symbol table in all_vide=
o<br>
as well.<br>
<br>
Relax run-time check and do not return error for modules without symbol tab=
le.<br>
Add additional checks to module verifier to make sure such modules<br>
<br>
a) have non-empty .moddeps section. Without either externally visible symbo=
ls<br>
or .moddeps modules are completely useless and should not be built.<br>
<br>
b) do not have any relocations.<br>
<br>
Closes: 46986<br>
<br>
---<br>
=C2=A0grub-core/kern/dl.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 5=
 ++++-<br>
=C2=A0util/grub-module-verifierXX.c | 19 ++++++++++++++++++-<br>
=C2=A02 files changed, 22 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c<br>
index 59a6ef4..5ce6fed 100644<br>
--- a/grub-core/kern/dl.c<br>
+++ b/grub-core/kern/dl.c<br>
@@ -333,8 +333,11 @@ grub_dl_resolve_symbols (grub_dl_t mod, Elf_Ehdr *e)<b=
r>
=C2=A0 =C2=A0 =C2=A0if (s-&gt;sh_type =3D=3D SHT_SYMTAB)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
<br>
+=C2=A0 /* Module without symbol table may still be used to pull in depende=
ncies.<br>
+=C2=A0 =C2=A0 =C2=A0We verify at build time that such modules do not conta=
in any relocations<br>
+=C2=A0 =C2=A0 =C2=A0that may reference symbol table. */<br>
=C2=A0 =C2=A0if (i =3D=3D e-&gt;e_shnum)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_MODULE, N_(&quot;no symbol t=
able&quot;));<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
<br>
=C2=A0#ifdef GRUB_MODULES_MACHINE_READONLY<br>
=C2=A0 =C2=A0mod-&gt;symtab =3D grub_malloc (s-&gt;sh_size);<br>
diff --git a/util/grub-module-verifierXX.c b/util/grub-module-verifierXX.c<=
br>
index f612d51..f8c15b0 100644<br>
--- a/util/grub-module-verifierXX.c<br>
+++ b/util/grub-module-verifierXX.c<br>
@@ -176,7 +176,7 @@ get_symtab (const struct grub_module_verifier_arch *arc=
h, Elf_Ehdr *e, Elf_Word<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
<br>
=C2=A0 =C2=A0if (i =3D=3D grub_target_to_host16 (e-&gt;e_shnum))<br>
-=C2=A0 =C2=A0 grub_util_error (&quot;no symbol table&quot;);<br>
+=C2=A0 =C2=A0 return NULL;<br>
<br>
=C2=A0 =C2=A0sym =3D (Elf_Sym *) ((char *) e + grub_target_to_host (s-&gt;s=
h_offset));<br>
=C2=A0 =C2=A0*size =3D grub_target_to_host (s-&gt;sh_size);<br>
@@ -191,7 +191,21 @@ check_symbols (const struct grub_module_verifier_arch =
*arch, Elf_Ehdr *e)<br>
=C2=A0 =C2=A0Elf_Word size, entsize;<br>
=C2=A0 =C2=A0unsigned i;<br>
<br>
+=C2=A0 /* Module without symbol table and without .moddeps section is usel=
ess<br>
+=C2=A0 =C2=A0 =C2=A0at boot time, so catch it early to prevent build error=
s */<br>
=C2=A0 =C2=A0sym =3D get_symtab (arch, e, &amp;size, &amp;entsize);<br>
+=C2=A0 if (!sym)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 Elf_Shdr *s =3D find_section (arch, e, &quot;.moddeps=
&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!s)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;no symbol table and no .=
moddeps section&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!s-&gt;sh_size)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;no symbol table and empt=
y .moddeps section&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0for (i =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 i &lt; size / entsize;<br>
@@ -243,6 +257,8 @@ section_check_relocations (const struct grub_module_ver=
ifier_arch *arch, void *e<br>
=C2=A0 =C2=A0Elf_Word symtabsize, symtabentsize;<br>
<br>
=C2=A0 =C2=A0symtab =3D get_symtab (arch, ehdr, &amp;symtabsize, &amp;symta=
bentsize);<br>
+=C2=A0 if (!symtab)<br>
+=C2=A0 =C2=A0 grub_util_error (&quot;relocation without symbol table&quot;=
);<br>
<br>
=C2=A0 =C2=A0for (rel =3D (Elf_Rel *) ((char *) ehdr + grub_target_to_host =
(s-&gt;sh_offset)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max =3D (Elf_Rel *) ((char *) rel + grub_=
target_to_host (s-&gt;sh_size));<br>
@@ -272,6 +288,7 @@ section_check_relocations (const struct grub_module_ver=
ifier_arch *arch, void *e<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (arch-&gt;short_relocations[i] =3D=3D -1)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (&quot;unsupported relocation 0=
x%x&quot;, type);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0sym =3D (Elf_Sym *) ((char *) symtab + symtabent=
size * ELF_R_SYM (grub_target_to_host (rel-&gt;r_info)));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (is_symbol_local (sym))<br>
--<br>
tg: (7290bb5..) bug/46986 (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1146e17c610acf052acebdab--

