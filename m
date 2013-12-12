Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vr8va-0000K5-Mt
	for mharc-grub-devel@gnu.org; Thu, 12 Dec 2013 11:15:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46606)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr8vV-0000Ih-9M
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:15:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr8vQ-0001Wj-Bb
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:15:49 -0500
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:50721)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr8vP-0001Wb-Q8
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:15:44 -0500
Received: by mail-wi0-f178.google.com with SMTP id bz8so2730351wib.11
	for <grub-devel@gnu.org>; Thu, 12 Dec 2013 08:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=beNMz9JEILZKn0OZvf1inHsmRYHxtuCSn7/B7as0kmA=;
	b=kEPUrTy6PmAKTc3hsN3ZU0IZNr/FZy02t3Siy4uI07ZXY4rT3s71/UMO3PeW2y2Qd1
	IceITbmtpdoh2i4GczaP30tsYE47rOXLl2cXNp4KGeUyq5Btt3m9Ixd02JpCh8/9hSxg
	mLlEVyqHDe83dW6AqwGgRj4EAKPUUKNI5z10T3WEEhUHe/FVU+jEyBFEOMaAdUnjjwO9
	/vZQrYJAqPOxeldgZgmEFuOv8RiNtHD+IYdKj/rsYsVRqnngMWGx2U1WuHLKUGyqGEm8
	fJzyXW5ITdzjQA28XpPwe6hYw+QOwp5iJY2k7dup0ios3JOn0Zwhc05Q+PVO55WHAzLa
	0gMw==
MIME-Version: 1.0
X-Received: by 10.180.205.162 with SMTP id lh2mr8280900wic.57.1386864943005;
	Thu, 12 Dec 2013 08:15:43 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 12 Dec 2013 08:15:42 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 12 Dec 2013 08:15:42 -0800 (PST)
In-Reply-To: <20131212161159.GF1431@riva.ucam.org>
References: <20131212153643.GA1431@riva.ucam.org>
	<20131212153722.GC1431@riva.ucam.org>
	<20131212194805.5d81a2e7@opensuse.site>
	<20131212161159.GF1431@riva.ucam.org>
Date: Thu, 12 Dec 2013 17:15:42 +0100
Message-ID: <CAEaD8JPCmBZ7h6dMbeKWH+wW_hTq+kQPyzJSxUd7c2ndsALzSA@mail.gmail.com>
Subject: Re: [PATCH 2/4] Accept environment variables on the command line for
	Xen.
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c37d284785bd04ed58a8e5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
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
X-List-Received-Date: Thu, 12 Dec 2013 16:15:54 -0000

--001a11c37d284785bd04ed58a8e5
Content-Type: text/plain; charset=ISO-8859-1

loongson currently parses only automatic arguments. This shouldn't be a
problem
On Dec 12, 2013 5:12 PM, "Colin Watson" <cjwatson@ubuntu.com> wrote:

> On Thu, Dec 12, 2013 at 07:48:05PM +0400, Andrey Borzenkov wrote:
> > > +   Accept environment variables on the command line for Xen.
> >
> > Thank you!
> >
> > It may make sense to generalize it to other archs. At least EFI
> > definitely comes in mind. In this case platform specific part is only
> > to fetch parameter string(s). What about
> >
> > - move fetch_command_line_word and parse_command_line to separate file
> >   that is included for specific platforms only
> > - make each platform that can accept fetch parameters in platform
> >   specific way and call common code (parse_command_line)
> >
> > Does it make sense?
>
> That might well be sensible, yes (multiboot too IIRC), but I was
> concerned about generalising this too early since some ports already
> have specialised requirements for command-line parsing - e.g. I think
> mipsel-loongson has some oddities.  Maybe it would be best to do that
> kind of thing as a follow-up patch series?
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c37d284785bd04ed58a8e5
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>loongson currently parses only automatic arguments. This shouldn&#39;t b=
e a problem</p>
<div class=3D"gmail_quote">On Dec 12, 2013 5:12 PM, &quot;Colin Watson&quot=
; &lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>&gt; wr=
ote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
On Thu, Dec 12, 2013 at 07:48:05PM +0400, Andrey Borzenkov wrote:<br>
&gt; &gt; + =A0 Accept environment variables on the command line for Xen.<b=
r>
&gt;<br>
&gt; Thank you!<br>
&gt;<br>
&gt; It may make sense to generalize it to other archs. At least EFI<br>
&gt; definitely comes in mind. In this case platform specific part is only<=
br>
&gt; to fetch parameter string(s). What about<br>
&gt;<br>
&gt; - move fetch_command_line_word and parse_command_line to separate file=
<br>
&gt; =A0 that is included for specific platforms only<br>
&gt; - make each platform that can accept fetch parameters in platform<br>
&gt; =A0 specific way and call common code (parse_command_line)<br>
&gt;<br>
&gt; Does it make sense?<br>
<br>
That might well be sensible, yes (multiboot too IIRC), but I was<br>
concerned about generalising this too early since some ports already<br>
have specialised requirements for command-line parsing - e.g. I think<br>
mipsel-loongson has some oddities. =A0Maybe it would be best to do that<br>
kind of thing as a follow-up patch series?<br>
<br>
--<br>
Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com=
</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c37d284785bd04ed58a8e5--

