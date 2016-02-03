Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aR17u-0003W8-KQ
	for mharc-grub-devel@gnu.org; Wed, 03 Feb 2016 12:21:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38811)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aR17r-0003Ow-Ac
	for grub-devel@gnu.org; Wed, 03 Feb 2016 12:21:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aR17m-0003Cy-MW
	for grub-devel@gnu.org; Wed, 03 Feb 2016 12:21:55 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:35668)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aR17m-0003Cu-BL
	for grub-devel@gnu.org; Wed, 03 Feb 2016 12:21:50 -0500
Received: by mail-wm0-x231.google.com with SMTP id r129so175636800wmr.0
	for <grub-devel@gnu.org>; Wed, 03 Feb 2016 09:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=fobzMujFOoDrn3CN4837B4HzOjbrqprS6sIOusa2oWY=;
	b=CDDUU0x48WOHfK+ONR4DcUi4pVIDzPECLZAf4/IrlgonOumb2L2pOlZ5urke0ACPvI
	ebPj9c1WqvikRA5Dn7bwKEMk0i9CprNwUF60atpid5quBc6Pr/wqIA/7Jcle36TAIXaU
	fCE29mPL00AjGHWaz+PtfZOPj3XVlvuw4IR2J+efkA0DORBUxhI3tavkLiy6zaX6Qggd
	EjN/o2B+cwxm0ChkVQNZEHkwU6z9Qhth5nuXE7P7rlrLkIbaDLo0bPS9d3/LB5bRlV7V
	nXwEqYIeQYMjVSuJj5y06KKAMML4SuBD4DYkveBATgn5b5IEoJ4gY6Ofx0TGiwd5ycJZ
	HZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=fobzMujFOoDrn3CN4837B4HzOjbrqprS6sIOusa2oWY=;
	b=YBtxbwSa418p3F7DTB9jJ6P757hS97oS3tAu3nL3MtBkL19DiUDGgwbJ1EJV+PW5kr
	xcm1KnF8ctwt0B6vZMQqcGY2lm6zZrOCOqZXK/p7Yw97m4XZU4cPMf1O1sf7kl37COa2
	MvD8rx9kc/QaLqUV1WUTO30eO8RouArbRvyICOkszItUFFTNmBDIIzuiav/jr6pGf6bE
	X5+ZCzF4iCPD/6pNOfWumbTmuh/Rbcc8Rl8qDWNPTRV3Exwo9hmI0TM++ov8Y4ZEK0FZ
	ZLAcVkmYi4aqauUBnP6qRraEMUMNzhGAvHM1hUiw+OVC5t2Hvrn6p8OplwyuCYdI8eMF
	6iqw==
X-Gm-Message-State: AG10YOT29NRrMVC/fO+/bGHGuKOiJRXL+GY4majmkxS8ZwODOFoMOjqNz4kctSIFCLDULCTkNRiD4lofHj8QGw==
X-Received: by 10.194.172.228 with SMTP id bf4mr3504851wjc.109.1454520109604; 
	Wed, 03 Feb 2016 09:21:49 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JNhjZP1pyfSM=mbYNpXoa8_SW4vk3ox=3cvmPTCFgykzQ@mail.gmail.com>
	<1454518884-31352-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1454518884-31352-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 03 Feb 2016 17:21:39 +0000
Message-ID: <CAEaD8JNjcUJpn71zbrMEW9RiF+59do-fHok+QNLz10LHMJoHgg@mail.gmail.com>
Subject: Re: [PATCH v2] support modules without symbol table
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b6246e873a41f052ae0daa4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Wed, 03 Feb 2016 17:21:57 -0000

--047d7b6246e873a41f052ae0daa4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead

Le mer. 3 f=C3=A9vr. 2016 18:09, Andrei Borzenkov <arvidjaar@gmail.com> a =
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
> v2: add run-time check for empty symbol table if relocations are present =
as
>     suggested by Vladimir.
>
> ---
>  grub-core/kern/dl.c           |  8 +++++++-
>  util/grub-module-verifierXX.c | 19 ++++++++++++++++++-
>  2 files changed, 25 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
> index 59a6ef4..e394cd9 100644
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
> @@ -576,6 +579,9 @@ grub_dl_relocate_symbols (grub_dl_t mod, void *ehdr)
>
>         if (seg)
>           {
> +           if (!mod->symtab)
> +             return grub_error (GRUB_ERR_BAD_MODULE, "relocation without
> symbol table");
> +
>             err =3D grub_arch_dl_relocate_symbols (mod, ehdr, s, seg);
>             if (err)
>               return err;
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

--047d7b6246e873a41f052ae0daa4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0mer. 3 =
f=C3=A9vr. 2016 18:09,=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaa=
r@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">all_video module does not have any code or data a=
nd exists solely for<br>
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
v2: add run-time check for empty symbol table if relocations are present as=
<br>
=C2=A0 =C2=A0 suggested by Vladimir.<br>
<br>
---<br>
=C2=A0grub-core/kern/dl.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 8=
 +++++++-<br>
=C2=A0util/grub-module-verifierXX.c | 19 ++++++++++++++++++-<br>
=C2=A02 files changed, 25 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c<br>
index 59a6ef4..e394cd9 100644<br>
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
@@ -576,6 +579,9 @@ grub_dl_relocate_symbols (grub_dl_t mod, void *ehdr)<br=
>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (seg)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!mod-&gt;symtab)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ER=
R_BAD_MODULE, &quot;relocation without symbol table&quot;);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_arch_dl_relocate_sym=
bols (mod, ehdr, s, seg);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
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

--047d7b6246e873a41f052ae0daa4--

