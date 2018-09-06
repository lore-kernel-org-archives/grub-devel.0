Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxyEM-0003no-Cp
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 13:38:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41227)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fxyEK-0003mg-J6
	for grub-devel@gnu.org; Thu, 06 Sep 2018 13:38:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fxyEJ-0003gL-9b
	for grub-devel@gnu.org; Thu, 06 Sep 2018 13:38:08 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:37909)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fxyEJ-0003d4-0N
	for grub-devel@gnu.org; Thu, 06 Sep 2018 13:38:07 -0400
Received: by mail-ed1-x541.google.com with SMTP id h33-v6so9538761edb.5
	for <grub-devel@gnu.org>; Thu, 06 Sep 2018 10:38:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=tghGPCWejk1wjKfBSNWwqidCpHmsU0gChSkt3fb2jUg=;
	b=Mz4zf49+TBjcg7/7egixETERw5pz9gg1X5sU/7o29lB2HP183DZJRXTWmDFyLwVLtF
	BHATNzxLifgULWDvCCGIRTwN81Rmwvv55f3fskegsdgJlKQqumpvuo+8b9SB/52Zhr31
	zxbSop5cMBUp7sbajshxKPA96TSMLlLnLCcU9JIwhKKcYAVPJYZEHxbL14wZhBZOm+Pj
	J23+7WNcE6NFwPZEB2bgAMUer07OuJQfIAZR31imh/D4YDoBGIo32Q6Xb5gY0/iIdcgh
	XDxlxzssAwniKFreJpYAP5qUjE403dfWns6Yl2/LhJDStvGkRwe2PuVg0z9y9GvTmHYq
	vS+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=tghGPCWejk1wjKfBSNWwqidCpHmsU0gChSkt3fb2jUg=;
	b=OFJsiyNG6JCXipi8V2vXblFO46ElMKqgAxC+wlIUiiGkZRLs83fA7Xp76TahMyZ2Jc
	Us/GgxH56AtuS7XiUsC8yz5BnABOxG74xh/fhjcd/9NjJ2pTMk1vljyzAat8KttoSzRH
	SJkyuro65mu0TUtrhKFa/SLBy6z1w1q9Ymq/1xHKjPIR4zUCuGqhTV8lWZVegURgULhU
	aVxQqc+yr/UYW6a8BH660CcL1Hw7G6tV2KaRDis+LmOB+K2yOhEWZZngik91s2AGr1Lq
	RpMFxQgA0/KwQEoc+JjVC2VISoVKRv5RO/7+p5XvaStMkPIyTekMYVjEanM3pP6H8X1p
	ryCw==
X-Gm-Message-State: APzg51BvNuX9Yl7ZMtHlMZjLVLSCiMTNb7TkPN4jonakhc4Byj74YtPv
	G52H+8N5jFceZeU/UyTuWcKCHpPyHUmK5O6b3w/XqLv9
X-Google-Smtp-Source: ANB0VdYkNP6gbKJYsUgs05+1li6ypvCLkpH5aJRvnbvlW7zSYq5RcomZZ+GjhKHMIXyoBToTz0VaI3HxrA9r4P5V2Yw=
X-Received: by 2002:a50:d9c6:: with SMTP id x6-v6mr4809243edj.63.1536255484930;
	Thu, 06 Sep 2018 10:38:04 -0700 (PDT)
MIME-Version: 1.0
References: <949fe4dd-5350-e456-0792-cb0818ef26ef@molgen.mpg.de>
	<e4480529-da63-cf66-93e8-99bbd0395450@molgen.mpg.de>
In-Reply-To: <e4480529-da63-cf66-93e8-99bbd0395450@molgen.mpg.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 6 Sep 2018 20:37:50 +0300
Message-ID: <CAEaD8JP3c1G8G14dLxeYMCHXxvwm4b8qiRuqHuv19tN2TZT0rA@mail.gmail.com>
Subject: Re: [PATCH v2] grub-install: Mention *efibootmgr* in `no-nvram`
	description
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000076af0e0575375a88"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Thu, 06 Sep 2018 17:38:09 -0000

--00000000000076af0e0575375a88
Content-Type: text/plain; charset="UTF-8"

On Thu, 6 Sep 2018, 17:03 Paul Menzel, <pmenzel@molgen.mpg.de> wrote:

> Date: Thu, 6 Sep 2018 15:15:45 +0200
>
> If executing `efibootmgr` fails, for example, because the system is
> booted in legacy mode, but with a mounted EFI System Partition, the
> error message mentions *efibootmgr*. To make it easier for users to work
> around that problem by skipping running `efibootmgr`, add the word to
> the description of the switch *no-nvram*, which skips the efibootmgr
> execution.
>
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
> v2: Add Signed-off-by line
>
>  util/grub-install.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index a44858198..335662a58 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -276,7 +276,7 @@ static struct argp_option options[] = {
>     N_("disk module to use (biosdisk or native). "
>        "This option is only available on BIOS target."), 2},
>    {"no-nvram", OPTION_NO_NVRAM, 0, 0,
> -   N_("don't update the `boot-device'/`Boot*' NVRAM variables. "
> +   N_("don't run efibootmgr to update the `boot-device'/`Boot*' NVRAM
> variables. "
>        "This option is only available on EFI and IEEE1275 targets."), 2},
>
In case of ieee1275 this has nothing to do with efibootmgr

>    {"skip-fs-probe",'s',0,      0,
>     N_("do not probe for filesystems in DEVICE"), 0},
> --
> 2.17.1
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000076af0e0575375a88
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, 6 Sep 2018, 17:=
03 Paul Menzel, &lt;<a href=3D"mailto:pmenzel@molgen.mpg.de">pmenzel@molgen=
.mpg.de</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Date: Thu, 6=
 Sep 2018 15:15:45 +0200<br>
<br>
If executing `efibootmgr` fails, for example, because the system is<br>
booted in legacy mode, but with a mounted EFI System Partition, the<br>
error message mentions *efibootmgr*. To make it easier for users to work<br=
>
around that problem by skipping running `efibootmgr`, add the word to<br>
the description of the switch *no-nvram*, which skips the efibootmgr<br>
execution.<br>
<br>
Signed-off-by: Paul Menzel &lt;<a href=3D"mailto:pmenzel@molgen.mpg.de" tar=
get=3D"_blank">pmenzel@molgen.mpg.de</a>&gt;<br>
---<br>
v2: Add Signed-off-by line<br>
<br>
=C2=A0util/grub-install.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index a44858198..335662a58 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -276,7 +276,7 @@ static struct argp_option options[] =3D {<br>
=C2=A0 =C2=A0 N_(&quot;disk module to use (biosdisk or native). &quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;This option is only available on BIOS targ=
et.&quot;), 2},<br>
=C2=A0 =C2=A0{&quot;no-nvram&quot;, OPTION_NO_NVRAM, 0, 0,<br>
-=C2=A0 =C2=A0N_(&quot;don&#39;t update the `boot-device&#39;/`Boot*&#39; N=
VRAM variables. &quot;<br>
+=C2=A0 =C2=A0N_(&quot;don&#39;t run efibootmgr to update the `boot-device&=
#39;/`Boot*&#39; NVRAM variables. &quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;This option is only available on EFI and I=
EEE1275 targets.&quot;), 2},<br></blockquote></div><div>In case of ieee1275=
 this has nothing to do with efibootmgr</div><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">
=C2=A0 =C2=A0{&quot;skip-fs-probe&quot;,&#39;s&#39;,0,=C2=A0 =C2=A0 =C2=A0 =
0,<br>
=C2=A0 =C2=A0 N_(&quot;do not probe for filesystems in DEVICE&quot;), 0},<b=
r>
-- <br>
2.17.1<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000076af0e0575375a88--

