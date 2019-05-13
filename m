Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQBto-0007u5-2D
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 10:25:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hQBtl-0007s5-Ho
	for grub-devel@gnu.org; Mon, 13 May 2019 10:25:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hQBtk-00071i-5N
	for grub-devel@gnu.org; Mon, 13 May 2019 10:25:49 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b]:43340)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hQBtj-00070F-Pu
	for grub-devel@gnu.org; Mon, 13 May 2019 10:25:48 -0400
Received: by mail-ed1-x52b.google.com with SMTP id w33so17838468edb.10
	for <grub-devel@gnu.org>; Mon, 13 May 2019 07:25:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=v+k4FZkvg6pD2WcIEhnewvnnX9gOLrLC6FuaZKMShbA=;
	b=FodSaFk2975M9ruecNHKZY+ccfDyJBrl9Be3nftcwMqKg1UAT4abKIhcYD3FTqWWP/
	CmfGypD1LlpkGzsfpeVG+4Qq6Xc/tK9eUmgy/cuNWBsHv7/8cHEsNnkvQnhIlkWTZBgG
	o2L2V8BDFl0wWMnn0M3Urcn7JBqhBFsxJfEeVd/uVk05sES25fxF6UEJmpdpVsrd6r2B
	qnGhO0bkg9DGFsvdtgqRf7ss97csahex6PQ9CuAU66Xfyx1BMr/jwZdZ2c2HvUJWNESK
	gCUB6U/692WhPmue/INK+molqgD3fFa2F7sjTSwcKCBpD0KiVIvIZwJlBpY1EHhQ2DY1
	2HZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=v+k4FZkvg6pD2WcIEhnewvnnX9gOLrLC6FuaZKMShbA=;
	b=aBuOo3L5Lfp/yq6EoZrl6zbFlMSGXP8xAvElfGLpmqJ/BNenJQfPdQNillqKONZI3Z
	Y8EdEdKT0zY2LyidMahycAkito0bmlSWRlNNe6njhXupKWyVGL7MlnlPgKUB5HskfOYG
	4G+gPV5BQrU8VYAgVpsjXt1EopAv7ElJAs//SOkHASqlG3gzEOLfRTIVdvckswvD3gwY
	2HSDHL69qAQgobka3e88KITWszrkVGljTQ3zzxr8JxlUCcoy7RRG6h0Au8vF/aoD81cL
	ti04j6vDLbvsOGGPVK0NikmR+D/O7EdoFpHft8CphPUaA3NfBEI1FMFg/8MT3TRFqF+R
	5+bQ==
X-Gm-Message-State: APjAAAVmEC00F00laYas7EcOjxzaVCMUnjWM6OlTdGBPlzjl081HTEHC
	FpEHBlwWlBmP59J/wf9DvTmR97+VuFKLAN2sJbLlM49q
X-Google-Smtp-Source: APXvYqxv+Cvs6XlE9CaAQpHZkaUL3u4yFd4PK7umlr/0t/e2P8WKmIp9KLwFFx62KIK/PlcWPs6DpBFD/A4PkIjPpaE=
X-Received: by 2002:a50:a495:: with SMTP id w21mr29483187edb.78.1557757545335; 
	Mon, 13 May 2019 07:25:45 -0700 (PDT)
MIME-Version: 1.0
References: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>
In-Reply-To: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 13 May 2019 21:25:32 +0700
Message-ID: <CAEaD8JOM5eF8YEgMp_DX51kL0NW+vjKF0vqmx06NQJJsSQ6kqA@mail.gmail.com>
Subject: Re: [PATCH v2] Optimization calculation expression of FOR_MODULES(var)
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000022d5cc0588c5b17d"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52b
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
X-List-Received-Date: Mon, 13 May 2019 14:25:51 -0000

--00000000000022d5cc0588c5b17d
Content-Type: text/plain; charset="UTF-8"

As already noticed this is actually on purpose to align pointer on addr_t
size.

On Thu, 11 Apr 2019, 20:04 Milo Wenxiang Niu, <printer.wx@aliyun.com> wrote:

> From: Milo Wenxiang X Niu <printer.wx@aliyun.com>
>
> It's just to remove the common factor: "sizeof (grub_addr_t)"  from the
> numerator and denominator of the fractional expression of next var.
> Let me explain it:
> Shortly:
>         H: struct grub_module_header ;
>         B: grub_uint32_t ;
>         A: grub_addr_t;
>
> Thus, original expression can be expressed as:
>         var = (H *)((B*)var) + ( offset_exp ))
> ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>              (((H*)var)->size + sizeof(A) - 1)    sizeof(A)  |
> offset_exp = --------------------------------- * ----------- |
>                       sizeof(A)                   sizeof(B)  |
> ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> Remove the common factor "sizeof(A)" of fractional offset_exp, we got the
> result.
> offset_exp_new = ((H*)->size + sizeof(A) - 1) / sizeof(B)
>                            = ((struct grub_module_header *) var)->size +
> sizeof (grub_addr_t) -1) / sizeof (grub_uint32_t)
>
> so:
> var =(H *)(((B*)var) + ( (((H*)var)->size + sizeof(A) - 1) / sizeof(B) ))
> That's what I do.
>
> Still, the new offset express is meaningfull:
>     *numerator: ((struct grub_module_header *) var)->size + sizeof
> (grub_addr_t) -1)
>                 it present the offset value united by byte.
>         *denominator: sizeof (grub_uint32_t)
>                 it's means "struct grub_module_header" aligned by
> sizeof(grub_uint32_t)
> ---
>  include/grub/kernel.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/grub/kernel.h b/include/grub/kernel.h
> index 133a37c..b257224 100644
> --- a/include/grub/kernel.h
> +++ b/include/grub/kernel.h
> @@ -104,7 +104,7 @@ extern grub_addr_t EXPORT_VAR (grub_modbase);
>    var && (grub_addr_t) var \
>      < (grub_modbase + (((struct grub_module_info *)
> grub_modbase)->size));    \
>    var = (struct grub_module_header *)                                  \
> -    (((grub_uint32_t *) var) + ((((struct grub_module_header *)
> var)->size + sizeof (grub_addr_t) - 1) / sizeof (grub_addr_t)) * (sizeof
> (grub_addr_t) / sizeof (grub_uint32_t))))
> +    (((grub_uint32_t *) var) + ((((struct grub_module_header *)
> var)->size + sizeof (grub_addr_t) - 1) / sizeof (grub_uint32_t))))
>
>  grub_addr_t grub_modules_get_end (void);
>
> --
> 1.8.3.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000022d5cc0588c5b17d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">As already noticed this is actually on purpose to align p=
ointer on addr_t size.=C2=A0</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">On Thu, 11 Apr 2019, 20:04 Milo Wenxiang Niu,=
 &lt;<a href=3D"mailto:printer.wx@aliyun.com">printer.wx@aliyun.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">From: Milo Wenxiang X Niu &=
lt;<a href=3D"mailto:printer.wx@aliyun.com" target=3D"_blank" rel=3D"norefe=
rrer">printer.wx@aliyun.com</a>&gt;<br>
<br>
It&#39;s just to remove the common factor: &quot;sizeof (grub_addr_t)&quot;=
=C2=A0 from the numerator and denominator of the fractional expression of n=
ext var.<br>
Let me explain it:<br>
Shortly:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 H: struct grub_module_header ;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 B: grub_uint32_t ;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 A: grub_addr_t;<br>
<br>
Thus, original expression can be expressed as:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 var =3D (H *)((B*)var) + ( offset_exp ))<br>
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(((H*)var)-&gt;size + sizeo=
f(A) - 1)=C2=A0 =C2=A0 sizeof(A)=C2=A0 |<br>
offset_exp =3D --------------------------------- * ----------- |<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof(A)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0sizeof(B)=C2=A0 |<br>
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++<br>
Remove the common factor &quot;sizeof(A)&quot; of fractional offset_exp, we=
 got the result.<br>
offset_exp_new =3D ((H*)-&gt;size + sizeof(A) - 1) / sizeof(B)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0=3D ((struct grub_module_header *) var)-&gt;size + =
sizeof (grub_addr_t) -1) / sizeof (grub_uint32_t)<br>
<br>
so:<br>
var =3D(H *)(((B*)var) + ( (((H*)var)-&gt;size + sizeof(A) - 1) / sizeof(B)=
 ))<br>
That&#39;s what I do.<br>
<br>
Still, the new offset express is meaningfull:<br>
=C2=A0 =C2=A0 *numerator: ((struct grub_module_header *) var)-&gt;size + si=
zeof (grub_addr_t) -1)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 it present the offs=
et value united by byte.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 *denominator: sizeof (grub_uint32_t)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 it&#39;s means &quo=
t;struct grub_module_header&quot; aligned by sizeof(grub_uint32_t)<br>
---<br>
=C2=A0include/grub/kernel.h | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/include/grub/kernel.h b/include/grub/kernel.h<br>
index 133a37c..b257224 100644<br>
--- a/include/grub/kernel.h<br>
+++ b/include/grub/kernel.h<br>
@@ -104,7 +104,7 @@ extern grub_addr_t EXPORT_VAR (grub_modbase);<br>
=C2=A0 =C2=A0var &amp;&amp; (grub_addr_t) var \<br>
=C2=A0 =C2=A0 =C2=A0&lt; (grub_modbase + (((struct grub_module_info *) grub=
_modbase)-&gt;size));=C2=A0 =C2=A0 \<br>
=C2=A0 =C2=A0var =3D (struct grub_module_header *)=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 \<br>
-=C2=A0 =C2=A0 (((grub_uint32_t *) var) + ((((struct grub_module_header *) =
var)-&gt;size + sizeof (grub_addr_t) - 1) / sizeof (grub_addr_t)) * (sizeof=
 (grub_addr_t) / sizeof (grub_uint32_t))))<br>
+=C2=A0 =C2=A0 (((grub_uint32_t *) var) + ((((struct grub_module_header *) =
var)-&gt;size + sizeof (grub_addr_t) - 1) / sizeof (grub_uint32_t))))<br>
<br>
=C2=A0grub_addr_t grub_modules_get_end (void);<br>
<br>
-- <br>
1.8.3.1<br>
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

--00000000000022d5cc0588c5b17d--

