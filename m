Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsA71-0002iw-AO
	for mharc-grub-devel@gnu.org; Sun, 15 Dec 2013 06:43:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VsA6y-0002id-HI
	for grub-devel@gnu.org; Sun, 15 Dec 2013 06:43:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VsA6w-0000xS-Uh
	for grub-devel@gnu.org; Sun, 15 Dec 2013 06:43:52 -0500
Received: from mail-we0-x230.google.com ([2a00:1450:400c:c03::230]:36131)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VsA6w-0000xA-KK
	for grub-devel@gnu.org; Sun, 15 Dec 2013 06:43:50 -0500
Received: by mail-we0-f176.google.com with SMTP id w62so3567466wes.35
	for <grub-devel@gnu.org>; Sun, 15 Dec 2013 03:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=t6oxtjxdFqKIbmeq0vB9UP2NJLVdqbI6sgId3ItdjUc=;
	b=bAvGbd/prP9VzguU/AZB0RUxqyAAblNFICFHb56IWdppo503pnVtfZlFruTRpOZLwQ
	evfnHAiUZJk9mrL6ahaZZndkG5RNQIc1hkoOERBm1DrCKFLN/YfCH7FAX3PvitTyZXj7
	ybJ2IPR7D0Td6+hYRN8G+51+pFitg72PNxsSkSpZQ5H+VUlXwCBbjjn+DKJGjQ/9Se4O
	DQ3WNn64U8UDGFD+DTpFAiNcky41EW9vkIgkj2XHGJkpl/nyPgy6NUZwIhyFJNpL2DIA
	tiO1sfSXR/OpfOyoQAFMZEmSwwgYOvPijcoArY0BDmnFxlVpMkmzIm0O0AULWbRXGmOO
	Piug==
MIME-Version: 1.0
X-Received: by 10.180.205.162 with SMTP id lh2mr9138182wic.57.1387107829199;
	Sun, 15 Dec 2013 03:43:49 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Sun, 15 Dec 2013 03:43:49 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Sun, 15 Dec 2013 03:43:49 -0800 (PST)
In-Reply-To: <1387094652-14021-1-git-send-email-arvidjaar@gmail.com>
References: <1387094652-14021-1-git-send-email-arvidjaar@gmail.com>
Date: Sun, 15 Dec 2013 12:43:49 +0100
Message-ID: <CAEaD8JPw=48rJu+CQoPHrmbxK79zcipDj6ePFQB3HgPsHyZC4g@mail.gmail.com>
Subject: Re: [PATCH] trivial fixes for windows-efi branch
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c37d286cba5104ed913551
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::230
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
X-List-Received-Date: Sun, 15 Dec 2013 11:43:54 -0000

--001a11c37d286cba5104ed913551
Content-Type: text/plain; charset=ISO-8859-1

Sounds like you're looking at old version. I've fixed those problems and
it's already merged in master. Could you have a look and say if any of
those still a problem? As for merging with Linux part we could just have
primitives set variable and get variable and have everything else shared
On Dec 15, 2013 9:04 AM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> Background - I have pending rewrite for Linux to directly use sysfs
> instead of relying on efibootmgr. This should fix long standing bug
> where grub-install may delete wrong boot entry due to fuzzy matching.
> So I just tried to rebase it on top of this branch. I think we could
> reuse part of code that builds EFI device path; everything else is probably
> too different.
>
> Below fixes for problems I hit when testing it.
>
> ==
>
> 1. Check for errors when reading Boot* variables
> 2. Fix core dump when variable name was not found (it tried to compare
>    null pointer)
>
> Both are likely related to signed vs. unsigned comaprison mismatch where
> negative values are treated as large positive.
>
> 3. Prefer minimal free boot number found, not highest one.
> 4. Fix length of file path component in EFI device path
>
> ---
>  grub-core/osdep/windows/platform.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/osdep/windows/platform.c
> b/grub-core/osdep/windows/platform.c
> index e017796..4da0ed0 100644
> --- a/grub-core/osdep/windows/platform.c
> +++ b/grub-core/osdep/windows/platform.c
> @@ -246,6 +246,8 @@ grub_install_register_efi (grub_device_t
> efidir_grub_dev,
>           void *current = NULL;
>           ssize_t current_len;
>           current = get_efi_variable_bootn (i, &current_len);
> +         if (current_len < 0)
> +           continue; /* Should we abort on error? */
>           if (current_len < (distrib16_len + 1) * sizeof (grub_uint16_t)
>               + 6)
>             {
> @@ -273,10 +275,16 @@ grub_install_register_efi (grub_device_t
> efidir_grub_dev,
>           void *current = NULL;
>           ssize_t current_len;
>           current = get_efi_variable_bootn (i, &current_len);
> +         if (current_len < -1)
> +           continue; /* Should we abort here? */
>           if (current_len == -1)
>             {
> -             order_num = i;
> -             have_order_num = 1;
> +             if (!have_order_num)
> +             {
> +               order_num = i;
> +               have_order_num = 1;
> +             }
> +             continue;
>             }
>           if (current_len < (distrib16_len + 1) * sizeof (grub_uint16_t)
>               + 6)
> @@ -369,9 +377,9 @@ grub_install_register_efi (grub_device_t
> efidir_grub_dev,
>                                    path8_len * GRUB_MAX_UTF16_PER_UTF8,
>                                    (const grub_uint8_t *) efifile_path,
>                                    path8_len, 0);
> -  filep->path_name[path16_len + 1] = 0;
> +  filep->path_name[path16_len] = 0;
>    filep->header.length = sizeof (*filep) + (path16_len + 1) * sizeof
> (grub_uint16_t);
> -  pathptr = &filep->path_name[path16_len + 2];
> +  pathptr = &filep->path_name[path16_len + 1];
>    endp = pathptr;
>    endp->type = GRUB_EFI_END_DEVICE_PATH_TYPE;
>    endp->subtype = GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;
> --
> tg: (f3b8170..) u/windows-efi-fixes (depends on: origin/windows-efi)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c37d286cba5104ed913551
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Sounds like you&#39;re looking at old version. I&#39;ve fixed those prob=
lems and it&#39;s already merged in master. Could you have a look and say i=
f any of those still a problem? As for merging with Linux part we could jus=
t have primitives set variable and get variable and have everything else sh=
ared</p>

<div class=3D"gmail_quote">On Dec 15, 2013 9:04 AM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Background - I have pending rewrite for Linux to directly use sysfs<br>
instead of relying on efibootmgr. This should fix long standing bug<br>
where grub-install may delete wrong boot entry due to fuzzy matching.<br>
So I just tried to rebase it on top of this branch. I think we could<br>
reuse part of code that builds EFI device path; everything else is probably=
<br>
too different.<br>
<br>
Below fixes for problems I hit when testing it.<br>
<br>
=3D=3D<br>
<br>
1. Check for errors when reading Boot* variables<br>
2. Fix core dump when variable name was not found (it tried to compare<br>
=A0 =A0null pointer)<br>
<br>
Both are likely related to signed vs. unsigned comaprison mismatch where<br=
>
negative values are treated as large positive.<br>
<br>
3. Prefer minimal free boot number found, not highest one.<br>
4. Fix length of file path component in EFI device path<br>
<br>
---<br>
=A0grub-core/osdep/windows/platform.c | 16 ++++++++++++----<br>
=A01 file changed, 12 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/windows/platform.c b/grub-core/osdep/windows/p=
latform.c<br>
index e017796..4da0ed0 100644<br>
--- a/grub-core/osdep/windows/platform.c<br>
+++ b/grub-core/osdep/windows/platform.c<br>
@@ -246,6 +246,8 @@ grub_install_register_efi (grub_device_t efidir_grub_de=
v,<br>
=A0 =A0 =A0 =A0 =A0 void *current =3D NULL;<br>
=A0 =A0 =A0 =A0 =A0 ssize_t current_len;<br>
=A0 =A0 =A0 =A0 =A0 current =3D get_efi_variable_bootn (i, &amp;current_len=
);<br>
+ =A0 =A0 =A0 =A0 if (current_len &lt; 0)<br>
+ =A0 =A0 =A0 =A0 =A0 continue; /* Should we abort on error? */<br>
=A0 =A0 =A0 =A0 =A0 if (current_len &lt; (distrib16_len + 1) * sizeof (grub=
_uint16_t)<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 + 6)<br>
=A0 =A0 =A0 =A0 =A0 =A0 {<br>
@@ -273,10 +275,16 @@ grub_install_register_efi (grub_device_t efidir_grub_=
dev,<br>
=A0 =A0 =A0 =A0 =A0 void *current =3D NULL;<br>
=A0 =A0 =A0 =A0 =A0 ssize_t current_len;<br>
=A0 =A0 =A0 =A0 =A0 current =3D get_efi_variable_bootn (i, &amp;current_len=
);<br>
+ =A0 =A0 =A0 =A0 if (current_len &lt; -1)<br>
+ =A0 =A0 =A0 =A0 =A0 continue; /* Should we abort here? */<br>
=A0 =A0 =A0 =A0 =A0 if (current_len =3D=3D -1)<br>
=A0 =A0 =A0 =A0 =A0 =A0 {<br>
- =A0 =A0 =A0 =A0 =A0 =A0 order_num =3D i;<br>
- =A0 =A0 =A0 =A0 =A0 =A0 have_order_num =3D 1;<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 if (!have_order_num)<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 {<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 order_num =3D i;<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 have_order_num =3D 1;<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 }<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 continue;<br>
=A0 =A0 =A0 =A0 =A0 =A0 }<br>
=A0 =A0 =A0 =A0 =A0 if (current_len &lt; (distrib16_len + 1) * sizeof (grub=
_uint16_t)<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 + 6)<br>
@@ -369,9 +377,9 @@ grub_install_register_efi (grub_device_t efidir_grub_de=
v,<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0path=
8_len * GRUB_MAX_UTF16_PER_UTF8,<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(con=
st grub_uint8_t *) efifile_path,<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0path=
8_len, 0);<br>
- =A0filep-&gt;path_name[path16_len + 1] =3D 0;<br>
+ =A0filep-&gt;path_name[path16_len] =3D 0;<br>
=A0 =A0filep-&gt;header.length =3D sizeof (*filep) + (path16_len + 1) * siz=
eof (grub_uint16_t);<br>
- =A0pathptr =3D &amp;filep-&gt;path_name[path16_len + 2];<br>
+ =A0pathptr =3D &amp;filep-&gt;path_name[path16_len + 1];<br>
=A0 =A0endp =3D pathptr;<br>
=A0 =A0endp-&gt;type =3D GRUB_EFI_END_DEVICE_PATH_TYPE;<br>
=A0 =A0endp-&gt;subtype =3D GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;<br>
--<br>
tg: (f3b8170..) u/windows-efi-fixes (depends on: origin/windows-efi)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c37d286cba5104ed913551--

