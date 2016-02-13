Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUapL-0006P7-8D
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2016 09:05:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUapI-0006Oc-Cj
	for grub-devel@gnu.org; Sat, 13 Feb 2016 09:05:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUapG-0003ai-UQ
	for grub-devel@gnu.org; Sat, 13 Feb 2016 09:05:32 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34356)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUapG-0003ae-JV
	for grub-devel@gnu.org; Sat, 13 Feb 2016 09:05:30 -0500
Received: by mail-wm0-x236.google.com with SMTP id b205so15091484wmb.1
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 06:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=CXUsGjIy1oRc7Y9YEMHA4G6Ud0O7IabDricdyrtwmqQ=;
	b=tBvnxGsrUPvkbUXoV+ngoCQES7+3FJErxaEyvFdl76SdpHx7v+/jTPjVuUijLhNcXg
	BkGDPrQQHwcFiw4xNh6YdJohWURcyejsPyJz1+E59EEUMX7HqSGVf8IbZ/2KnBfNNzRA
	P7KJEqql0u6W0MoPac7FFv9pXWWEFlYucf9Exm/gsPvrFXHzZn+Fhlf05rHm0suTF28r
	6XIx7ZXb5qIfmLZnbxJgpcW60WC+GXOYIMrNhxmkRH6al+x36bCrUH7s6hUbzulaN/E/
	x3wlxwUOQ6qXSndea1oUTMDqmK9+n9GqS8Tyh0ICWPeaW74O2/Rq9TSA97Dg0qfi3vOp
	opvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=CXUsGjIy1oRc7Y9YEMHA4G6Ud0O7IabDricdyrtwmqQ=;
	b=AffhUx/CDF/NAF5Nw0a7jpSqxytf5vs234DqZA8bPiVbDLaMXnvB/n3Fjj2BIALbp8
	E5seYW0e3ymXu7bz67mJ3RD7eZRkYDhu2MoIOpDpNlEHkewm7gd+0iNLuL35ZB7QwqoO
	63R6HcAsanHAyjOW1MYKx2Uv5Pgy/SIJcKuoRBfG9LUR4y+B4StLqqWKQxN5CTOpX1ad
	Js+6slXbD6Yv53HADz3YGxFuSbLmBZ+1ZvloZ4SD8Z34iiQCU0IAODH54dSM1sxSOyLB
	j+UnqVIlaXh3yW/x1mcM8AURa7GNLEfykPBpgpdT6m7Ih05OKNdOYIWErxkhlAggOcz0
	vIzA==
X-Gm-Message-State: AG10YORizzf4klXCroSD3fgdJr1L78ODDfcmx9eTKEWwFP8Fvop6iqsC041qyFnDdSFnGbDIi7d+qqeVhNk39Q==
X-Received: by 10.28.224.87 with SMTP id x84mr3447836wmg.32.1455372329949;
	Sat, 13 Feb 2016 06:05:29 -0800 (PST)
MIME-Version: 1.0
References: <1455324637-45091-1-git-send-email-eric.snowberg@oracle.com>
In-Reply-To: <1455324637-45091-1-git-send-email-eric.snowberg@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 13 Feb 2016 14:05:20 +0000
Message-ID: <CAEaD8JPFkXrZhYSHGpQh9400zRcged0_qS5kAqCG+PWm-Pz0Cg@mail.gmail.com>
Subject: Re: [PATCH] ieee1275: prevent buffer over-read
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114af92abe2117052ba74644
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
Cc: Eric Snowberg <eric.snowberg@oracle.com>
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
X-List-Received-Date: Sat, 13 Feb 2016 14:05:33 -0000

--001a114af92abe2117052ba74644
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le sam. 13 f=C3=A9vr. 2016 01:51, Eric Snowberg <eric.snowberg@oracle.com> =
a
=C3=A9crit :

> Prevent buffer over-read in grub_machine_mmap_iterate. This was
> causing phys_base from being calculated properly. This then
> caused the wrong value to be placed in ramdisk_image within
> struct linux_hdrs. Which prevented the ramdisk from loading on
> boot.
>
> Newer SPARC systems contain more than 8 available memory entries.
>
> For example on a T5-8 with 2TB of memory, the memory layout could
> look like this:
>
> T5-8 Memory
> reg                      00000000 30000000 0000003f b0000000
>                          00000800 00000000 00000040 00000000
>                          00001000 00000000 00000040 00000000
>                          00001800 00000000 00000040 00000000
>                          00002000 00000000 00000040 00000000
>                          00002800 00000000 00000040 00000000
>                          00003000 00000000 00000040 00000000
>                          00003800 00000000 00000040 00000000
> available                00003800 00000000 0000003f ffcae000
>                          00003000 00000000 00000040 00000000
>                          00002800 00000000 00000040 00000000
>                          00002000 00000000 00000040 00000000
>                          00001800 00000000 00000040 00000000
>                          00001000 00000000 00000040 00000000
>                          00000800 00000000 00000040 00000000
>                          00000000 70000000 0000003f 70000000
>                          00000000 6eef8000 00000000 00002000
>                          00000000 30400000 00000000 3eaf6000
> name                     memory
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>  grub-core/kern/ieee1275/mmap.c |    5 ++++-
>  1 files changed, 4 insertions(+), 1 deletions(-)
>
> diff --git a/grub-core/kern/ieee1275/mmap.c
> b/grub-core/kern/ieee1275/mmap.c
> index 911bb00..8df4e9b 100644
> --- a/grub-core/kern/ieee1275/mmap.c
> +++ b/grub-core/kern/ieee1275/mmap.c
> @@ -25,7 +25,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, voi=
d
> *hook_data)
>  {
>    grub_ieee1275_phandle_t root;
>    grub_ieee1275_phandle_t memory;
> -  grub_uint32_t available[32];
> +  grub_uint32_t available[64];
>
Please 512 at least so this can lands further down the road

>    grub_ssize_t available_size;
>    grub_uint32_t address_cells =3D 1;
>    grub_uint32_t size_cells =3D 1;
> @@ -49,6 +49,9 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, voi=
d
> *hook_data)
>                                           sizeof available,
> &available_size))
>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
>                        "couldn't examine /memory/available property");
> +  if (available_size > sizeof available)
>
Brackets around available

> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
> +                       "/memory response buffer exceeded");
>
>    if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_ADDRESS_CELLS))
>      {
> --
> 1.7.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114af92abe2117052ba74644
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0sam. 13 f=C3=A9=
vr. 2016 01:51,=C2=A0Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@orac=
le.com">eric.snowberg@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">Prevent buffer over-read in grub_machine_mmap_ite=
rate. This was<br>
causing phys_base from being calculated properly. This then<br>
caused the wrong value to be placed in ramdisk_image within<br>
struct linux_hdrs. Which prevented the ramdisk from loading on<br>
boot.<br>
<br>
Newer SPARC systems contain more than 8 available memory entries.<br>
<br>
For example on a T5-8 with 2TB of memory, the memory layout could<br>
look like this:<br>
<br>
T5-8 Memory<br>
reg=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 00000000 30000000 0000003f b0000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000000800 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000001000 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000001800 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000002000 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000002800 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000003000 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000003800 00000000 00000040 00000000<br>
available=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00003800 0=
0000000 0000003f ffcae000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000003000 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000002800 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000002000 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000001800 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000001000 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000000800 00000000 00000040 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000000000 70000000 0000003f 70000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000000000 6eef8000 00000000 00002000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A000000000 30400000 00000000 3eaf6000<br>
name=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0memory<br>
<br>
Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com=
" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/ieee1275/mmap.c |=C2=A0 =C2=A0 5 ++++-<br>
=C2=A01 files changed, 4 insertions(+), 1 deletions(-)<br>
<br>
diff --git a/grub-core/kern/ieee1275/mmap.c b/grub-core/kern/ieee1275/mmap.=
c<br>
index 911bb00..8df4e9b 100644<br>
--- a/grub-core/kern/ieee1275/mmap.c<br>
+++ b/grub-core/kern/ieee1275/mmap.c<br>
@@ -25,7 +25,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, void =
*hook_data)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_ieee1275_phandle_t root;<br>
=C2=A0 =C2=A0grub_ieee1275_phandle_t memory;<br>
-=C2=A0 grub_uint32_t available[32];<br>
+=C2=A0 grub_uint32_t available[64];<br></blockquote></div><div>Please 512 =
at least so this can lands further down the road</div><div class=3D"gmail_q=
uote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0grub_ssize_t available_size;<br>
=C2=A0 =C2=A0grub_uint32_t address_cells =3D 1;<br>
=C2=A0 =C2=A0grub_uint32_t size_cells =3D 1;<br>
@@ -49,6 +49,9 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, void =
*hook_data)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 s=
izeof available, &amp;available_size))<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_UNKNOWN_DEVICE,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;couldn&#39;t examine /memory/available property&quot;);<br>
+=C2=A0 if (available_size &gt; sizeof available)<br></blockquote></div><di=
v>Brackets around available</div><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;/memory response buffer exceeded&quot;);<br>
<br>
=C2=A0 =C2=A0if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_ADDRESS=
_CELLS))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
--<br>
1.7.1<br>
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

--001a114af92abe2117052ba74644--

