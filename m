Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9rOn-0001k5-FW
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 09:22:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33290)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1j9rOh-0001gN-AD
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:22:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1j9rOf-0003Iy-Me
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:22:47 -0500
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:36271)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1j9rOf-0003Hh-Ed
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:22:45 -0500
Received: by mail-ed1-x542.google.com with SMTP id a13so6990943edh.3
 for <grub-devel@gnu.org>; Thu, 05 Mar 2020 06:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=9s53oP0pvZR6orzxQRhNvRXaSF2vGwzUAcp5wJoq7ME=;
 b=pWUmNtimyrl/LQ6FVp7Bynb46/C5jgjcPtaNgFCJpacZOfzTT77UPXMibnIPL7wIxQ
 2jEIgvq3+bsEHbG9+7v/D5MktvySbwmb/coOaJkhLECx7F4LlGNs3yw5DtK+iIL+CkU5
 SH+SiPkuuqXjVlyYFI+hFzk2Hgxh15p3bOjrZZitPwhOMvf8H/4Hq8T59ppKxBuY11XI
 8F1XLsubFvdbWT8VBzoxESypR72JygJ2OsZXyxkx1k+fC0a6rO561IFEgkbrimp4Ul3j
 G9puffT9clch+y0IvBo8mSK/tBw8UdCS4/5B89czxCtlRN3Ahak53jKEIQJ0zW56xibD
 p3vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=9s53oP0pvZR6orzxQRhNvRXaSF2vGwzUAcp5wJoq7ME=;
 b=gtdKzHDiIAJNVPOH8F6c5qQmtJBVVqioZHrviE8sq3Hi6MumScEppXMHuRFZ3LJMEz
 cynYJP7Hmwtt2J8ZKYVhxkbepNZIpKrLogHZc+c7CihdKxxMChzdsxVdgQoCE+cdPkbW
 /0l2WPgkhURrO8osOMAMYOj2ZX3CgjqjNWgvtU3skmc3JnSN172Nn8WRKge/lKElkXXp
 yOV6ijkJ8dUw0cl1VDSy4U2tsuQtwZdrffZSRsfBpoybehDm3/GwNAfVxn3Tkr2soBk0
 wmTMs2xqQJVdBESYoXDTb7QDs2ObHofdm3MyuBiqa3BMNxR0MMETtTc69N4My/MFw/Gd
 3F8A==
X-Gm-Message-State: ANhLgQ3CouWnIwbf3Xm2Jyyf7lAf36IpvHeir9cSriRT0T04hTWx+rwX
 eqxQt2aGe04FBF5xA8mgKzERRbaK4dtritYhtewttDUa
X-Google-Smtp-Source: ADFU+vu7YDeEb3evRKRkEQdvJD53Kb0yRwvXeNem/dELdNACmhbv/C7b2vnw8vovPyKoWDI/b3gEPWN47YLNVs88+7A=
X-Received: by 2002:a17:906:e249:: with SMTP id
 gq9mr7925627ejb.50.1583418162734; 
 Thu, 05 Mar 2020 06:22:42 -0800 (PST)
MIME-Version: 1.0
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
In-Reply-To: <20200304115851.3474263-9-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 5 Mar 2020 15:22:31 +0100
Message-ID: <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000001eeb2805a01c45e9"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 05 Mar 2020 14:22:49 -0000

--0000000000001eeb2805a01c45e9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please evaluate size increase for this. In the past passing file and line
number to grub_dprintf was a huge source of increased Kern and core size

Le mer. 4 mars 2020 =C3=A0 13:01, Javier Martinez Canillas <javierm@redhat.=
com>
a =C3=A9crit :

> From: Peter Jones <pjones@redhat.com>
>
> Add file and line to grub_error() output to make troubleshooting easier.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/kern/err.c | 13 +++++++++++--
>  include/grub/err.h   |  5 ++++-
>  2 files changed, 15 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c
> index 53c734de70e..aebfe0cf839 100644
> --- a/grub-core/kern/err.c
> +++ b/grub-core/kern/err.c
> @@ -33,15 +33,24 @@ static struct grub_error_saved
> grub_error_stack_items[GRUB_ERROR_STACK_SIZE];
>  static int grub_error_stack_pos;
>  static int grub_error_stack_assert;
>
> +#ifdef grub_error
> +#undef grub_error
> +#endif
> +
>  grub_err_t
> -grub_error (grub_err_t n, const char *fmt, ...)
> +grub_error (grub_err_t n, const char *file, const int line, const char
> *fmt, ...)
>  {
>    va_list ap;
> +  int m;
>
>    grub_errno =3D n;
>
> +  m =3D grub_snprintf (grub_errmsg, sizeof (grub_errmsg), "%s:%d:", file=
,
> line);
> +  if (m < 0)
> +    m =3D 0;
> +
>    va_start (ap, fmt);
> -  grub_vsnprintf (grub_errmsg, sizeof (grub_errmsg), _(fmt), ap);
> +  grub_vsnprintf (grub_errmsg + m, sizeof (grub_errmsg) - m, _(fmt), ap)=
;
>    va_end (ap);
>
>    return n;
> diff --git a/include/grub/err.h b/include/grub/err.h
> index 24ba9f5f592..b68bbec3c72 100644
> --- a/include/grub/err.h
> +++ b/include/grub/err.h
> @@ -85,7 +85,10 @@ struct grub_error_saved
>  extern grub_err_t EXPORT_VAR(grub_errno);
>  extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];
>
> -grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...);
> +grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, cons=
t
> int line, const char *fmt, ...);
> +
> +#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt,
> ##__VA_ARGS__)
> +
>  void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__
> ((noreturn));
>  void EXPORT_FUNC(grub_error_push) (void);
>  int EXPORT_FUNC(grub_error_pop) (void);
> --
> 2.24.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001eeb2805a01c45e9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Please evaluate size increase for this. In the past passi=
ng file and line number to grub_dprintf was a huge source of increased Kern=
 and core size</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le mer. 4 mars 2020 =C3=A0 13:01, Javier Martinez Canillas =
&lt;<a href=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Peter Jones &l=
t;<a href=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=3D"noreferrer"=
>pjones@redhat.com</a>&gt;<br>
<br>
Add file and line to grub_error() output to make troubleshooting easier.<br=
>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
---<br>
<br>
=C2=A0grub-core/kern/err.c | 13 +++++++++++--<br>
=C2=A0include/grub/err.h=C2=A0 =C2=A0|=C2=A0 5 ++++-<br>
=C2=A02 files changed, 15 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c<br>
index 53c734de70e..aebfe0cf839 100644<br>
--- a/grub-core/kern/err.c<br>
+++ b/grub-core/kern/err.c<br>
@@ -33,15 +33,24 @@ static struct grub_error_saved grub_error_stack_items[G=
RUB_ERROR_STACK_SIZE];<br>
=C2=A0static int grub_error_stack_pos;<br>
=C2=A0static int grub_error_stack_assert;<br>
<br>
+#ifdef grub_error<br>
+#undef grub_error<br>
+#endif<br>
+<br>
=C2=A0grub_err_t<br>
-grub_error (grub_err_t n, const char *fmt, ...)<br>
+grub_error (grub_err_t n, const char *file, const int line, const char *fm=
t, ...)<br>
=C2=A0{<br>
=C2=A0 =C2=A0va_list ap;<br>
+=C2=A0 int m;<br>
<br>
=C2=A0 =C2=A0grub_errno =3D n;<br>
<br>
+=C2=A0 m =3D grub_snprintf (grub_errmsg, sizeof (grub_errmsg), &quot;%s:%d=
:&quot;, file, line);<br>
+=C2=A0 if (m &lt; 0)<br>
+=C2=A0 =C2=A0 m =3D 0;<br>
+<br>
=C2=A0 =C2=A0va_start (ap, fmt);<br>
-=C2=A0 grub_vsnprintf (grub_errmsg, sizeof (grub_errmsg), _(fmt), ap);<br>
+=C2=A0 grub_vsnprintf (grub_errmsg + m, sizeof (grub_errmsg) - m, _(fmt), =
ap);<br>
=C2=A0 =C2=A0va_end (ap);<br>
<br>
=C2=A0 =C2=A0return n;<br>
diff --git a/include/grub/err.h b/include/grub/err.h<br>
index 24ba9f5f592..b68bbec3c72 100644<br>
--- a/include/grub/err.h<br>
+++ b/include/grub/err.h<br>
@@ -85,7 +85,10 @@ struct grub_error_saved<br>
=C2=A0extern grub_err_t EXPORT_VAR(grub_errno);<br>
=C2=A0extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];<br>
<br>
-grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...);<b=
r>
+grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, const =
int line, const char *fmt, ...);<br>
+<br>
+#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt, ##=
__VA_ARGS__)<br>
+<br>
=C2=A0void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__ ((n=
oreturn));<br>
=C2=A0void EXPORT_FUNC(grub_error_push) (void);<br>
=C2=A0int EXPORT_FUNC(grub_error_pop) (void);<br>
-- <br>
2.24.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001eeb2805a01c45e9--

