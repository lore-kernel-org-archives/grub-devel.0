Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrNUj-000535-6v
	for mharc-grub-devel@gnu.org; Sun, 10 May 2015 05:25:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrNUg-00050w-Fz
	for grub-devel@gnu.org; Sun, 10 May 2015 05:25:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrNUe-0003fS-G0
	for grub-devel@gnu.org; Sun, 10 May 2015 05:25:54 -0400
Received: from mail-wg0-x22b.google.com ([2a00:1450:400c:c00::22b]:36504)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrNUe-0003fA-7i
	for grub-devel@gnu.org; Sun, 10 May 2015 05:25:52 -0400
Received: by wgiu9 with SMTP id u9so104669766wgi.3
	for <grub-devel@gnu.org>; Sun, 10 May 2015 02:25:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=teiyfem1DETeCeS3rChpQ4XJcfr2xcIoQMF3DyIL5z8=;
	b=RxgLu/Bo37qHw3JzPATNkV7MeQMRl7hrblgQV+LVWMHTV4qsL3I3SHyeFSQOG+tUMP
	ojZTh4RQ9FJrh2ejUHCqQqrkmkkrt9nxLWhvsLZ7jOKv/9IrvoayS6Er8LxuA6bnjbMb
	ycFz2YB/W2zdmMda48o3s9Qy2sEtpc308oWuhM/fsu3VNUN+krjnTh1XzoetWfKUQRFp
	TDCG9KtiVNRBPfNKZ5WRs9TZBrra1koRQa5v94qcA0xTpo+hFmECdVz7eocBBgdJhq96
	40GU+6FhnVhPi42KLXTk2ZFscIhfz+FD5Qoz6C0OtGt2GNmfxebPXwBIlIcKQKDHghuD
	nzhg==
MIME-Version: 1.0
X-Received: by 10.180.91.77 with SMTP id cc13mr10431538wib.88.1431249950845;
	Sun, 10 May 2015 02:25:50 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Sun, 10 May 2015 02:25:50 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Sun, 10 May 2015 02:25:50 -0700 (PDT)
In-Reply-To: <20150508180942.GA5221@aepfle.de>
References: <20150508180551.GA3996@aepfle.de> <20150508180942.GA5221@aepfle.de>
Date: Sun, 10 May 2015 11:25:50 +0200
Message-ID: <CAEaD8JP4japsCouc4XO-imPMnoj-C6Lps+9jJGdzQ8UAMOifKw@mail.gmail.com>
Subject: Re: cursor position does not follow output
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043be0aae7aecc0515b6d8b4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22b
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
X-List-Received-Date: Sun, 10 May 2015 09:25:55 -0000

--f46d043be0aae7aecc0515b6d8b4
Content-Type: text/plain; charset=UTF-8

What do you use as terminal on host side? Does it support vt100? Can you
enable recoding to see what sequence was sent?
On May 8, 2015 20:09, "Olaf Hering" <olaf@aepfle.de> wrote:

> On Fri, May 08, Olaf Hering wrote:
>
> > In my testing with a PV guest I notice that the cursor during input
> > remains at the 24th row. The actual output of the help command for
> > example lists all possible commands and causes scrolling. If I enter
> > something the input does not appear at the bottom but at the 24 row.
>
> The output looks like that:
>
>
>                           GNU GRUB  version 2.02~beta2
>
>    Minimal BASH-like line editing is supported. For the first word, TAB
>    lists possible command completions. Anywhere else TAB lists possible
>    device or file completions.
>
>
> grub> s
> error: can't find command `s'.
> grub> s
> error: can't find command `s'.
> grub> s
> error: can't find command `s'.
> grub> s
> error: can't find command `s'.
> grub> s
> error: can't find command `s'.
> grub> s
> error: can't find command `s'.
> grub> s
> error: can't find command `s'.
> grub> s
> error:ssssss find command `s'.
> error: can't find command `ssss'.'.
> grub>
>
>
> That is, whatever I do the input appears in the line with all the 'sss'.
> Happens within a screen session and with a plain xterm.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d043be0aae7aecc0515b6d8b4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">What do you use as terminal on host side? Does it support vt=
100? Can you enable recoding to see what sequence was sent?</p>
<div class=3D"gmail_quote">On May 8, 2015 20:09, &quot;Olaf Hering&quot; &l=
t;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br type=
=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">On Fri, May 08, Olaf Hering=
 wrote:<br>
<br>
&gt; In my testing with a PV guest I notice that the cursor during input<br=
>
&gt; remains at the 24th row. The actual output of the help command for<br>
&gt; example lists all possible commands and causes scrolling. If I enter<b=
r>
&gt; something the input does not appear at the bottom but at the 24 row.<b=
r>
<br>
The output looks like that:<br>
<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 GNU GRUB=C2=A0 version 2.02~beta2<br>
<br>
=C2=A0 =C2=A0Minimal BASH-like line editing is supported. For the first wor=
d, TAB<br>
=C2=A0 =C2=A0lists possible command completions. Anywhere else TAB lists po=
ssible<br>
=C2=A0 =C2=A0device or file completions.<br>
<br>
<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error: can&#39;t find command `s&#39;.<br>
grub&gt; s<br>
error:ssssss find command `s&#39;.<br>
error: can&#39;t find command `ssss&#39;.&#39;.<br>
grub&gt;<br>
<br>
<br>
That is, whatever I do the input appears in the line with all the &#39;sss&=
#39;.<br>
Happens within a screen session and with a plain xterm.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--f46d043be0aae7aecc0515b6d8b4--

