Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLPqk-0005Pl-D9
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2022 10:04:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39254)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oLPqi-0005Pa-KM
 for grub-devel@gnu.org; Tue, 09 Aug 2022 10:04:48 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630]:44575)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oLPqg-0006f7-Ph
 for grub-devel@gnu.org; Tue, 09 Aug 2022 10:04:48 -0400
Received: by mail-ej1-x630.google.com with SMTP id qn6so10588539ejc.11
 for <grub-devel@gnu.org>; Tue, 09 Aug 2022 07:04:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=y7ey9oQ+6PxAUZizw5sWQ89grO/fuWH3zCFEYZiTP88=;
 b=OYVy48WWYLpYN8N8KFwmCMiCinRygWYDcsQkHEBtoNJcg3C/Un8iyjuhIL2zfk5sG7
 6ebYhiRdO1AZHAFEaPDGehy95jv8yaFE06zr2jVZ47HQtiduWYHeljvnmD55XJJHsPGI
 KCWkg+lowoMmcvPa0IkzncRk0dXyIzdMojdpDg323HBXGYzP2695sQA4T92gIxgWuO3X
 eF1mzq47I/yzE4oUwhqlPd89dWzZmraIElbMbwNe8693jZ3K876ur1D1zvas2i8EIa6+
 /JO53EB0/AQT/poX/xzrG/qztOnGt6x2ePF2KgLZsbOpuAaeOzJ+iqjGgHdBaT7ncmSJ
 gAFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=y7ey9oQ+6PxAUZizw5sWQ89grO/fuWH3zCFEYZiTP88=;
 b=tGMK47QbtxzjHnud35BygZOakWbyb5hOghZ4Ek7XVpGB5s/xRfLMq1fyOPCaWBpR2B
 ORDS/R2ScaNtYJvgcquvv4p7/aG2+28G617lo5bzgoLUm/gfNhGjcUnaK+heFqNeyuAj
 lu1YaN13wxS/K9+dHVPDkn9ICDB+9614S/H7hyItWF/n/2P8RoZuFQnKXRynfUh6G0I1
 2xVXM7bqmKiztr0TpmVfO2NS6II2/B4Umkp/GWGp01Jus27FYRnfqnRcSmRmjmLRWMn1
 r/Hy8E//LAPnq4NUs7MD+JQNChf6rnPeGDtujkIE7HCJq36TKgwMUsl1u0b8X5K2k9PK
 f71A==
X-Gm-Message-State: ACgBeo0MyyUn08q4xwieej35T09anHiuVrEBrgv6JpIEhqqaaU2FgjOT
 fDqYAnKkW6UJ8USiecXutr08IlQTCGnU/ho9oUCrYEAgvfIsFg==
X-Google-Smtp-Source: AA6agR4zfpjDUKt9SCTe2CVlFYqHuzhUvbbP9KR5gbJ4/hSAaq2qX4uhx9Lmb583nonf3WwlXEVfagN7IwBWI1yDYUY=
X-Received: by 2002:a17:906:d0d0:b0:730:9352:7484 with SMTP id
 bq16-20020a170906d0d000b0073093527484mr17568853ejb.70.1660053884574; Tue, 09
 Aug 2022 07:04:44 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1660050047.git.darren.kenny@oracle.com>
 <81c91d3383b09b4992a269a292ee8094a8b81257.1660050047.git.darren.kenny@oracle.com>
In-Reply-To: <81c91d3383b09b4992a269a292ee8094a8b81257.1660050047.git.darren.kenny@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Aug 2022 16:04:32 +0200
Message-ID: <CAEaD8JNDSfc78ptd=DhfBNO=sJ-0Eyu5zSncT_+mGUmZoOYGjQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] util: confirm directory creation in
 grub_install_mkdir_p
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000191f2c05e5cf6a99"
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Aug 2022 14:04:48 -0000

--000000000000191f2c05e5cf6a99
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Did you test the case when some of components exist and are symlinks? E.g.
/temp being a symlinkto /var/tmp

Le mar. 9 ao=C3=BBt 2022, 15:30, Darren Kenny <darren.kenny@oracle.com> a =
=C3=A9crit :

> Because grub_util_mkdir() is implemented to not return a value on any
> platform, grub_instal_mkdir_p can test for success by confirming that
> the directory requested exists after attempting to create it, otherwise
> it should fail with an error and exit.
>
> While fixing this, a flaw in the logic was shown, where the first match
> of the path separator, which almost always was the first character in
> the path (e.g. /boot/grub2) would result in creating a directory with an
> empty name (i.e. ""). To avoid that, it should skip the handling of the
> path separator where p is pointing to the first character.
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> ---
>  util/grub-install-common.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> index 347558bf5412..035293c2357e 100644
> --- a/util/grub-install-common.c
> +++ b/util/grub-install-common.c
> @@ -173,15 +173,20 @@ grub_install_mkdir_p (const char *dst)
>    char *p;
>    for (p =3D t; *p; p++)
>      {
> -      if (is_path_separator (*p))
> +      if (is_path_separator (*p) && p !=3D t)
>         {
>           char s =3D *p;
>           *p =3D '\0';
>           grub_util_mkdir (t);
> +         if (!grub_util_is_directory(t))
> +           grub_util_error (_("failed to make directory: '%s'"), t);
> +
>           *p =3D s;
>         }
>      }
>    grub_util_mkdir (t);
> +  if (!grub_util_is_directory(t))
> +    grub_util_error (_("failed to make directory: '%s'"), t);
>    free (t);
>  }
>
> --
> 2.31.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000191f2c05e5cf6a99
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Did you test the case when some of components exist and a=
re symlinks? E.g. /temp being a symlinkto /var/tmp</div><br><div class=3D"g=
mail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 9 ao=C3=BBt 2022,=
 15:30, Darren Kenny &lt;<a href=3D"mailto:darren.kenny@oracle.com">darren.=
kenny@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">Because grub_util_mkdir() is implemented to not return a value on=
 any<br>
platform, grub_instal_mkdir_p can test for success by confirming that<br>
the directory requested exists after attempting to create it, otherwise<br>
it should fail with an error and exit.<br>
<br>
While fixing this, a flaw in the logic was shown, where the first match<br>
of the path separator, which almost always was the first character in<br>
the path (e.g. /boot/grub2) would result in creating a directory with an<br=
>
empty name (i.e. &quot;&quot;). To avoid that, it should skip the handling =
of the<br>
path separator where p is pointing to the first character.<br>
<br>
Signed-off-by: Darren Kenny &lt;<a href=3D"mailto:darren.kenny@oracle.com" =
target=3D"_blank" rel=3D"noreferrer">darren.kenny@oracle.com</a>&gt;<br>
---<br>
=C2=A0util/grub-install-common.c | 7 ++++++-<br>
=C2=A01 file changed, 6 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/util/grub-install-common.c b/util/grub-install-common.c<br>
index 347558bf5412..035293c2357e 100644<br>
--- a/util/grub-install-common.c<br>
+++ b/util/grub-install-common.c<br>
@@ -173,15 +173,20 @@ grub_install_mkdir_p (const char *dst)<br>
=C2=A0 =C2=A0char *p;<br>
=C2=A0 =C2=A0for (p =3D t; *p; p++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 if (is_path_separator (*p))<br>
+=C2=A0 =C2=A0 =C2=A0 if (is_path_separator (*p) &amp;&amp; p !=3D t)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char s =3D *p;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *p =3D &#39;\0&#39;;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_mkdir (t);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!grub_util_is_directory(t))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;failed t=
o make directory: &#39;%s&#39;&quot;), t);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *p =3D s;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0grub_util_mkdir (t);<br>
+=C2=A0 if (!grub_util_is_directory(t))<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;failed to make directory: &#39;%s&#=
39;&quot;), t);<br>
=C2=A0 =C2=A0free (t);<br>
=C2=A0}<br>
<br>
-- <br>
2.31.1<br>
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

--000000000000191f2c05e5cf6a99--

