Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dFjfq-0005mc-9b
	for mharc-grub-devel@gnu.org; Tue, 30 May 2017 12:07:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dFjfl-0005iW-Si
	for grub-devel@gnu.org; Tue, 30 May 2017 12:07:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dFjfk-0007r9-QU
	for grub-devel@gnu.org; Tue, 30 May 2017 12:07:05 -0400
Received: from mail-yw0-x22f.google.com ([2607:f8b0:4002:c05::22f]:35745)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dFjfk-0007r0-Lj
	for grub-devel@gnu.org; Tue, 30 May 2017 12:07:04 -0400
Received: by mail-yw0-x22f.google.com with SMTP id l74so42086583ywe.2
	for <grub-devel@gnu.org>; Tue, 30 May 2017 09:07:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=/3X97xwbQnv8U4DMZOeFE6RhHjeFlmSyPbhpCzutvsg=;
	b=iwoEQ7XksQJ4I8HqRWKdfYSeqBnQnjHhcizcL60fRNtZwW9slHDcD4DpussjSzkT0a
	u+8M5dpApk+cwtqhBIsjP6O92B+7smo7bYpncV74RLLJo+FFXRLfhhon+4Uvzkg31IBh
	tu5PYrauAPfGlv3QtrkRbw1cAUEGp5fRUx16PfBSm5BOyF7lQZkFbzBT1SnyoJ1PsCkS
	DjTTO7uHDnFgELG0+fOSsC8t99Am/UDkYft+9sLOW6kysG8rLympn9F9QSn5KRjZb9hf
	CQylxZjZ2n4S0UtD1urNgwGa/4ee0I1K2/1cw8ONe8ZqVA+GJjtraNtJlSA3MbDffgMs
	Hfcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=/3X97xwbQnv8U4DMZOeFE6RhHjeFlmSyPbhpCzutvsg=;
	b=YhTRT82Ij2zogWnhyU4Wicauj/GG/Zbb+yA9QWNIwa8QzBDCnIFPrIP9MTClFqy2wk
	S7u/s2BcBGv0XFQOiZwUooNQ2JYFtJC7sFKgNHM1AX4XRwOzN3YtaGdEKB9sPX23UnB1
	PtHI3BhQZBjqzUCQkf7METEMI2A9t8LQE/5bmrd8B831HDShJElbeQpog2Z30eAfCL2U
	rdRme/pBVpUAYFxjszXp3jnCEoB6VKVc3e3oxNl41VWwNqRojycOuLFo83fgkK2/5rxE
	RaIUz9k/KVlu8Tw3E1ny7SNcNlU4DrNZPlQaw1iIVPlKFzyJj62GFp+uCu/DVfA7XJDE
	89WQ==
X-Gm-Message-State: AODbwcAV5zw4L0FAwM1DI/9siTE/FnN5TIiKBztgQuk9ODe/t7kz6q2U
	zIx61zwwi/Etc5UxodU/szJXjpdAnbtp
X-Received: by 10.13.251.196 with SMTP id l187mr13066106ywf.78.1496160423388; 
	Tue, 30 May 2017 09:07:03 -0700 (PDT)
MIME-Version: 1.0
References: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
	<CAEaD8JNBu87EbiWZYGREkeZYF+6fnOFrkKhxEW5doWfb7zUQhQ@mail.gmail.com>
	<20170524113551.GF32240@bivouac.eciton.net>
In-Reply-To: <20170524113551.GF32240@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 30 May 2017 16:06:52 +0000
Message-ID: <CAEaD8JO36xqScQEu=p7+MV=ucUCNYbEPoyoFEbWZHDCf7yaGXQ@mail.gmail.com>
Subject: Re: "arm_coreboot: Support DMA" breaks arm64
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c080a129065490550bffe0d"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22f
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
X-List-Received-Date: Tue, 30 May 2017 16:07:08 -0000

--94eb2c080a129065490550bffe0d
Content-Type: text/plain; charset="UTF-8"

LGTM

On Wed, May 24, 2017, 13:36 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> Apologies for delay, got knocked out by a bad cold.
>
> On Thu, May 11, 2017 at 06:33:34PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > > Thoughts?
> > >
> > I don't think that functions in cache.h are used outside of kernel on
> arm64
> > currently. We can just remove cache.h from the list of exported headers
>
> That's true. So, would something like the below be acceptable?
>
> /
>     Leif
>
> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
> index 1045138..622f946 100644
> --- a/grub-core/Makefile.am
> +++ b/grub-core/Makefile.am
> @@ -66,7 +66,9 @@ CLEANFILES += grub_script.yy.c grub_script.yy.h
>
>  include $(srcdir)/Makefile.core.am
>
> +if !COND_arm64
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/cache.h
> +endif
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/command.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/device.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/disk.h
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c080a129065490550bffe0d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, May 24, 201=
7, 13:36 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif=
.lindholm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>Apologies for delay, got knocked out by a bad cold.<br>
<br>
On Thu, May 11, 2017 at 06:33:34PM +0000, Vladimir &#39;phcoder&#39; Serbin=
enko wrote:<br>
&gt; &gt; Thoughts?<br>
&gt; &gt;<br>
&gt; I don&#39;t think that functions in cache.h are used outside of kernel=
 on arm64<br>
&gt; currently. We can just remove cache.h from the list of exported header=
s<br>
<br>
That&#39;s true. So, would something like the below be acceptable?<br>
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am<br>
index 1045138..622f946 100644<br>
--- a/grub-core/Makefile.am<br>
+++ b/grub-core/Makefile.am<br>
@@ -66,7 +66,9 @@ CLEANFILES +=3D grub_script.yy.c grub_script.yy.h<br>
<br>
=C2=A0include $(srcdir)/<a href=3D"http://Makefile.core.am" rel=3D"noreferr=
er" target=3D"_blank">Makefile.core.am</a><br>
<br>
+if !COND_arm64<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/cache.h<br>
+endif<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/command.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/device.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/disk.h<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c080a129065490550bffe0d--

