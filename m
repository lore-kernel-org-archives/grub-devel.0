Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XV6VE-0003Tr-3d
	for mharc-grub-devel@gnu.org; Fri, 19 Sep 2014 18:18:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XV6VC-0003Td-1o
	for grub-devel@gnu.org; Fri, 19 Sep 2014 18:18:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XV6V7-0001Lk-B2
	for grub-devel@gnu.org; Fri, 19 Sep 2014 18:18:05 -0400
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:54869)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1XV6V7-0001Ju-5P
	for grub-devel@gnu.org; Fri, 19 Sep 2014 18:18:01 -0400
Received: by mail-oi0-f45.google.com with SMTP id g201so1013564oib.18
	for <grub-devel@gnu.org>; Fri, 19 Sep 2014 15:17:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=6Zb4FMg0Aa4o2TQMlM3QP3AaJF009xj4Vd6z1EG7z9c=;
	b=UZtFSGddvPR9tydpNkzkKe1syzHobrh5XE2lL7uc8sl+9V52eYtM38xSYeecx7P8uh
	pLYyYoRkyGAEfYhn3kuZO4mScfSmM3VzE7wtKpL3Gsf+TlrWJ9EV887RFhcNS1mbLai4
	qMBQlAWmZ0vE++GYYUYLnROucGHqCWlRn6/xyBgYG3U8/3wwmHsotzfj3rptXuLszfUH
	WjBTBFsGDVGVZf6XBUiOMXb5QHwSrR3lQLOnLDPn4d57Ik1iA/UyYjoGZfENCT80A/1k
	TaoX4DI0EgeQuXpsH8DVDTRmlyT0v6Em4JKOs7muVg3VqGyTEdPPtmndynHDDMdILCXz
	otcw==
MIME-Version: 1.0
X-Received: by 10.60.160.74 with SMTP id xi10mr279908oeb.56.1411165075038;
	Fri, 19 Sep 2014 15:17:55 -0700 (PDT)
Received: by 10.182.10.101 with HTTP; Fri, 19 Sep 2014 15:17:54 -0700 (PDT)
In-Reply-To: <5404C175.3090601@gmail.com>
References: <CAA0a8nXUjyAYqiTneyzm=bE7iuxv5ytY6uTqR9fRs3Yw_0pHhQ@mail.gmail.com>
	<5404C175.3090601@gmail.com>
Date: Fri, 19 Sep 2014 15:17:54 -0700
Message-ID: <CAA0a8nWg0tHgs=MBwbnsVRCc+HnOAan9SGhBX4=Q-KkwJs-v-A@mail.gmail.com>
Subject: Re: Has anyone integrate openSSL into GRUB?
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0117697d046601050372799b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22d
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
X-List-Received-Date: Fri, 19 Sep 2014 22:18:07 -0000

--089e0117697d046601050372799b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thank you for bringing up the licensing issue.  It would have been a waste
of time developing it and then can't use it.  I think our group is going to
pursue the gnuTLS route.  If anyone has experienced in integrating gnuTLS
or any other library into GRUB2, please let me know.  Thanks.

On Mon, Sep 1, 2014 at 11:56 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <
phcoder@gmail.com> wrote:

> On 30.08.2014 00:55, Mat Troi wrote:
> > Hi,
> >
> > Just wondering if anyone has tried to integrate openSSL into GRUB?
> >
> It's possible to integrate GnuTLS in GRUB. It may even appear to work.
> But without good entropy source SSL/TLS is as good as xoring with
> 49686176656e6f6964656161626f757463727970746f
> > Thanks,
> > Matt
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--089e0117697d046601050372799b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thank you for bringing up the licensing issue.=C2=A0 It wo=
uld have been a waste of time developing it and then can&#39;t use it.=C2=
=A0 I think our group is going to pursue the gnuTLS route.=C2=A0 If anyone =
has experienced in integrating gnuTLS or any other library into GRUB2, plea=
se let me know.=C2=A0 Thanks.<br></div><div class=3D"gmail_extra"><br><div =
class=3D"gmail_quote">On Mon, Sep 1, 2014 at 11:56 AM, Vladimir &#39;=CF=86=
-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phco=
der@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><span class=3D"">On 30.08.2014 00:55, Mat T=
roi wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; Just wondering if anyone has tried to integrate openSSL into GRUB?<br>
&gt;<br>
</span>It&#39;s possible to integrate GnuTLS in GRUB. It may even appear to=
 work.<br>
But without good entropy source SSL/TLS is as good as xoring with<br>
49686176656e6f6964656161626f757463727970746f<br>
&gt; Thanks,<br>
&gt; Matt<br>
<div class=3D"HOEnZb"><div class=3D"h5">&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--089e0117697d046601050372799b--

