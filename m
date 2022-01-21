Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nAlDL-0002K0-Ab
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2022 23:07:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:32932)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nAlDI-0002Js-Rb
 for grub-devel@gnu.org; Thu, 20 Jan 2022 23:07:48 -0500
Received: from [2607:f8b0:4864:20::52b] (port=34567
 helo=mail-pg1-x52b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nAlDG-0003bM-Cs
 for grub-devel@gnu.org; Thu, 20 Jan 2022 23:07:48 -0500
Received: by mail-pg1-x52b.google.com with SMTP id v3so1889331pgc.1
 for <grub-devel@gnu.org>; Thu, 20 Jan 2022 20:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=abWLSFbfSyYH3NndkXNgU+8DQzXPQPQa31uEcTH+OKA=;
 b=uZRsWIG1qcjmaGg8y8THSlpQTLGeKEtcqK/VMFRZDM3bDfQZLT2L1eqkccCOnj4LGR
 6sqFuLRinGmcKGZGHFtv3S54z7C9o0E8WHxoh3yc9vELtVcFlVsj7Z01liaDljVkfAto
 QybSAs6tv6BYqyGhZDEvXQQWNEui5OkxGKkuO0f5eAJKhFYHIoHIa7FmKphfOuZ5SJrc
 JshK77cl1ztjy63NjgMuD7dj8B6IVx7wrdKHDC7Eo5q/NsrfhPr3DxATNr+CyQqgrhnM
 03nYL7pVDORTMrxtOrjSN8vki4WmeaQGyMXlfavAGkRUFPEAZfcshbEwRu00vcokWVXc
 bn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=abWLSFbfSyYH3NndkXNgU+8DQzXPQPQa31uEcTH+OKA=;
 b=UG8aPI+Xd8jlpA4b1WWtLh/AuZqEN5IlVJjZx2+iypQUGm4A9IntwvQyFlOx/AsFcc
 UzSvXVWIxMWLof8HGBW7IHY1Ht6IU/Kmm0UZFryqKLvWISAIqcy7C03PZ1KE3CosLAQU
 DnlgMqQ9JDcn7DgdB+R0JbaCrH78pPzxjO3kwUhe1qeXzsWLslz4eITfs4GRNbbpOGCj
 i7/TpzOXmwA23WQuf7xIvHgogGJh8S9o+kO4fF3vLsMjfmecb0B1AYi2ch9f7YA9uhDd
 ZcG6cJcflXiQXUejnAKZvWXRfFb3Byd7IC5TQXhfT8AQNTAGeLUpkIJxF+7dpkYdhpJI
 zzuA==
X-Gm-Message-State: AOAM530Sfge7NxxivqrCymnoaFFn/51wp4Yb/Lu6sU9dgbhRCKbJZFY4
 pLAYoH9wcnm6nJOfuRbIYjImt4r6aWcMeA==
X-Google-Smtp-Source: ABdhPJzv4L/Zbg/+XhpUQ0JDWVHrM7tPYFFbiwrLhR4xAAjaiAsPQy3pnk4IHSTDtKb+CvmUqoq4Bg==
X-Received: by 2002:a63:d456:: with SMTP id i22mr1645151pgj.43.1642738064340; 
 Thu, 20 Jan 2022 20:07:44 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id lx10sm9318921pjb.4.2022.01.20.20.07.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Jan 2022 20:07:44 -0800 (PST)
Date: Thu, 20 Jan 2022 22:05:16 -0600
From: Glenn Washburn <development@efficientek.com>
To: Didier Spaier <didier@slint.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 2/2] mkconfig: use distro sorts when available
Message-ID: <20220120220516.5012e850@crass-HP-ZBook-15-G2>
In-Reply-To: <062fa313-171d-0214-fc5e-8b83650b361e@slint.fr>
References: <20220120164523.8841-1-rharwood@redhat.com>
 <20220120164523.8841-3-rharwood@redhat.com>
 <062fa313-171d-0214-fc5e-8b83650b361e@slint.fr>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::52b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 21 Jan 2022 04:07:49 -0000

On Thu, 20 Jan 2022 23:07:10 +0100
Didier Spaier <didier@slint.fr> wrote:

> Hi Robbie and All,
>=20
> Do i understand correctly that this will not change anything for distribu=
tions
> (like Slint, based on Slackware, that I maintain) that are neither Debian=
-likes
> nor Fedora-likes?

It shouldn't change anything in the sense that you as a maintainer need
to do anything. At worst, it should fall back to the current bahavior
with a slight improvement. If Slint/Slack has dpkg or rpmdev-vercmp
installed, those will be used to do the version comparison. This should
be better than the current case, unless the Slint/Slack versioning
scheme is radically different than what those packages expect.

Glenn

>=20
> Cheers,
> Didier
>=20
> Le 20/01/2022 =C3=A0 17:45, Robbie Harwood a =C3=A9crit=C2=A0:
> > For Debian-likes and Fedora-likes, use the distribution's sorting tools
> > to determine the latest package before falling back to sort(1).  While
> > Fedora's rpmdev-vercmp(1) is likely unavailable, Debian's is built into
> > dpkg itself, and hence likely present.
> >=20
> > Refactor to remove unused code and make it easy to add other package
> > managers as needed.
> >=20
> > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > ---
> >  util/grub-mkconfig_lib.in | 90 +++++++++++++++++++++------------------
> >  1 file changed, 49 insertions(+), 41 deletions(-)
> >=20
> > diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> > index 23d41475f..cc0ab790e 100644
> > --- a/util/grub-mkconfig_lib.in
> > +++ b/util/grub-mkconfig_lib.in
> > @@ -200,62 +200,70 @@ grub_file_is_not_garbage ()
> >    return 0
> >  }
> > =20
> > -version_sort ()
> > +# A $SORT function returns 0 if $1 is newer than $2, and 1 otherwise. =
 Other
> > +# package managers can be plugged in here as needed with their own fun=
ctions.
> > +sort_dpkg ()
> >  {
> > -  case $version_sort_sort_has_v in
> > -    yes)
> > -      LC_ALL=3DC sort -V;;
> > -    no)
> > -      LC_ALL=3DC sort -n;;
> > -    *)
> > -      if sort -V </dev/null > /dev/null 2>&1; then
> > -        version_sort_sort_has_v=3Dyes
> > -	LC_ALL=3DC sort -V
> > -      else
> > -        version_sort_sort_has_v=3Dno
> > -        LC_ALL=3DC sort -n
> > -      fi;;
> > -   esac
> > +  left=3D"`echo "$1" | sed -e "s/^[^0-9]*//"`"
> > +  right=3D"`echo "$2" | sed -e "s/^[^0-9]*//"`"
> > +  dpkg --compare-versions "$left" gt "$right"
> >  }
> > =20
> > -version_test_numeric ()
> > +sort_rpm ()
> >  {
> > -  version_test_numeric_a=3D"$1"
> > -  version_test_numeric_cmp=3D"$2"
> > -  version_test_numeric_b=3D"$3"
> > -  if [ "$version_test_numeric_a" =3D "$version_test_numeric_b" ] ; then
> > -    case "$version_test_numeric_cmp" in
> > -      ge|eq|le) return 0 ;;
> > -      gt|lt) return 1 ;;
> > -    esac
> > -  fi
> > -  if [ "$version_test_numeric_cmp" =3D "lt" ] ; then
> > -    version_test_numeric_c=3D"$version_test_numeric_a"
> > -    version_test_numeric_a=3D"$version_test_numeric_b"
> > -    version_test_numeric_b=3D"$version_test_numeric_c"
> > -  fi
> > -  if (echo "$version_test_numeric_a" ; echo "$version_test_numeric_b")=
 | version_sort | head -n 1 | grep -qx "$version_test_numeric_b" ; then
> > -    return 0
> > -  else
> > -    return 1
> > +  left=3D"`echo "$1" | sed -e "s/^[^0-9]*//"`"
> > +  right=3D"`echo "$2" | sed -e "s/^[^0-9]*//"`"
> > +  rpmdev-vercmp "$left" "$right" >/dev/null
> > +  if [ $? -eq 12 ]; then
> > +    return 0;
> >    fi
> > +  return 1;
> > +}
> > +
> > +sort_V ()
> > +{
> > +  left=3D"`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > +  right=3D"`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > +  printf "$left\n$right\n" | LC_ALL=3DC sort -V | head -n1 | grep -qx =
"$right"
> > +}
> > +
> > +sort_n ()
> > +{
> > +  left=3D"`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > +  right=3D"`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > +  printf "$left\n$right\n" | LC_ALL=3DC sort -n | head -n1 | grep -qx =
"$right"
> >  }
> > =20
> >  version_test_gt ()
> >  {
> > -  version_test_gt_a=3D"`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > -  version_test_gt_b=3D"`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > -  version_test_gt_cmp=3Dgt
> > +  version_test_gt_a=3D"$1"
> > +  version_test_gt_b=3D"$2"
> > +
> >    if [ "x$version_test_gt_b" =3D "x" ] ; then
> >      return 0
> >    fi
> >    case "$version_test_gt_a:$version_test_gt_b" in
> >      *.old:*.old) ;;
> > -    *.old:*) version_test_gt_a=3D"`echo "$version_test_gt_a" | sed -e =
's/\.old$//'`" ; version_test_gt_cmp=3Dgt ;;
> > -    *:*.old) version_test_gt_b=3D"`echo "$version_test_gt_b" | sed -e =
's/\.old$//'`" ; version_test_gt_cmp=3Dge ;;
> > +    *.old:*) version_test_gt_a=3D"`echo "$version_test_gt_a" | sed -e =
's/\.old$//'`" ;;
> > +    *:*.old) version_test_gt_b=3D"`echo "$version_test_gt_b" | sed -e =
's/\.old$//'`" ;;
> >    esac
> > -  version_test_numeric "$version_test_gt_a" "$version_test_gt_cmp" "$v=
ersion_test_gt_b"
> > -  return "$?"
> > +
> > +  if [ "$version_test_gt_a" =3D "$version_test_gt_b" ]; then
> > +    return 1;
> > +  fi
> > +
> > +  if [ x"$SORT" =3D x ]; then
> > +    if command -v rpmdev-vercmp >/dev/null; then
> > +      SORT=3Dsort_rpm
> > +    elif command -v dpkg >/dev/null; then
> > +      SORT=3Dsort_dpkg
> > +    elif sort -V </dev/null > /dev/null 2>&1; then
> > +      SORT=3Dsort_V
> > +    else
> > +      SORT=3Dsort_n
> > +    fi
> > +  fi
> > +  $SORT "$version_test_gt_a" "$version_test_gt_b"
> >  }
> > =20
> >  version_find_latest ()
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

