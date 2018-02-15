Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emRdI-0004UR-Ix
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 17:04:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1emRdE-0004SE-8k
	for grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1emRdD-0007gi-1e
	for grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:56 -0500
Received: from mail-oi0-x241.google.com ([2607:f8b0:4003:c06::241]:44952)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1emRdC-0007gG-S6
	for grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:54 -0500
Received: by mail-oi0-x241.google.com with SMTP id b3so955109oib.11
	for <grub-devel@gnu.org>; Thu, 15 Feb 2018 14:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=eHIS5dmqJrMK8StH7mgzdrX0K4jCI2B0gWC+gbIe1dY=;
	b=D8R27qVxZTJbo4WO+ND5bq7FmfzcfET8blNDAkiAgjCJI6uonQ1oDtW78EHZpEdt57
	JCe9lwJpj8dyp5DeDxMcs+wZZHjOeb4un8K9j70UqthiiSGuyZOxSInmQ7gJufRFSftG
	Kq8gA31f2GW9AGpO8yRpTzcrWC9P9fxA1rgRo6C/HVKtHu4eRBKWfLSJ0myIsBxD3BBH
	OSDt3C/S0MB/lIMHV0iUDyzlAEk0C/9B2tNlmpM+sOObzsZ92TYnscDTF1UIwY+89yIp
	KFcQ80blJG8Fp0LduV5Iat6T4Dv4xaiND2tOQP6+oONNP5Z2qnga0N9mc4g1+ybRDQ+q
	1XKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=eHIS5dmqJrMK8StH7mgzdrX0K4jCI2B0gWC+gbIe1dY=;
	b=UYhKTio9OGkerIsYmgKKH4XlLYjFfTmNDpjNvIbCt777I1yyJ5A+RIH+KMsWXIKeP4
	Y23iViyLToOXyT+F46AQuOKFPotR6qvHTIbp8lIpHAl877ZB1GoGfs3r6qeepdEi1/na
	tt/xuzNY9PK+fF69XvfwWqznffUFJToIi2WZnSVvsBruTTqfEoBU5Ey1PJm2rFqOcJx9
	HiO8SQY5A7oz5wXOe/jbqIxqSnxBg3X5OO+dgmCqU/5OM1UJho1wEka7Q0SEnmfvaLSX
	uIkL3RtjhrteAWxfNl0sBfBgOUqWjJO7X5PVzKstSn1zHrXT466W2IpSdXIL0xpIfOv5
	t35w==
X-Gm-Message-State: APf1xPA7vfl4LhvAsCGR8nGmGyYLAsTh4GJBYLwo5PXJ9uzmB8vImwcX
	hjfcmn1mJNdh7EyXUk8HnZtIiDI3LNRwvY6I3dWYJQ==
X-Google-Smtp-Source: AH8x224TJDokqNIdNBwL2aIktfwoJQeAIWsIMOD2h1cR/ZHip1tp7WND7Nwi4vJ/yBSjYs9dud8775lQl5gJkhQPERc=
X-Received: by 10.202.216.69 with SMTP id p66mr3139071oig.100.1518732233766;
	Thu, 15 Feb 2018 14:03:53 -0800 (PST)
MIME-Version: 1.0
References: <20180131162700.21473-1-pjones@redhat.com>
	<20180131162700.21473-2-pjones@redhat.com>
In-Reply-To: <20180131162700.21473-2-pjones@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 15 Feb 2018 22:03:43 +0000
Message-ID: <CAEaD8JP=xDr+jmFZ0i5+PrOjYKNjw-J1964Y6MEuLT-rKV0rvw@mail.gmail.com>
Subject: Re: [PATCH 2/2] .mod files: Strip annobin annotations and .eh_frame, 
	and their relocations
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a113d362e4d7cb605654767f7"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::241
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Feb 2018 22:03:59 -0000

--001a113d362e4d7cb605654767f7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le mer. 31 janv. 2018 =C3=A0 17:28, Peter Jones <pjones@redhat.com> a =C3=
=A9crit :

> This way debuginfo built from the .module will still include this
> information, but the final result won't have the data we don't actually
> need in the modules, either on-disk, loaded at runtime, or in prebuilt
> images.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  grub-core/genmod.sh.in | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/grub-core/genmod.sh.in b/grub-core/genmod.sh.in
> index 3de06ee018f..1250589b3f5 100644
> --- a/grub-core/genmod.sh.in
> +++ b/grub-core/genmod.sh.in
> @@ -58,6 +58,10 @@ if test x@TARGET_APPLE_LINKER@ !=3D x1; then
>                 -K grub_mod_init -K grub_mod_fini \
>                 -K _grub_mod_init -K _grub_mod_fini \
>                 -R .note.gnu.gold-version -R .note.GNU-stack \
> +               -R .gnu.build.attributes \
> +               -R .rel.gnu.build.attributes \
> +               -R .rela.gnu.build.attributes \
> +               -R .eh_frame -R .rela.eh_frame -R .rel.eh_frame \
>                 -R .note -R .comment -R .ARM.exidx $tmpfile || exit 1
>         fi
>         if ! test -z "${TARGET_OBJ2ELF}"; then
> --
> 2.15.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113d362e4d7cb605654767f7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 31 janv. 20=
18 =C3=A0 17:28, Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com">pjone=
s@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">This way debuginfo built from the .module will still include this<br>
information, but the final result won&#39;t have the data we don&#39;t actu=
ally<br>
need in the modules, either on-disk, loaded at runtime, or in prebuilt<br>
images.<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer" target=
=3D"_blank">genmod.sh.in</a> | 4 ++++<br>
=C2=A01 file changed, 4 insertions(+)<br>
<br>
diff --git a/grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer" t=
arget=3D"_blank">genmod.sh.in</a> b/grub-core/<a href=3D"http://genmod.sh.i=
n" rel=3D"noreferrer" target=3D"_blank">genmod.sh.in</a><br>
index 3de06ee018f..1250589b3f5 100644<br>
--- a/grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer" target=
=3D"_blank">genmod.sh.in</a><br>
+++ b/grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer" target=
=3D"_blank">genmod.sh.in</a><br>
@@ -58,6 +58,10 @@ if test x@TARGET_APPLE_LINKER@ !=3D x1; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -K grub_mod_init -K=
 grub_mod_fini \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -K _grub_mod_init -=
K _grub_mod_fini \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -R .note.gnu.gold-v=
ersion -R .note.GNU-stack \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-R .gnu.build.attri=
butes \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-R .rel.gnu.build.a=
ttributes \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-R .rela.gnu.build.=
attributes \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-R .eh_frame -R .re=
la.eh_frame -R .rel.eh_frame \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -R .note -R .commen=
t -R .ARM.exidx $tmpfile || exit 1<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ! test -z &quot;${TARGET_OBJ2ELF}&quot;; the=
n<br>
--<br>
2.15.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a113d362e4d7cb605654767f7--

