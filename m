Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E5B2CF8540
	for <grub-devel@archiver.kernel.org>; Wed,  2 Oct 2024 22:28:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sw7pL-00053J-L5; Wed, 02 Oct 2024 18:28:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sw7pJ-000532-4t
 for grub-devel@gnu.org; Wed, 02 Oct 2024 18:28:09 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sw7pF-0000nd-GN
 for grub-devel@gnu.org; Wed, 02 Oct 2024 18:28:07 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2fabb837ddbso4022391fa.1
 for <grub-devel@gnu.org>; Wed, 02 Oct 2024 15:28:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727908081; x=1728512881; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Hv9d9JSjeYjtEXFmuIo4nam5Oyo7JVGw7Kw/fR/YL74=;
 b=j2bo/Hqdsz2lWi12F95fJzewLYWfcFxuQ6ecepmJa1cRP3TVty/sTojkzCE1Gvo44n
 nReaH9Yem1vSNRWaQIh6CqRNoIOeEhLFe5O8wHMu4JDNpLhtNw+n5H/54meg2MEREEpR
 7Pqtnam/Ml9/4/tOlawsS6A6fvCpHoQmMmK2zzQKELk+tNW6RMitcSJDJZK2ZZ8xHPrm
 ZsIwzIoIKiN+fdxiB3F+YbXkiLeerwZFQVy6Pu8btXrSuq3cJbZaflRzoqcp4lnJojEX
 FxS22ODdZ1UHfbgBmb6fuJeTrM7jQVwyGbHPjtdce2r6dZKvEtXQEymVgEKj0NaxcX0A
 xo7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727908081; x=1728512881;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Hv9d9JSjeYjtEXFmuIo4nam5Oyo7JVGw7Kw/fR/YL74=;
 b=NdryjqHDH6ETawoMHyiUx0kFoZKlqyWYWfwxJvAiozkqR2XaKv2pNcuCdCts/ak14F
 IQeQbAgN50rEZCw2hL5pFm/VNEHG3NDMEXNf+MIt1hWbeZYWumnk4utnL0nDTBR4tNQN
 USDuE56Uz1Uzk1Hr2Loyg83C+SyLbGoGKWfX8O8wJWzdLoZLHNjkJ8EnP21u3efUGg5y
 4FbvXOyUDnZF82KUcuLc2bgQAlQOJuWVm5rsE+fNqOSxZ8vO4E+6QvysRSUlnyoKcgSm
 RGP320btbgHn14UgZedZZaS++PyS0BJybKdHeoAU6PAjd0fCh2halc1OjqdzO4nM/Rnf
 2v/w==
X-Gm-Message-State: AOJu0YzpvYZKD4b3MRr/aqy+Q2+wACrl+qJ8IbmjbDk+QyXSE1j8qibk
 Lq7/O+vH+0XEcdDd2gV54NH3/bG9P2h0LHf8YMwEY9FDXAybEngGGALIl+PF/mqW2hVhWyJGUGn
 pHLNbRDyM7y3bhxu4WBrpOzjK1ogQotyO
X-Google-Smtp-Source: AGHT+IGDmuV+5HGiMjLdcFhUHDrI3yullGBZIieFmKn3dadm1oZ3v+M7k89xoQ7HoxiZF/F6CSsXPpGtDdzA2DnHWws=
X-Received: by 2002:a05:651c:501:b0:2fa:d604:e519 with SMTP id
 38308e7fff4ca-2fae1038792mr42505731fa.11.1727908080942; Wed, 02 Oct 2024
 15:28:00 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-9-lsandova@redhat.com>
 <CAEaD8JPmaw-+6A8srm2FLZTYbqge4DTxKZ3R7-VtPCjfeUN-NA@mail.gmail.com>
 <CACF7NTgFMB7F1BygXNOd3dX=dZ1SadhWSo+d9g74OB26QFywQQ@mail.gmail.com>
In-Reply-To: <CACF7NTgFMB7F1BygXNOd3dX=dZ1SadhWSo+d9g74OB26QFywQQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 3 Oct 2024 01:27:50 +0300
Message-ID: <CAEaD8JPBgnR==qwkm49=ULw0TDrRMjtD0Drx1aLPOF34VMV7kQ@mail.gmail.com>
Subject: Re: [PATCH 08/20] 20_ppc_terminfo.in: Migrate PPC from Yaboot to Grub2
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============3548026105214877169=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3548026105214877169==
Content-Type: multipart/alternative; boundary="0000000000005e8589062385f3a0"

--0000000000005e8589062385f3a0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looking at the patch: it's specific to ieee1275 not PPC. The reason is that
it operates on ofconsole. But then it means that the patch description
doesn't really match the intent. And neither does the name of the variable
as it's specific to ofconsole

Le mer. 2 oct. 2024, 20:12, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

>
>
> On Mon, Sep 30, 2024 at 12:57=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> Why is it ppc-specific?
>>
>
> IBM wrote this patch so this is why this is ppc specific, but you are
> right, it can apply to all archs. I will send a v2.
>
>
>
>>
>> Le lun. 30 sept. 2024, 20:49, Leo Sandoval <lsandova@redhat.com> a
>> =C3=A9crit :
>>
>>> From: Mark Hamzy <hamzy@us.ibm.com>
>>>
>>> Add configuration support for serial terminal consoles.  This will set
>>> the maximum screen size so that text is not overwritten.
>>>
>>> Signed-off-by: Mark Hamzy <hamzy@us.ibm.com>
>>> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
>>> ---
>>>  Makefile.util.def              |   7 ++
>>>  util/grub.d/20_ppc_terminfo.in | 114 +++++++++++++++++++++++++++++++++
>>>  2 files changed, 121 insertions(+)
>>>  create mode 100644 util/grub.d/20_ppc_terminfo.in
>>>
>>> diff --git a/Makefile.util.def b/Makefile.util.def
>>> index 9432365a9..09bfcadd9 100644
>>> --- a/Makefile.util.def
>>> +++ b/Makefile.util.def
>>> @@ -517,6 +517,13 @@ script =3D {
>>>    installdir =3D grubconf;
>>>  };
>>>
>>> +script =3D {
>>> +  name =3D '20_ppc_terminfo';
>>> +  common =3D util/grub.d/20_ppc_terminfo.in;
>>> +  installdir =3D grubconf;
>>> +  condition =3D COND_HOST_LINUX;
>>> +};
>>> +
>>>  script =3D {
>>>    name =3D '30_os-prober';
>>>    common =3D util/grub.d/30_os-prober.in;
>>> diff --git a/util/grub.d/20_ppc_terminfo.in b/util/grub.d/
>>> 20_ppc_terminfo.in
>>> new file mode 100644
>>> index 000000000..10d665868
>>> --- /dev/null
>>> +++ b/util/grub.d/20_ppc_terminfo.in
>>> @@ -0,0 +1,114 @@
>>> +#! /bin/sh
>>> +set -e
>>> +
>>> +# grub-mkconfig helper script.
>>> +# Copyright (C) 2006,2007,2008,2009,2010  Free Software Foundation, In=
c.
>>> +#
>>> +# GRUB is free software: you can redistribute it and/or modify
>>> +# it under the terms of the GNU General Public License as published by
>>> +# the Free Software Foundation, either version 3 of the License, or
>>> +# (at your option) any later version.
>>> +#
>>> +# GRUB is distributed in the hope that it will be useful,
>>> +# but WITHOUT ANY WARRANTY; without even the implied warranty of
>>> +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>>> +# GNU General Public License for more details.
>>> +#
>>> +# You should have received a copy of the GNU General Public License
>>> +# along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>>> +
>>> +prefix=3D@prefix@
>>> +exec_prefix=3D@exec_prefix@
>>> +bindir=3D@bindir@
>>> +libdir=3D@libdir@
>>> +. "@datadir@/@PACKAGE@/grub-mkconfig_lib"
>>> +
>>> +export TEXTDOMAIN=3D@PACKAGE@
>>> +export TEXTDOMAINDIR=3D@localedir@
>>> +
>>> +X=3D80
>>> +Y=3D24
>>> +TERMINAL=3Dofconsole
>>> +
>>> +argument () {
>>> +  opt=3D$1
>>> +  shift
>>> +
>>> +  if test $# -eq 0; then
>>> +      echo "$0: option requires an argument -- '$opt'" 1>&2
>>> +      exit 1
>>> +  fi
>>> +  echo $1
>>> +}
>>> +
>>> +check_terminfo () {
>>> +
>>> +  while test $# -gt 0
>>> +  do
>>> +    option=3D$1
>>> +    shift
>>> +
>>> +    case "$option" in
>>> +    terminfo | TERMINFO)
>>> +        ;;
>>> +
>>> +    -g)
>>> +        NEWXY=3D`argument $option "$@"`
>>> +        NEWX=3D`echo $NEWXY | cut -d x -f 1`
>>> +        NEWY=3D`echo $NEWXY | cut -d x -f 2`
>>> +
>>> +        if [ ${NEWX} -ge 80 ] ; then
>>> +          X=3D${NEWX}
>>> +        else
>>> +          echo "Warning: ${NEWX} is less than the minimum size of 80"
>>> +        fi
>>> +
>>> +        if [ ${NEWY} -ge 24 ] ; then
>>> +          Y=3D${NEWY}
>>> +        else
>>> +          echo "Warning: ${NEWY} is less than the minimum size of 24"
>>> +        fi
>>> +
>>> +        shift
>>> +        ;;
>>> +
>>> +    *)
>>> +#       # accept console or ofconsole
>>> +#       if [ "$option" !=3D "console" -a "$option" !=3D "ofconsole" ] =
; then
>>> +#         echo "Error: GRUB_TERMINFO unknown console: $option"
>>> +#         exit 1
>>> +#       fi
>>> +#       # perfer console
>>> +#       TERMINAL=3Dconsole
>>> +        # accept ofconsole
>>> +        if [ "$option" !=3D "ofconsole" ] ; then
>>> +          echo "Error: GRUB_TERMINFO unknown console: $option"
>>> +          exit 1
>>> +        fi
>>> +        # perfer console
>>> +        TERMINAL=3Dofconsole
>>> +        ;;
>>> +    esac
>>> +
>>> +  done
>>> +
>>> +}
>>> +
>>> +if ! uname -m | grep -q ppc ; then
>>> +  exit 0
>>> +fi
>>> +
>>> +if [ "x${GRUB_TERMINFO}" !=3D "x" ] ; then
>>> +  F1=3D`echo ${GRUB_TERMINFO} | cut -d " " -f 1`
>>> +
>>> +  if [ "${F1}" !=3D "terminfo" ] ; then
>>> +    echo "Error: GRUB_TERMINFO is set to \"${GRUB_TERMINFO}\" The firs=
t
>>> word should be terminfo."
>>> +    exit 1
>>> +  fi
>>> +
>>> +  check_terminfo ${GRUB_TERMINFO}
>>> +fi
>>> +
>>> +cat << EOF
>>> +  terminfo -g ${X}x${Y} ${TERMINAL}
>>> +EOF
>>> --
>>> 2.46.1
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000005e8589062385f3a0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Looking at the patch: it&#39;s specific to ieee1275 not P=
PC. The reason is that it operates on ofconsole. But then it means that the=
 patch description doesn&#39;t really match the intent. And neither does th=
e name of the variable as it&#39;s specific to ofconsole</div><br><div clas=
s=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 2 oct. 2024=
, 20:12, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">lsandova@r=
edhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Sep 30, 2024 at 12:57=E2=
=80=AFPM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcode=
r@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"auto">Why is it ppc-specific?</div></blockquote><div><br></div><div>IBM=
 wrote this patch so this is why this is ppc specific, but you are right, i=
t can apply to all archs. I will send a v2.</div><div><br></div><div>=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex"><br><div class=3D"g=
mail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 30 sept. 2024, 20=
:49, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" target=3D"_bla=
nk" rel=3D"noreferrer">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex">From: Mark Hamzy &lt=
;<a href=3D"mailto:hamzy@us.ibm.com" rel=3D"noreferrer noreferrer" target=
=3D"_blank">hamzy@us.ibm.com</a>&gt;<br>
<br>
Add configuration support for serial terminal consoles.=C2=A0 This will set=
<br>
the maximum screen size so that text is not overwritten.<br>
<br>
Signed-off-by: Mark Hamzy &lt;<a href=3D"mailto:hamzy@us.ibm.com" rel=3D"no=
referrer noreferrer" target=3D"_blank">hamzy@us.ibm.com</a>&gt;<br>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" re=
l=3D"noreferrer noreferrer" target=3D"_blank">rharwood@redhat.com</a>&gt;<b=
r>
---<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A07 ++<br>
=C2=A0util/grub.d/<a href=3D"http://20_ppc_terminfo.in" rel=3D"noreferrer n=
oreferrer noreferrer" target=3D"_blank">20_ppc_terminfo.in</a> | 114 ++++++=
+++++++++++++++++++++++++++<br>
=C2=A02 files changed, 121 insertions(+)<br>
=C2=A0create mode 100644 util/grub.d/<a href=3D"http://20_ppc_terminfo.in" =
rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">20_ppc_terminfo.=
in</a><br>
<br>
diff --git a/Makefile.util.def b/Makefile.util.def<br>
index 9432365a9..09bfcadd9 100644<br>
--- a/Makefile.util.def<br>
+++ b/Makefile.util.def<br>
@@ -517,6 +517,13 @@ script =3D {<br>
=C2=A0 =C2=A0installdir =3D grubconf;<br>
=C2=A0};<br>
<br>
+script =3D {<br>
+=C2=A0 name =3D &#39;20_ppc_terminfo&#39;;<br>
+=C2=A0 common =3D util/grub.d/<a href=3D"http://20_ppc_terminfo.in" rel=3D=
"noreferrer noreferrer noreferrer" target=3D"_blank">20_ppc_terminfo.in</a>=
;<br>
+=C2=A0 installdir =3D grubconf;<br>
+=C2=A0 condition =3D COND_HOST_LINUX;<br>
+};<br>
+<br>
=C2=A0script =3D {<br>
=C2=A0 =C2=A0name =3D &#39;30_os-prober&#39;;<br>
=C2=A0 =C2=A0common =3D util/grub.d/<a href=3D"http://30_os-prober.in" rel=
=3D"noreferrer noreferrer noreferrer" target=3D"_blank">30_os-prober.in</a>=
;<br>
diff --git a/util/grub.d/<a href=3D"http://20_ppc_terminfo.in" rel=3D"noref=
errer noreferrer noreferrer" target=3D"_blank">20_ppc_terminfo.in</a> b/uti=
l/grub.d/<a href=3D"http://20_ppc_terminfo.in" rel=3D"noreferrer noreferrer=
 noreferrer" target=3D"_blank">20_ppc_terminfo.in</a><br>
new file mode 100644<br>
index 000000000..10d665868<br>
--- /dev/null<br>
+++ b/util/grub.d/<a href=3D"http://20_ppc_terminfo.in" rel=3D"noreferrer n=
oreferrer noreferrer" target=3D"_blank">20_ppc_terminfo.in</a><br>
@@ -0,0 +1,114 @@<br>
+#! /bin/sh<br>
+set -e<br>
+<br>
+# grub-mkconfig helper script.<br>
+# Copyright (C) 2006,2007,2008,2009,2010=C2=A0 Free Software Foundation, I=
nc.<br>
+#<br>
+# GRUB is free software: you can redistribute it and/or modify<br>
+# it under the terms of the GNU General Public License as published by<br>
+# the Free Software Foundation, either version 3 of the License, or<br>
+# (at your option) any later version.<br>
+#<br>
+# GRUB is distributed in the hope that it will be useful,<br>
+# but WITHOUT ANY WARRANTY; without even the implied warranty of<br>
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See the<br>
+# GNU General Public License for more details.<br>
+#<br>
+# You should have received a copy of the GNU General Public License<br>
+# along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.org/lic=
enses/" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">http://w=
ww.gnu.org/licenses/</a>&gt;.<br>
+<br>
+prefix=3D@prefix@<br>
+exec_prefix=3D@exec_prefix@<br>
+bindir=3D@bindir@<br>
+libdir=3D@libdir@<br>
+. &quot;@datadir@/@PACKAGE@/grub-mkconfig_lib&quot;<br>
+<br>
+export TEXTDOMAIN=3D@PACKAGE@<br>
+export TEXTDOMAINDIR=3D@localedir@<br>
+<br>
+X=3D80<br>
+Y=3D24<br>
+TERMINAL=3Dofconsole<br>
+<br>
+argument () {<br>
+=C2=A0 opt=3D$1<br>
+=C2=A0 shift<br>
+<br>
+=C2=A0 if test $# -eq 0; then<br>
+=C2=A0 =C2=A0 =C2=A0 echo &quot;$0: option requires an argument -- &#39;$o=
pt&#39;&quot; 1&gt;&amp;2<br>
+=C2=A0 =C2=A0 =C2=A0 exit 1<br>
+=C2=A0 fi<br>
+=C2=A0 echo $1<br>
+}<br>
+<br>
+check_terminfo () {<br>
+<br>
+=C2=A0 while test $# -gt 0<br>
+=C2=A0 do<br>
+=C2=A0 =C2=A0 option=3D$1<br>
+=C2=A0 =C2=A0 shift<br>
+<br>
+=C2=A0 =C2=A0 case &quot;$option&quot; in<br>
+=C2=A0 =C2=A0 terminfo | TERMINFO)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;<br>
+<br>
+=C2=A0 =C2=A0 -g)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 NEWXY=3D`argument $option &quot;$@&quot;`<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 NEWX=3D`echo $NEWXY | cut -d x -f 1`<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 NEWY=3D`echo $NEWXY | cut -d x -f 2`<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ ${NEWX} -ge 80 ] ; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 X=3D${NEWX}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;Warning: ${NEWX} is less tha=
n the minimum size of 80&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ ${NEWY} -ge 24 ] ; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Y=3D${NEWY}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;Warning: ${NEWY} is less tha=
n the minimum size of 24&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 shift<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;<br>
+<br>
+=C2=A0 =C2=A0 *)<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0# accept console or ofconsole<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0if [ &quot;$option&quot; !=3D &quot;console&qu=
ot; -a &quot;$option&quot; !=3D &quot;ofconsole&quot; ] ; then<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;Error: GRUB_TERMINFO unknown=
 console: $option&quot;<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0exit 1<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0# perfer console<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0TERMINAL=3Dconsole<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # accept ofconsole<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ &quot;$option&quot; !=3D &quot;ofconsole&=
quot; ] ; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;Error: GRUB_TERMINFO unknown=
 console: $option&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 1<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # perfer console<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 TERMINAL=3Dofconsole<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;<br>
+=C2=A0 =C2=A0 esac<br>
+<br>
+=C2=A0 done<br>
+<br>
+}<br>
+<br>
+if ! uname -m | grep -q ppc ; then<br>
+=C2=A0 exit 0<br>
+fi<br>
+<br>
+if [ &quot;x${GRUB_TERMINFO}&quot; !=3D &quot;x&quot; ] ; then<br>
+=C2=A0 F1=3D`echo ${GRUB_TERMINFO} | cut -d &quot; &quot; -f 1`<br>
+<br>
+=C2=A0 if [ &quot;${F1}&quot; !=3D &quot;terminfo&quot; ] ; then<br>
+=C2=A0 =C2=A0 echo &quot;Error: GRUB_TERMINFO is set to \&quot;${GRUB_TERM=
INFO}\&quot; The first word should be terminfo.&quot;<br>
+=C2=A0 =C2=A0 exit 1<br>
+=C2=A0 fi<br>
+<br>
+=C2=A0 check_terminfo ${GRUB_TERMINFO}<br>
+fi<br>
+<br>
+cat &lt;&lt; EOF<br>
+=C2=A0 terminfo -g ${X}x${Y} ${TERMINAL}<br>
+EOF<br>
-- <br>
2.46.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000005e8589062385f3a0--


--===============3548026105214877169==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3548026105214877169==--

