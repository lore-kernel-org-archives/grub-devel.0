Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHIY3-0007MF-2A
	for mharc-grub-devel@gnu.org; Fri, 30 Jan 2015 15:52:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1YHIY0-0007Lz-3f
	for grub-devel@gnu.org; Fri, 30 Jan 2015 15:52:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1YHIXy-0003Lz-Qh
	for grub-devel@gnu.org; Fri, 30 Jan 2015 15:52:12 -0500
Received: from mail-qc0-x22f.google.com ([2607:f8b0:400d:c01::22f]:47055)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1YHIXy-0003Ln-Kd
	for grub-devel@gnu.org; Fri, 30 Jan 2015 15:52:10 -0500
Received: by mail-qc0-f175.google.com with SMTP id c9so22507509qcz.6
	for <grub-devel@gnu.org>; Fri, 30 Jan 2015 12:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=4eTTKxTMhnxCvTOvizkwfnDbeTL/KfSYScfPU17B7Pk=;
	b=PArjgy0GP9pYUyiYuovoVKqPAPfoEuD1UKzOZ3YWv8CbtRxvbjU7D7Sn2AznUk+MkY
	1yHD27oKZR6hfTVrek2eGASrmLI755g1CHsJNGP7l24WYvTLvkssSrwSDtrp9K28jfet
	vinpiJQqY5mGgf2w2r8gHFC6FlY+bisXZvwroA7SRiD2uj/TLItbSzq2MElMeqqdYbhy
	YDZR5ZFzQzvZ6bfPv9jnbs/nEzqWNXln0nlg085eCwK717VoxoBE9XwQ2R99fnOz2ubc
	E/GDOiFOrcu6M3f2vl9cVFGdQ/mSOwjZunksIEEc/5yf1mQnOb8QfskPJzboaLlbbZ4g
	S+IA==
MIME-Version: 1.0
X-Received: by 10.140.89.41 with SMTP id u38mr15477578qgd.20.1422651129924;
	Fri, 30 Jan 2015 12:52:09 -0800 (PST)
Received: by 10.229.34.131 with HTTP; Fri, 30 Jan 2015 12:52:09 -0800 (PST)
In-Reply-To: <1422640768-28181-2-git-send-email-daniel.kiper@oracle.com>
References: <1422640768-28181-1-git-send-email-daniel.kiper@oracle.com>
	<1422640768-28181-2-git-send-email-daniel.kiper@oracle.com>
Date: Fri, 30 Jan 2015 13:52:09 -0700
Message-ID: <CAKcyEGrgr=HxZfk4nCPHtfQVWtGKXGsbGboRy0qskFUeiNwH5A@mail.gmail.com>
Subject: Re: [PATCH 1/5] multiboot2: Fix information request tag size
	calculation
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c135de3d1297050de4c7c9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22f
Cc: jgross@suse.com, keir@xen.org, ian.campbell@citrix.com,
	stefano.stabellini@eu.citrix.com, andrew.cooper3@citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com,
	Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 30 Jan 2015 20:52:13 -0000

--001a11c135de3d1297050de4c7c9
Content-Type: text/plain; charset=UTF-8

Why do you want the size of a pointer instead of the size of the structure?

On Fri, Jan 30, 2015 at 10:59 AM, Daniel Kiper <daniel.kiper@oracle.com>
wrote:

> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/loader/multiboot_mbi2.c |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/multiboot_mbi2.c
> b/grub-core/loader/multiboot_mbi2.c
> index 6f74aee..d7c19bc 100644
> --- a/grub-core/loader/multiboot_mbi2.c
> +++ b/grub-core/loader/multiboot_mbi2.c
> @@ -150,7 +150,7 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
>             = (struct multiboot_header_tag_information_request *) tag;
>           if (request_tag->flags & MULTIBOOT_HEADER_TAG_OPTIONAL)
>             break;
> -         for (i = 0; i < (request_tag->size - sizeof (request_tag))
> +         for (i = 0; i < (request_tag->size - sizeof (*request_tag))
>                  / sizeof (request_tag->requests[0]); i++)
>             switch (request_tag->requests[i])
>               {
> --
> 1.7.10.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--001a11c135de3d1297050de4c7c9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Why do you want the size of a pointer instead of the size =
of the structure?</div><div class=3D"gmail_extra"><br><div class=3D"gmail_q=
uote">On Fri, Jan 30, 2015 at 10:59 AM, Daniel Kiper <span dir=3D"ltr">&lt;=
<a href=3D"mailto:daniel.kiper@oracle.com" target=3D"_blank">daniel.kiper@o=
racle.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Signed-o=
ff-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.k=
iper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A0 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot=
_mbi2.c<br>
index 6f74aee..d7c19bc 100644<br>
--- a/grub-core/loader/multiboot_mbi2.c<br>
+++ b/grub-core/loader/multiboot_mbi2.c<br>
@@ -150,7 +150,7 @@ grub_multiboot_load (grub_file_t file, const char *file=
name)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D (struct multiboot_header_tag_=
information_request *) tag;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (request_tag-&gt;flags &amp; MULTIBOO=
T_HEADER_TAG_OPTIONAL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; (request_tag-&gt;si=
ze - sizeof (request_tag))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; (request_tag-&gt;si=
ze - sizeof (*request_tag))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (req=
uest_tag-&gt;requests[0]); i++)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 switch (request_tag-&gt;requests[=
i])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
1.7.10.4<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></span></blockquote></div><br><br clear=3D"all"><div><br></div>-- <b=
r><div class=3D"gmail_signature"><div>--</div><div><div>Ben Hildred</div><d=
iv>Automation Support Services</div></div><div>303 815 6721</div></div>
</div>

--001a11c135de3d1297050de4c7c9--

