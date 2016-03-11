Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeQmc-0004Dj-Et
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 12:23:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38727)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQma-0004DE-7z
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:23:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQmY-0003G0-St
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:23:24 -0500
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:35902)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQmY-0003Fn-Hu
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:23:22 -0500
Received: by mail-wm0-x22a.google.com with SMTP id n186so27941501wmn.1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 09:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=uhYVQ2urTmCssy0bEiiw2YSQfCEw78z+y1x6AvyE86g=;
	b=EbcolWQTt9WDnQFriu/sA2HaqJa8LaVP7wdI8C0T0buzRh1hhPK/WiOt2aDzeP5ArE
	2oDQEcB0BRkXy4av9FCHusH6vMNsU5w3dRGpeQxPaLETcZUxi4DCC/rzZfvo08gBnHA1
	GWcynBiIwotfbeyMbcsLjiUnj+mv+A5L4z9hN18jYU7k3y92FiceUTwoC/GMgPN+kHHE
	pVYoXGPZLFxMKSRvdlPw10GTNut3Mi/s3DR4meKtx+mfnz91BzszfylnvZ5lifKo6j11
	tHEb659/pdArKqAAAIcxi1Dea9ZONImGw2dFCa1aAF3+xFmoHm+37ZkSa50z0znFHEXI
	zuaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=uhYVQ2urTmCssy0bEiiw2YSQfCEw78z+y1x6AvyE86g=;
	b=G3V5rrxy0SC1W8X0+cuiev5FV6pwr0B9k+omZao6/RJ9TB4Cxm/5euq1Xg4vKEnVk8
	cwvl8ymGy2b6uyPVd8CFrmBMFQYMt+hHIm5n5xl1BQYKJZBH38gBB90DC6V+69tlfj5Y
	JW3s906V/Zmab+HAktGYtN6r03WikV+oSgAO5IHXrlJsaPeskT4jAzuXTOfp+KaHUkAd
	UClhSbcUDDOnszgp+sHVBulCBghoA2Hw3F8dzo6heCRPGtQdLtoUtOeuPsSbqQWMrBNH
	SAYrIiaW/TQxmXdBZROsSLbnivUN/DlawW9E30GB41vJyhRmpxfNIiaFGLieW9XsgiOv
	/Osg==
X-Gm-Message-State: AD7BkJJzVTyI6Op2kPsiRYkp1dHl1pTvBWkUxSfiLmmwkVCMcxCawGJyLdT7wc+QUEdAoPQhwkhl/aVPtLzkmQ==
MIME-Version: 1.0
X-Received: by 10.28.45.132 with SMTP id t126mr3952873wmt.86.1457717001944;
	Fri, 11 Mar 2016 09:23:21 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 09:23:21 -0800 (PST)
In-Reply-To: <1457713715-31708-1-git-send-email-jbacik@fb.com>
References: <1457713715-31708-1-git-send-email-jbacik@fb.com>
Date: Fri, 11 Mar 2016 18:23:21 +0100
Message-ID: <CAEaD8JN_vuGx6oz8+5Mch-GvXw4tTPYTU2zz9mhdZ1CZhnQ5Dw@mail.gmail.com>
Subject: Re: [PATCH 1/3] push/pop errno in initrd read file path
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1142283215876c052dc93094
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
Cc: "kernel-team@fb.com" <kernel-team@fb.com>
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
X-List-Received-Date: Fri, 11 Mar 2016 17:23:25 -0000

--001a1142283215876c052dc93094
Content-Type: text/plain; charset=UTF-8

On Friday, March 11, 2016, Josef Bacik <jbacik@fb.com> wrote:

> If you try to load an initrd from http and it errors out we will free the
> initrd
> context but continue on because net_tcp_socket_close() will reset the
> grub_errno
> as will grub_initrd_close().  So we'll lose the errno and return
> GRUB_ERR_NONE
> instead of the original error.  Add push/pulls to the appropriate places
> so we
> don't lose our errno.  Thanks,
>
Close functions shouldn't do this. Can you fix them instead? Also please
add [2.02] to the subjectwhen appropriate, like in this case.

>
> Signed-off-by: Josef Bacik <jbacik@fb.com <javascript:;>>
> ---
>  grub-core/loader/linux.c | 2 ++
>  grub-core/net/http.c     | 2 ++
>  2 files changed, 4 insertions(+)
>
> diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c
> index be6fa0f..bd61ca2 100644
> --- a/grub-core/loader/linux.c
> +++ b/grub-core/loader/linux.c
> @@ -202,7 +202,9 @@ grub_initrd_init (int argc, char *argv[],
>        initrd_ctx->components[i].file = grub_file_open (fname);
>        if (!initrd_ctx->components[i].file)
>         {
> +         grub_error_push ();
>           grub_initrd_close (initrd_ctx);
> +         grub_error_pop ();
>           return grub_errno;
>         }
>        initrd_ctx->nfiles++;
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index 4684f8b..0eeb2f6 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -406,7 +406,9 @@ http_establish (struct grub_file *file, grub_off_t
> offset, int initial)
>    err = grub_net_send_tcp_packet (data->sock, nb, 1);
>    if (err)
>      {
> +      grub_error_push ();
>        grub_net_tcp_close (data->sock, GRUB_NET_TCP_ABORT);
> +      grub_error_pop ();
>        return err;
>      }
>
> --
> 2.5.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1142283215876c052dc93094
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 11, 2016, Josef Bacik &lt;<a href=3D"mailto:jbacik=
@fb.com">jbacik@fb.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">If =
you try to load an initrd from http and it errors out we will free the init=
rd<br>
context but continue on because net_tcp_socket_close() will reset the grub_=
errno<br>
as will grub_initrd_close().=C2=A0 So we&#39;ll lose the errno and return G=
RUB_ERR_NONE<br>
instead of the original error.=C2=A0 Add push/pulls to the appropriate plac=
es so we<br>
don&#39;t lose our errno.=C2=A0 Thanks,<br></blockquote><div>Close function=
s shouldn&#39;t do this. Can you fix them instead? Also please add [2.02] t=
o the subjectwhen appropriate, like in this case.=C2=A0</div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">
<br>
Signed-off-by: Josef Bacik &lt;<a href=3D"javascript:;" onclick=3D"_e(event=
, &#39;cvml&#39;, &#39;jbacik@fb.com&#39;)">jbacik@fb.com</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/linux.c | 2 ++<br>
=C2=A0grub-core/net/http.c=C2=A0 =C2=A0 =C2=A0| 2 ++<br>
=C2=A02 files changed, 4 insertions(+)<br>
<br>
diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c<br>
index be6fa0f..bd61ca2 100644<br>
--- a/grub-core/loader/linux.c<br>
+++ b/grub-core/loader/linux.c<br>
@@ -202,7 +202,9 @@ grub_initrd_init (int argc, char *argv[],<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_ctx-&gt;components[i].file =3D grub_file_=
open (fname);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!initrd_ctx-&gt;components[i].file)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error_push ();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_initrd_close (initrd_ctx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error_pop ();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_ctx-&gt;nfiles++;<br>
diff --git a/grub-core/net/http.c b/grub-core/net/http.c<br>
index 4684f8b..0eeb2f6 100644<br>
--- a/grub-core/net/http.c<br>
+++ b/grub-core/net/http.c<br>
@@ -406,7 +406,9 @@ http_establish (struct grub_file *file, grub_off_t offs=
et, int initial)<br>
=C2=A0 =C2=A0err =3D grub_net_send_tcp_packet (data-&gt;sock, nb, 1);<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error_push ();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_tcp_close (data-&gt;sock, GRUB_NET_TCP_=
ABORT);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error_pop ();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
--<br>
2.5.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a1142283215876c052dc93094--

