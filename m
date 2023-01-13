Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGQkn-0006jU-8q
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 15:34:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGQki-0006j2-JE
 for grub-devel@gnu.org; Fri, 13 Jan 2023 15:34:16 -0500
Received: from mail-yb1-xb31.google.com ([2607:f8b0:4864:20::b31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGQkg-0004dl-HD
 for grub-devel@gnu.org; Fri, 13 Jan 2023 15:34:16 -0500
Received: by mail-yb1-xb31.google.com with SMTP id l139so23749718ybl.12
 for <grub-devel@gnu.org>; Fri, 13 Jan 2023 12:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=WH8mWKQLn0Xu+1btMEwu4iqwKCgn2otY1d6BG8TiVTo=;
 b=MH9Nsm90vSQZ8Qko4WLQeLCjvzKcBQmnZWXatan/3rSB1wriIPlmxlT9kz9BMtAL97
 M7ebq19d6DeL4Qvt8Jei2BeNi6kjIHmXNg32NbAWEI93rqHFR4P9BcF/MisROH9IhjPm
 ayGXMANirkQeW8UUCr1jDoYLt+h9sROJj0xw0HRLx9oac+XokKjNyd5yEZXE8E1yhM3Q
 0QMgZ0vUnNReucJ/HzE+AgBTUi0rrgm8mH+seQ3k2/JpIzIICgjrMwYch8EEL7eRfk+d
 7EZvhuy4VcwXztxmoTaD3jxwVPMCUov/lIvORo1OYsiK8WvePvd4Hk85QAn08tBeBc77
 XSBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=WH8mWKQLn0Xu+1btMEwu4iqwKCgn2otY1d6BG8TiVTo=;
 b=CQy8oTFMunV3inO91EKsjbqWXob1GaRQC4RgCLD7yMq72yGdRetWslTB2aOnQq4yQs
 4MuD79Qna1qMj8MrfGxmjc80xdeLYJIABrQDTxDSD+6/PmrocLjZOtMHth08Lx7bHHSj
 vL6UL+TOZBt3oLcKUBlk1YkKG5HQIWQA1wrulwtoflZBqoRwrzSJrhEUCvx8itL/mEpX
 wL6HjsQEWX0r+c9KcTIpRGGrzmQTP8rcmtAuR6ecIw7H2UlW2SJZakfGdmn2CvDpiVOW
 EHeF3y/FR2Yu72X55ETgXuEJWKWLaFfQ4vq/hprZP2VTX1Rp34qyvuzZuLmZeRXMV1DP
 P+aA==
X-Gm-Message-State: AFqh2ko7HEpXwJJOHf+VbutaICHmyH76sTWaAe1Pre7dNBKMD1+djnAJ
 pkFLUFbo/wZJ5nIOGdzCRrrTh04WBtBmCYi12UWZVUywu0E=
X-Google-Smtp-Source: AMrXdXu3MyqmkmVjbA4lwBYcUMZZlygcP3YOLeYwb0qyjjxGSNbYLlUG3oGPaUsasTA60lzkUX8ucCB8ntn6aEpcCeA=
X-Received: by 2002:a25:4b05:0:b0:6f6:b327:68a with SMTP id
 y5-20020a254b05000000b006f6b327068amr10209161yba.189.1673642052918; Fri, 13
 Jan 2023 12:34:12 -0800 (PST)
MIME-Version: 1.0
References: <20230113202651.15607-1-rharwood@redhat.com>
 <20230113202651.15607-3-rharwood@redhat.com>
In-Reply-To: <20230113202651.15607-3-rharwood@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Jan 2023 23:34:01 +0300
Message-ID: <CAEaD8JM9z06geiryQQcRuSFnaSXKtT+TDXZ+67BtnFpTc9uJbA@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] Fix prefix and root on ppc64le CDs
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000ba28a05f22b280e"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b31;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb31.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 Jan 2023 20:34:18 -0000

--0000000000000ba28a05f22b280e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The ,0 suffix sounds like a bug in a detection
As for the prefix, can=E2=80=98t we solve it by setting prefix properly.
If there is really no better solution (doubtful) then it needs to be
restricted to chrp platforms and even there, probably only a subset
On Fri, 13 Jan 2023 at 23:27, Robbie Harwood <rharwood@redhat.com> wrote:

> CHRP requires grub at /boot/grub.  On CDs, this means any other prefix
> will be invalid.  In particular, a distro grub might prefer /grub2 - but
> prefix is hardcoded into the signed core.elf, and will always be wrong
> here.
>
> Also work around a conflict between OF naming and that used by
> part_msdos: on CDs, we always want the raw device.  This fixes an issue
> where grub would successfully load the menu from an image, but then
> produce the error:
>
>     error: ../../grub-core/net/net.c:1552:disk `ieee1275/cdrom,0' not
> found.
>
> and fail to boot further.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/kern/main.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
> index 731c07c290..0a24fe38e4 100644
> --- a/grub-core/kern/main.c
> +++ b/grub-core/kern/main.c
> @@ -216,6 +216,23 @@ grub_set_prefix_and_root (void)
>           grub_free (prefix_set);
>         }
>        grub_env_set ("root", device);
> +
> +#ifdef __powerpc__
> +      /* When booting from a CD, if part_msdos is enabled, grub will
> detect
> +         and create access points starting at (ieee1275/cdrom,msdos1).
> +         However, the device detection and OF name transformation will
> produce
> +         a device named (ieee1275/cdrom,0) - i.e., missing the msdos and
> also
> +         differently indexed.  Furthermore, CHRP mandates boot/grub as
> prefix,
> +         but our signed images are built with /grub2 to reflect installe=
d
> +         systems.  Just ignore both messes.
> +       */
> +      if (!grub_strncmp (device[0] =3D=3D '(' ? device + 1 : device,
> +                         "ieee1275/cdrom", grub_strlen
> ("ieee1275/cdrom")))
> +        {
> +          grub_env_set ("prefix", "/boot/grub");
> +          grub_env_set ("root", "ieee1275/cdrom");
> +        }
> +#endif
>      }
>
>    grub_free (device);
> --
> 2.39.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
--=20
Regards
Vladimir 'phcoder' Serbinenko

--0000000000000ba28a05f22b280e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><br></div><div dir=3D"auto">The ,0 suffix sounds like a bug in a detec=
tion</div><div dir=3D"auto">As for the prefix, can=E2=80=98t we solve it by=
 setting prefix properly.</div><div dir=3D"auto">If there is really no bett=
er solution (doubtful) then it needs to be restricted to chrp platforms and=
 even there, probably only a subset<br><div class=3D"gmail_quote" dir=3D"au=
to"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, 13 Jan 2023 at 23:27, Rob=
bie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com">rharwood@redhat.com<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left-width:1px;border-left-style:solid;padding-left=
:1ex;border-left-color:rgb(204,204,204)">CHRP requires grub at /boot/grub.=
=C2=A0 On CDs, this means any other prefix<br>
will be invalid.=C2=A0 In particular, a distro grub might prefer /grub2 - b=
ut<br>
prefix is hardcoded into the signed core.elf, and will always be wrong<br>
here.<br>
<br>
Also work around a conflict between OF naming and that used by<br>
part_msdos: on CDs, we always want the raw device.=C2=A0 This fixes an issu=
e<br>
where grub would successfully load the menu from an image, but then<br>
produce the error:<br>
<br>
=C2=A0 =C2=A0 error: ../../grub-core/net/net.c:1552:disk `ieee1275/cdrom,0&=
#39; not found.<br>
<br>
and fail to boot further.<br>
<br>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/main.c | 17 +++++++++++++++++<br>
=C2=A01 file changed, 17 insertions(+)<br>
<br>
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c<br>
index 731c07c290..0a24fe38e4 100644<br>
--- a/grub-core/kern/main.c<br>
+++ b/grub-core/kern/main.c<br>
@@ -216,6 +216,23 @@ grub_set_prefix_and_root (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (prefix_set);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (&quot;root&quot;, device);<br>
+<br>
+#ifdef __powerpc__<br>
+=C2=A0 =C2=A0 =C2=A0 /* When booting from a CD, if part_msdos is enabled, =
grub will detect<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0and create access points starting at (ie=
ee1275/cdrom,msdos1).<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0However, the device detection and OF nam=
e transformation will produce<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0a device named (ieee1275/cdrom,0) - i.e.=
, missing the msdos and also<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0differently indexed.=C2=A0 Furthermore, =
CHRP mandates boot/grub as prefix,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0but our signed images are built with /gr=
ub2 to reflect installed<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0systems.=C2=A0 Just ignore both messes.<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 if (!grub_strncmp (device[0] =3D=3D &#39;(&#39; ? dev=
ice + 1 : device,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;ieee1275/cdrom&quot;, grub_strlen (&quot;ieee1275/cd=
rom&quot;)))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_env_set (&quot;prefix&quot;, &quot=
;/boot/grub&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_env_set (&quot;root&quot;, &quot;i=
eee1275/cdrom&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+#endif<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0grub_free (device);<br>
-- <br>
2.39.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>-- <br><div dir=3D"ltr" class=3D"gmail_signature" =
data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Se=
rbinenko<br></div>

--0000000000000ba28a05f22b280e--

