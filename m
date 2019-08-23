Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i17og-0004vT-4Q
	for mharc-grub-devel@gnu.org; Fri, 23 Aug 2019 07:33:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45196)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1i17oc-0004r9-Me
 for grub-devel@gnu.org; Fri, 23 Aug 2019 07:33:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1i17ob-0002BN-C6
 for grub-devel@gnu.org; Fri, 23 Aug 2019 07:33:10 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:42324)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1i17ob-00025R-51
 for grub-devel@gnu.org; Fri, 23 Aug 2019 07:33:09 -0400
Received: by mail-ed1-x543.google.com with SMTP id m44so12970981edd.9
 for <grub-devel@gnu.org>; Fri, 23 Aug 2019 04:33:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=JMi2OgBUefSim3OGfJV5nwxn5lVcLGFx+gbqJ1zSs74=;
 b=ZyCvRwwY2Os7cbWeRtC+00iYIYyWqPP+5dN1ie/P2f8R/ZWlW5gTGr0rRdsxTf4Vo5
 3FCztMTLnOInQdZRVdJ1vRkLekBmn4cVrhQur+lE1+zeBVNEO5qWWDfe6Fgz60uh3UNT
 9Ei8yThlWe+9Tg2+/ZdDk2DTne1ZCaVpFNZFUlHGumy2p2lQ8mFBxAtnxl/gvYVa18nY
 NLXPDUfabPHPGBTJk7lEoA307OiPcquY7F/Sg8vh8WGL2coyQTDb1TYzv0yye0rYs/bS
 95sP8beDZaDc6CY/vWhnuZIutZtFinFrPfsLHxoL2/IjCOEb/Huo4D9zvRBuY1yJFMUM
 pzoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=JMi2OgBUefSim3OGfJV5nwxn5lVcLGFx+gbqJ1zSs74=;
 b=spkbiWfIrkU2JwAS7DWTTMY+HBzYO9vmDafRVd6UK1NhOfuvA5XO6pdyRUAOR2M/cy
 FUYuDgP7BRzoGgo6hA1gIKh7bbjC86Ijm1kvKrnct2TRlpiJcmVmFSFWCYw8htvTKtyy
 O8/qcxDGaJ2GXJJePfg7e9IF5ZdOv3p81PUEg2pj3TBm43nCMg+PqNJu9geCZAjgmyzh
 Filzyoyk9j12peQNcB4V0S7DPQcmN1Tzve1wwOQCURtzI1WAczEBtcHnw06I3ZgW4QLC
 pjk1Eo4WFjTZvHQzirshA0RY5CPcOwsr/P+BWV4iiLRXUbOi183RUmBi+gNlx2iwx3GR
 iIXA==
X-Gm-Message-State: APjAAAUswrAqKQ379XC/rbuEi+nYHPke8Fqp9cfr+qKKzjXXFLGZpFYS
 LfoTk9+bXqFszuNcrxCuozOUY2QU5FyG6CX8nkOQfWVr
X-Google-Smtp-Source: APXvYqy3NM4DrqnwBBbIK7BS+5R8XgDEXK8kz/n5kzyfsG7qYMySwH2goJoctJC81l3nTyU/Xhe11B8muDSVjweGNbo=
X-Received: by 2002:a50:d0c2:: with SMTP id g2mr3855671edf.251.1566559987076; 
 Fri, 23 Aug 2019 04:33:07 -0700 (PDT)
MIME-Version: 1.0
References: <156655645176.3763.2912999334835138278.reportbug@server1.aaron-schaal.de>
 <20190823110030.GE3829@riva.ucam.org>
In-Reply-To: <20190823110030.GE3829@riva.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 23 Aug 2019 13:32:55 +0200
Message-ID: <CAEaD8JM5G+DFj9nf9unEFZ7=xjVT6=gViu-bQa7nm9jxiszK2g@mail.gmail.com>
Subject: Re: [PATCH] grub-mkconfig: Fix typo in --help output
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000008c939e0590c72b1c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Fri, 23 Aug 2019 11:33:12 -0000

--0000000000008c939e0590c72b1c
Content-Type: text/plain; charset="UTF-8"

LGTM

On Fri, 23 Aug 2019, 13:02 Colin Watson, <cjwatson@ubuntu.com> wrote:

> The short form of "--version" that grub-mkconfig accepts is "-V", not
> "-v".
>
> Fixes Debian bug #935504.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
> ---
>  util/grub-mkconfig.in | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index 9f477ff05..7660016b3 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -59,7 +59,7 @@ usage () {
>      echo
>      print_option_help "-o, --output=$(gettext FILE)" "$(gettext "output
> generated config to FILE [default=stdout]")"
>      print_option_help "-h, --help" "$(gettext "print this message and
> exit")"
> -    print_option_help "-v, --version" "$(gettext "print the version
> information and exit")"
> +    print_option_help "-V, --version" "$(gettext "print the version
> information and exit")"
>      echo
>      gettext "Report bugs to <bug-grub@gnu.org>."; echo
>  }
> --
> 2.17.1
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008c939e0590c72b1c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Fri, 23 Aug 2019, 13:02 Colin Watson, &lt;<a href=
=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">The short form of &quot;--version&quot; tha=
t grub-mkconfig accepts is &quot;-V&quot;, not<br>
&quot;-v&quot;.<br>
<br>
Fixes Debian bug #935504.<br>
<br>
Signed-off-by: Colin Watson &lt;<a href=3D"mailto:cjwatson@ubuntu.com" targ=
et=3D"_blank" rel=3D"noreferrer">cjwatson@ubuntu.com</a>&gt;<br>
---<br>
=C2=A0util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a> | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">grub-mkconfig.in</a> b/util/<a href=3D"http://gr=
ub-mkconfig.in" rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconf=
ig.in</a><br>
index 9f477ff05..7660016b3 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a><br>
@@ -59,7 +59,7 @@ usage () {<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-o, --output=3D$(gettext FILE)&=
quot; &quot;$(gettext &quot;output generated config to FILE [default=3Dstdo=
ut]&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot; &quot;$(gettex=
t &quot;print this message and exit&quot;)&quot;<br>
-=C2=A0 =C2=A0 print_option_help &quot;-v, --version&quot; &quot;$(gettext =
&quot;print the version information and exit&quot;)&quot;<br>
+=C2=A0 =C2=A0 print_option_help &quot;-V, --version&quot; &quot;$(gettext =
&quot;print the version information and exit&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
=C2=A0 =C2=A0 =C2=A0gettext &quot;Report bugs to &lt;<a href=3D"mailto:bug-=
grub@gnu.org" target=3D"_blank" rel=3D"noreferrer">bug-grub@gnu.org</a>&gt;=
.&quot;; echo<br>
=C2=A0}<br>
-- <br>
2.17.1<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000008c939e0590c72b1c--

