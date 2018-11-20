Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPBB5-0008VP-6l
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1gPBB2-0008R8-QN
	for grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1gPBB1-00023e-7z
	for grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:12 -0500
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b]:45506)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1gPBB0-000221-Um
	for grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:11 -0500
Received: by mail-ed1-x52b.google.com with SMTP id d39so2817921edb.12
	for <grub-devel@gnu.org>; Tue, 20 Nov 2018 10:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=7mv+XEpbMTpWrUSJp+UduxD5+6T01tEfqFN3rQhpAjE=;
	b=S6ugerFy0I8ZC0v3mhWW4tJZbsNcfFc5v1auXKmZ7s/WBn69rJkj3FU6Ch7ilQFC+s
	h9A5Cx6UgT+DfewcvrqQ7TqnTTmlGJj+csYwtHATBneltdtgEUzL2jBNpy+CCfYZuheA
	hT9nbXdqSvEdwTdZ10Nc74l/hu8qaD+ct42QEYwSVKTvUPc+laSTsKhheT2xrgTP7Q68
	YYt34oBIHP6M+FyVC5VbtFIrR04ZPjceMZ3TKpZ/fvzcGwcsugcHGt5lPnXMNuS99CfU
	ruVDpMLLOF9196nSoc62NYHtd5VrL/7gxjfEGe78s7Xq2Ud69YEFAWcoMMA9eYBmV02T
	ugMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=7mv+XEpbMTpWrUSJp+UduxD5+6T01tEfqFN3rQhpAjE=;
	b=DWuam441tkD4rI0kBs6Qh72XB/IY9wO6LljB9wp2r71/2V9msCQgoI3NQjfW+GC0Dx
	YpT9outTWV/+hmMRPXlRS8e3aDsHpJeiyGzE4nnmvIhhZY02mr0iMYrzd7mgnDH7IS7G
	1E9VhPrTw+ER2VckN/fNhnt8wrymrYfNeW+XaooeT+HnVPtznPDDSc7xOEOKKU0riXq7
	dtARhHCYF9ia64VkmrLvjV3ZAlDGLg+yAaUcJ6mwl4XAJgYm2w4hNCci4Jxhvumq00+2
	88IKsm/wMEIRnmWaqkrH5/c8CIi2HW4LCaepUUyZXQLGbUu6QXyxAK2UIrmMs8QlLUns
	GxbA==
X-Gm-Message-State: AA+aEWYXlAZ/Hz70JSOAMrr+dKvjy9uKSPE3HGZlkWg0++Uzhh5ksrBR
	PDOCKReUKniUl6J0KgIy9NRROOz8VbHnnrIDZA0FHjix
X-Google-Smtp-Source: AFSGD/WLs0+yvDndhGsFzF5L11UCSiu6HVjYs2vZ4x/e09+jQkwkAGpZo/lWIFeyuiFErUZl3RaNTHDbE9qagfY3XCM=
X-Received: by 2002:aa7:c906:: with SMTP id b6mr3224279edt.17.1542740109219;
	Tue, 20 Nov 2018 10:55:09 -0800 (PST)
MIME-Version: 1.0
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120113703.GR3513@dell>
In-Reply-To: <20181120113703.GR3513@dell>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 20 Nov 2018 19:54:57 +0100
Message-ID: <CAEaD8JPO9WH1Njv5teRkm5ZQhyO6GCGja0Qerf7EkCOvsY0q0w@mail.gmail.com>
Subject: Re: arm64/xen: Remove duplicate check for arguments
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Fu Wei Fu <fu.wei@linaro.org>, 
	Julien Grall <julien.grall@arm.com>,
	Leif Lindholm <leif.lindholm@linaro.org>
Content-Type: multipart/alternative; boundary="00000000000030da9c057b1d2c89"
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
X-List-Received-Date: Tue, 20 Nov 2018 18:55:14 -0000

--00000000000030da9c057b1d2c89
Content-Type: text/plain; charset="UTF-8"

On Tue, 20 Nov 2018, 14:40 Lee Jones, <lee.jones@linaro.org> wrote:

> From: Lee Jones <lee.jones@linaro.org>
>
> arm64/xen: Remove duplicate check for arguments
>
It's not duplicate because of argc-- right before it

>
> Signed-off-by: Lee Jones <lee.jones@linaro.org>
>
> diff --git a/grub-core/loader/arm64/xen_boot.c
> b/grub-core/loader/arm64/xen_boot.c
> index 1b1dd8c65..5af15c70d 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -404,12 +404,6 @@ grub_cmd_xen_module (grub_command_t cmd
> __attribute__((unused)),
>        argc--;
>      }
>
> -  if (!argc)
> -    {
> -      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> -      goto fail;
> -    }
> -
>    if (!loaded)
>      {
>        grub_error (GRUB_ERR_BAD_ARGUMENT,
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000030da9c057b1d2c89
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, 20 Nov 2018, 14=
:40 Lee Jones, &lt;<a href=3D"mailto:lee.jones@linaro.org">lee.jones@linaro=
.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Lee Jones=
 &lt;<a href=3D"mailto:lee.jones@linaro.org" target=3D"_blank">lee.jones@li=
naro.org</a>&gt;<br>
<br>
arm64/xen: Remove duplicate check for arguments<br></blockquote></div><div>=
It&#39;s not duplicate because of argc-- right before it</div><div class=3D=
"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
<br>
Signed-off-by: Lee Jones &lt;<a href=3D"mailto:lee.jones@linaro.org" target=
=3D"_blank">lee.jones@linaro.org</a>&gt;<br>
<br>
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen=
_boot.c<br>
index 1b1dd8c65..5af15c70d 100644<br>
--- a/grub-core/loader/arm64/xen_boot.c<br>
+++ b/grub-core/loader/arm64/xen_boot.c<br>
@@ -404,12 +404,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__(=
(unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0argc--;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 if (!argc)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename =
expected&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
=C2=A0 =C2=A0if (!loaded)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000030da9c057b1d2c89--

