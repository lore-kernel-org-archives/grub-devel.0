Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnWpI-0003g7-O0
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 14:35:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnWpF-0003ax-5F
	for grub-devel@gnu.org; Wed, 29 Apr 2015 14:35:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnWpD-00083K-Pd
	for grub-devel@gnu.org; Wed, 29 Apr 2015 14:35:13 -0400
Received: from mail-wi0-x233.google.com ([2a00:1450:400c:c05::233]:35810)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnWpD-00083F-Ev
	for grub-devel@gnu.org; Wed, 29 Apr 2015 14:35:11 -0400
Received: by widdi4 with SMTP id di4so190738240wid.0
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 11:35:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=TJ1m8iH/rfURfPAOwKLNU54xozZcZubqexjFIwySV2U=;
	b=ilmB40+x4hgq96AJmIhrvVuv03ujW4j+RtfwEwQAe6NIACCJXi52Fl4tmVytYsmpBJ
	ws74RhlZKIICIxgbhoGehv1N7JOCgvqCU7G2l2K6jFXT5NKSzb8xuuLo6ZWoMbLgPecw
	obLRIBFPw7A/XJd5rKH7JlFV8HTSUkIzwx+2YWH/ikPGjhz4C+fwpNC3oIDlQIy575UO
	YzqMH2bMpMeiaaf5daJqKUPWkg3jKwo6WW+mzAlASkCyHL6cg75ZKJ4yFZmSWc653MpV
	jLuD01xrR0CWDqKIWavGCGW5OGN0Ow/CZ/Oy2le7xZbLWCbG62KoqAJ/+RY+4S+uFD1X
	9law==
MIME-Version: 1.0
X-Received: by 10.180.90.82 with SMTP id bu18mr11322769wib.88.1430332510846;
	Wed, 29 Apr 2015 11:35:10 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 11:35:10 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 11:35:10 -0700 (PDT)
In-Reply-To: <20150429204501.1d3e1021@opensuse.site>
References: <C7ACECCE-ACED-44D0-BD29-22D9D8FB9941@jabberwocky.com>
	<20150429204501.1d3e1021@opensuse.site>
Date: Wed, 29 Apr 2015 20:35:10 +0200
Message-ID: <CAEaD8JPenFRY+TKonphDk6uhgSRayew7Ez7+ir5CjAbg0Z+q3g@mail.gmail.com>
Subject: Re: Using memdisk with grub2 and a gzip-compressed ISO
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043893fb3846830514e13d3e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::233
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
X-List-Received-Date: Wed, 29 Apr 2015 18:35:15 -0000

--f46d043893fb3846830514e13d3e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Apr 29, 2015 7:45 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:
>
> =D0=92 Thu, 23 Apr 2015 10:23:09 -0400
> David Shaw <dshaw@jabberwocky.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> >
> > When booting the box with grub2 2.02, it does not work.  The error is:
> >
> >   Ramdisk at 0x37979000, length 0x0033b290
> >   gzip image: decompressed addr 0xbfff7000, len 0x00008f58: failed
> >   Decompression error: output buffer overrun
> >
>
> Could you test attached patch? While I'm past this message using your
> archive, in qemu-kvm it hangs after "... booting ..." and in
> qemu-system-i386 I get something that looks like memory corruption with
> occasional crash when initrd is uncompressed.
>
> From: Andrei Borzenkov <arvidjaar@gmail.com>
> Subject: [PATCH] loader/linux: do not pad initrd with zeroes at the end
>
> Syslinux memdisk is using initrd image and needs to know uncompressed
> size in advance. For gzip uncompressed size is at the end of compressed
> stream. Grub padded each input file to 4 bytes at the end, which means
> syslinux got wrong size.
>
> Linux initramfs loader apparently does not care about trailing alignment.
> So change code to align beginning of each file instead which
> automatically gives us the correct size for single file.
>
> Reported-By: David Shaw <dshaw@jabberwocky.com>
>
> ---
>  grub-core/loader/linux.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c
> index 117232f..35b858e 100644
> --- a/grub-core/loader/linux.c
> +++ b/grub-core/loader/linux.c
> @@ -161,6 +161,9 @@ grub_initrd_init (int argc, char *argv[],
>    for (i =3D 0; i < argc; i++)
>      {
>        const char *fname =3D argv[i];
> +
> +      initrd_ctx->size =3D ALIGN_UP (initrd_ctx->size, 4);
> +
>        if (grub_memcmp (argv[i], "newc:", 5) =3D=3D 0)
>         {
>           const char *ptr, *eptr;
> @@ -205,7 +208,7 @@ grub_initrd_init (int argc, char *argv[],
>        initrd_ctx->nfiles++;
>        initrd_ctx->components[i].size
>         =3D grub_file_size (initrd_ctx->components[i].file);
> -      initrd_ctx->size +=3D ALIGN_UP (initrd_ctx->components[i].size, 4)=
;
> +      initrd_ctx->size +=3D initrd_ctx->components[i].size;
>      }
>
>    if (newc)
> @@ -253,6 +256,9 @@ grub_initrd_load (struct grub_linux_initrd_context
*initrd_ctx,
>      {
>        grub_ssize_t cursize;
>
> +      grub_memset (ptr, 0, ALIGN_UP_OVERHEAD ((grub_addr_t)ptr, 4));
> +      ptr +=3D ALIGN_UP_OVERHEAD ((grub_addr_t)ptr, 4);
> +
Please don't abuse the pointer this way.
Also thinking about it, I think that the allocation for initrd should be
page-aligned and have integer number of pages if it's not the case already.
I'll check when I get home
>        if (initrd_ctx->components[i].newc_name)
>         {
>           ptr +=3D insert_dir (initrd_ctx->components[i].newc_name,
> @@ -283,8 +289,6 @@ grub_initrd_load (struct grub_linux_initrd_context
*initrd_ctx,
>           return grub_errno;
>         }
>        ptr +=3D cursize;
> -      grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize, 4));
> -      ptr +=3D ALIGN_UP_OVERHEAD (cursize, 4);
>      }
>    if (newc)
>      ptr =3D make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!") - 1, 0=
,
0);
> --
> tg: (104dff3..) u/initrd-pad (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d043893fb3846830514e13d3e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On Apr 29, 2015 7:45 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto=
:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; =D0=92 Thu, 23 Apr 2015 10:23:09 -0400<br>
&gt; David Shaw &lt;<a href=3D"mailto:dshaw@jabberwocky.com">dshaw@jabberwo=
cky.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; When booting the box with grub2 2.02, it does not work.=C2=A0 The=
 error is:<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0Ramdisk at 0x37979000, length 0x0033b290<br>
&gt; &gt;=C2=A0 =C2=A0gzip image: decompressed addr 0xbfff7000, len 0x00008=
f58: failed<br>
&gt; &gt;=C2=A0 =C2=A0Decompression error: output buffer overrun<br>
&gt; &gt;<br>
&gt;<br>
&gt; Could you test attached patch? While I&#39;m past this message using y=
our<br>
&gt; archive, in qemu-kvm it hangs after &quot;... booting ...&quot; and in=
<br>
&gt; qemu-system-i386 I get something that looks like memory corruption wit=
h<br>
&gt; occasional crash when initrd is uncompressed.<br>
&gt;<br>
&gt; From: Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvi=
djaar@gmail.com</a>&gt;<br>
&gt; Subject: [PATCH] loader/linux: do not pad initrd with zeroes at the en=
d<br>
&gt;<br>
&gt; Syslinux memdisk is using initrd image and needs to know uncompressed<=
br>
&gt; size in advance. For gzip uncompressed size is at the end of compresse=
d<br>
&gt; stream. Grub padded each input file to 4 bytes at the end, which means=
<br>
&gt; syslinux got wrong size.<br>
&gt;<br>
&gt; Linux initramfs loader apparently does not care about trailing alignme=
nt.<br>
&gt; So change code to align beginning of each file instead which<br>
&gt; automatically gives us the correct size for single file.<br>
&gt;<br>
&gt; Reported-By: David Shaw &lt;<a href=3D"mailto:dshaw@jabberwocky.com">d=
shaw@jabberwocky.com</a>&gt;<br>
&gt;<br>
&gt; ---<br>
&gt; =C2=A0grub-core/loader/linux.c | 10 +++++++---<br>
&gt; =C2=A01 file changed, 7 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c<br>
&gt; index 117232f..35b858e 100644<br>
&gt; --- a/grub-core/loader/linux.c<br>
&gt; +++ b/grub-core/loader/linux.c<br>
&gt; @@ -161,6 +161,9 @@ grub_initrd_init (int argc, char *argv[],<br>
&gt; =C2=A0 =C2=A0for (i =3D 0; i &lt; argc; i++)<br>
&gt; =C2=A0 =C2=A0 =C2=A0{<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *fname =3D argv[i];<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 initrd_ctx-&gt;size =3D ALIGN_UP (initrd_ctx-&gt=
;size, 4);<br>
&gt; +<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_memcmp (argv[i], &quot;newc:&quot;=
, 5) =3D=3D 0)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *ptr, *eptr;<br>
&gt; @@ -205,7 +208,7 @@ grub_initrd_init (int argc, char *argv[],<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_ctx-&gt;nfiles++;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_ctx-&gt;components[i].size<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D grub_file_size (initrd_ctx-&gt;compone=
nts[i].file);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 initrd_ctx-&gt;size +=3D ALIGN_UP (initrd_ctx-&g=
t;components[i].size, 4);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 initrd_ctx-&gt;size +=3D initrd_ctx-&gt;componen=
ts[i].size;<br>
&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt; =C2=A0 =C2=A0if (newc)<br>
&gt; @@ -253,6 +256,9 @@ grub_initrd_load (struct grub_linux_initrd_context=
 *initrd_ctx,<br>
&gt; =C2=A0 =C2=A0 =C2=A0{<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ssize_t cursize;<br>
&gt;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_memset (ptr, 0, ALIGN_UP_OVERHEAD ((grub_ad=
dr_t)ptr, 4));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 ptr +=3D ALIGN_UP_OVERHEAD ((grub_addr_t)ptr, 4)=
;<br>
&gt; +<br>
Please don&#39;t abuse the pointer this way.<br>
Also thinking about it, I think that the allocation for initrd should be pa=
ge-aligned and have integer number of pages if it&#39;s not the case alread=
y. I&#39;ll check when I get home<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0if (initrd_ctx-&gt;components[i].newc_name)=
<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ptr +=3D insert_dir (initrd_ctx-&gt=
;components[i].newc_name,<br>
&gt; @@ -283,8 +289,6 @@ grub_initrd_load (struct grub_linux_initrd_context=
 *initrd_ctx,<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D cursize;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize,=
 4));<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 ptr +=3D ALIGN_UP_OVERHEAD (cursize, 4);<br>
&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt; =C2=A0 =C2=A0if (newc)<br>
&gt; =C2=A0 =C2=A0 =C2=A0ptr =3D make_header (ptr, &quot;TRAILER!!!&quot;, =
sizeof (&quot;TRAILER!!!&quot;) - 1, 0, 0);<br>
&gt; --<br>
&gt; tg: (104dff3..) u/initrd-pad (depends on: master)<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d043893fb3846830514e13d3e--

