Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cauL1-0006gZ-N2
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 20:12:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35466)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cauKy-0006eD-BX
	for grub-devel@gnu.org; Mon, 06 Feb 2017 20:12:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cauKx-0001md-02
	for grub-devel@gnu.org; Mon, 06 Feb 2017 20:12:52 -0500
Received: from mail-ua0-x236.google.com ([2607:f8b0:400c:c08::236]:35769)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cauKw-0001mO-Pb
	for grub-devel@gnu.org; Mon, 06 Feb 2017 20:12:50 -0500
Received: by mail-ua0-x236.google.com with SMTP id y9so74205891uae.2
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=5Ohn0qWpXVprycl/d/4ady7fw3MCtBE2G9Dx4YIiSrg=;
	b=p8UVwgajQte2I9FD0fxfobaJQ1gk27UTmhbEkbFaxtUcdswgzeLBRvjJoJc0hg/dk9
	8XXZoOU/bH3ULQbzLHfWYqKatHkDpq85J1Nsi36HdMr++vnBKsyOQsrIYyOmP7t3ar+Y
	N94fbY2+qT5LKrp1p59Or07HQLuqEVrNevMrSxgbA6WdgSYzKM6FccBftYSw3gmbNeiJ
	/gTIp1c6+1qInbMBjGTHnPG9fXk7ihhtWHUBIm8Q4UvhO8n0wTq7eohhxeoG3ya8Au55
	8VQkfNOFE+TfobjNJaL7POcYVbEhDi0hircUEM8BL0sS1xDGg4dyuH9np456Xuuq8ZrN
	NvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=5Ohn0qWpXVprycl/d/4ady7fw3MCtBE2G9Dx4YIiSrg=;
	b=UET2++q1QXct+RMfqERyXhiOxDvYMa0JtwogNfU/16TacLPbBNoBc0rP6hK3kTNQ3a
	0mTqZO4RWjwwtd7lyBJg39uCut3HO8VjT9HMB94Ixaf/WJry/gOIzZIhV4lUjcRftNRk
	3hpR33OapcuFb8uyydkb2nWqpCwXoOoWoALuGfLKcwL8uAlqVNZKZ26cdhogNAkSDxFS
	yl4e7cEo6Cnpc1CLNJGh2BkOhlRUhDheORoTXxqdkz0M6qfACKZzNloYECkAjjExVA4Q
	zRL4Ssnutz6vwrc004CioUDraoU6y1E1j3I70VXWmwGz6xgtJOmo/wyP39SD0G0Fdm6C
	reOA==
X-Gm-Message-State: AIkVDXJu+23+n365NZgQxl1xfJg6IJS0+usYkTIAG3t2EBkQWuKKqnNstJzdN9Vl30s7J5J3atumlZa40rKTFQ==
X-Received: by 10.176.67.193 with SMTP id l59mr6544625ual.0.1486429969840;
	Mon, 06 Feb 2017 17:12:49 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
	<CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
	<20170206164338.GA4484@srcf.ucam.org>
	<CAEaD8JPpP2kqt9Ad7dnvi=23RJGFvOFv-Y3zVE3XqfJukcrpKg@mail.gmail.com>
	<20170206221014.GB15789@srcf.ucam.org>
In-Reply-To: <20170206221014.GB15789@srcf.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 07 Feb 2017 01:12:39 +0000
Message-ID: <CAEaD8JM1WB4V7ezFp4UFKznuw+z3-SrHJLrh1j7i69-jz3W7UA@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114bd27056009f0547e672cc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::236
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
X-List-Received-Date: Tue, 07 Feb 2017 01:12:53 -0000

--001a114bd27056009f0547e672cc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Mon, Feb 6, 2017 =C3=A0 11:11 PM, Matthew Garrett <mjg59@srcf.ucam.org> =
a
=C3=A9crit :

> On Mon, Feb 06, 2017 at 07:58:37PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Mon, 6 Feb 2017, 17:44 Matthew Garrett <mjg59@srcf.ucam.org> wrote:
> >
> > > On Sun, Feb 05, 2017 at 01:28:20PM +0000, Vladimir 'phcoder' Serbinen=
ko
> > > wrote:
> > > > See verify.h for the interface. Obviously if you need changes in th=
e
> API,
> > > > please say.
> > >
> > > I think that's a starting point, but it doesn't seem sufficient for
> some
> > > of the cases I care about. For instance, measuring boot state isn't
> just
> > > about the files that are read - we also need to measure the commands
> > > that grub runs and the command line passed to the kernel, for instanc=
e.
> > >
> > Those can be added as separate non-file verification hooks if they are
> > needed.
>
> Ok. In that case I think this can probably work. I'll try porting it
> over.
>
I added string verification. Now it verifies kernel command line but can be
extended to other stuff.

>
> > > Ideally we'd also have more context available in order to make a bett=
er
> > > decision about which PCR to measure something into, but I can't think
> of
> > > a good way to do that simply by hooking open. That also seems to make
> it
> > > difficult to implement a handler that should only be verifying some
> > > objects - for instance, a UEFI secure boot handler only wants to veri=
fy
> > > the kernel (or something that's chainloaded) and ignore everything
> else.
> > >
> > This branch adds additional parameter to open that indicates what's the
> > file will be used for (kernel, initrd, ...). In which cases doesn't it
> > provide enough context?
>
> Sorry, yes, I missed the previous commit. I think that's enough.
>
> --
> Matthew Garrett | mjg59@srcf.ucam.org
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114bd27056009f0547e672cc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Mon, Feb 6, 2017 =C3=A0=C2=A011:11 PM, Matthew Garrett &lt;<a href=3D"ma=
ilto:mjg59@srcf.ucam.org">mjg59@srcf.ucam.org</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">On Mon, Feb 06, 2017 at 07:58:37PM +=
0000, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br class=3D"gmail_msg">
&gt; On Mon, 6 Feb 2017, 17:44 Matthew Garrett &lt;<a href=3D"mailto:mjg59@=
srcf.ucam.org" class=3D"gmail_msg" target=3D"_blank">mjg59@srcf.ucam.org</a=
>&gt; wrote:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; &gt; On Sun, Feb 05, 2017 at 01:28:20PM +0000, Vladimir &#39;phcoder&#=
39; Serbinenko<br class=3D"gmail_msg">
&gt; &gt; wrote:<br class=3D"gmail_msg">
&gt; &gt; &gt; See verify.h for the interface. Obviously if you need change=
s in the API,<br class=3D"gmail_msg">
&gt; &gt; &gt; please say.<br class=3D"gmail_msg">
&gt; &gt;<br class=3D"gmail_msg">
&gt; &gt; I think that&#39;s a starting point, but it doesn&#39;t seem suff=
icient for some<br class=3D"gmail_msg">
&gt; &gt; of the cases I care about. For instance, measuring boot state isn=
&#39;t just<br class=3D"gmail_msg">
&gt; &gt; about the files that are read - we also need to measure the comma=
nds<br class=3D"gmail_msg">
&gt; &gt; that grub runs and the command line passed to the kernel, for ins=
tance.<br class=3D"gmail_msg">
&gt; &gt;<br class=3D"gmail_msg">
&gt; Those can be added as separate non-file verification hooks if they are=
<br class=3D"gmail_msg">
&gt; needed.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Ok. In that case I think this can probably work. I&#39;ll try porting it<br=
 class=3D"gmail_msg">
over.<br class=3D"gmail_msg"></blockquote><div>I added string verification.=
 Now it verifies kernel command line but can be extended to other stuff.=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
&gt; &gt; Ideally we&#39;d also have more context available in order to mak=
e a better<br class=3D"gmail_msg">
&gt; &gt; decision about which PCR to measure something into, but I can&#39=
;t think of<br class=3D"gmail_msg">
&gt; &gt; a good way to do that simply by hooking open. That also seems to =
make it<br class=3D"gmail_msg">
&gt; &gt; difficult to implement a handler that should only be verifying so=
me<br class=3D"gmail_msg">
&gt; &gt; objects - for instance, a UEFI secure boot handler only wants to =
verify<br class=3D"gmail_msg">
&gt; &gt; the kernel (or something that&#39;s chainloaded) and ignore every=
thing else.<br class=3D"gmail_msg">
&gt; &gt;<br class=3D"gmail_msg">
&gt; This branch adds additional parameter to open that indicates what&#39;=
s the<br class=3D"gmail_msg">
&gt; file will be used for (kernel, initrd, ...). In which cases doesn&#39;=
t it<br class=3D"gmail_msg">
&gt; provide enough context?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Sorry, yes, I missed the previous commit. I think that&#39;s enough.<br cla=
ss=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
Matthew Garrett | <a href=3D"mailto:mjg59@srcf.ucam.org" class=3D"gmail_msg=
" target=3D"_blank">mjg59@srcf.ucam.org</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div></div>

--001a114bd27056009f0547e672cc--

