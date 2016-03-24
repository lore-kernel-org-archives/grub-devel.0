Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aj3CP-0002Kr-H4
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2016 07:13:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57101)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aj3CM-0002KG-Rs
	for grub-devel@gnu.org; Thu, 24 Mar 2016 07:13:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aj3CL-0007Bi-Gr
	for grub-devel@gnu.org; Thu, 24 Mar 2016 07:13:06 -0400
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:35972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aj3CL-0007AX-65
	for grub-devel@gnu.org; Thu, 24 Mar 2016 07:13:05 -0400
Received: by mail-wm0-x22a.google.com with SMTP id u125so7968081wmg.1
	for <grub-devel@gnu.org>; Thu, 24 Mar 2016 04:13:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=da7uvcpYYc5882gdpJ8TztnldtOBxjMRV1TVFpnaO/Q=;
	b=ByAU2Pdq+26UpK4OA4sl0NPL0V6jaPkNrkcYHiV/mDdjyAnhFt59HqyCspj6oMXkU3
	wbYtoY1wI4pQvEyLQOKKwFJjYhoSYJMYgK0oLx97lNSuxaFCnKUPKo6NGygCF/ZYABRZ
	GqdghV8kHmRAx58iwOzkUjl6c06MlgAdWaEqjnwAD4ycDFt731nSb9bcByk3om6iXTSi
	LLVgzFK3hS0HZ5iv4vJP/NskrrezE9hHrBTcVETJjg+Tn4MpKjBKW2u7Pc20t11BFNXs
	8rnkDZO2vfr3Q5m1su07gEjJRjHcuRlh3SFwNL365CROc5KYVcsgrXSF0hW59lWrbH2t
	NnKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=da7uvcpYYc5882gdpJ8TztnldtOBxjMRV1TVFpnaO/Q=;
	b=QB0B9cV4YW000UJHoeyhhdqukPP3STfgMXrxQ1pkIWI3nzNDi5VT+rveS55L4msAZX
	jSmKQo1H5Q3FFJozzvj0bn7s4dARiXigmPV2nGXkEokEVA4RpPa6IjJqPprYNLDK+8hX
	Sa4bpsjgR0TLrrUgliizVjTf4q2ah/p3apcVhk1aEpPlDJ1e6LYHEHsZJpfdKhTV73eR
	YIWnWiVB17d5NpXWntIxe4AbkCWhqOhDzakjrebemRQIDUrRU/s/8FXhGxbbY9cAVIec
	R2q0fJLf6DqfUeyLFq9skzpEe12t4oHLJu+2uWGGdLgXklOmSP0EZXZ/oAISj6Z/mWqP
	8E2Q==
X-Gm-Message-State: AD7BkJJH4RLz0u9nMXX1gHi0ZvCJmaB7aHZSOwWXYtYzDrsROWPAjCxm0Jkl+50WSTeJnDJvwcgBJ45FrgKliQ==
X-Received: by 10.194.249.42 with SMTP id yr10mr9195461wjc.12.1458817984328;
	Thu, 24 Mar 2016 04:13:04 -0700 (PDT)
MIME-Version: 1.0
References: <20160324102037.GA30805@gmail.com>
	<CAA91j0UEHzSz5f2g6bTY_gwSADBvreSa5qzn-Hgp+rQE7K=J_A@mail.gmail.com>
In-Reply-To: <CAA91j0UEHzSz5f2g6bTY_gwSADBvreSa5qzn-Hgp+rQE7K=J_A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 24 Mar 2016 11:12:54 +0000
Message-ID: <CAEaD8JOZYd7RdJ0xu-Hs5G0U3iJgQfrmUi2UhbeNj3RvFudHmw@mail.gmail.com>
Subject: Re: at_keyboard breaks rebooting of system
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c28706bf7d4a052ec98726
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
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
X-List-Received-Date: Thu, 24 Mar 2016 11:13:08 -0000

--001a11c28706bf7d4a052ec98726
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le jeu. 24 mars 2016 12:10, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9=
crit :

> On Thu, Mar 24, 2016 at 1:20 PM, Olaf Hering <olaf@aepfle.de> wrote:
> > While trying to enable a german keymap in grub2 I run into some grub2 o=
r
> > BIOS bug on my Esprimo M9400. After 'terminal_input at_keyboard' reboot
> > just hangs, in grub2, Linux and Xen. Poweroff still works. In Linux the
> > cursor stops blinking when the reboot is supposed to happen. In grub2
> > the cursor does still blink.
> >
> > It looks like at_keyboard is required to get a non-US keymap in grub2.
> >
> > Any idea what might be the culprit, anything I can try?
> >
>
> One potential problem is that at_keyboard directly competes with BIOS
> for input characters. It probably should disable BIOS keyboard
> processing on i386-pc platform while is is active.
>
> There was alternative suggestion (because at_keyboard was too
> unreliable) to use extended BIOS keyboard service.
>
Which doesn't provide enough data to handle some of common keyboard layout
features like AltGr

>
> https://lists.gnu.org/archive/html/help-grub/2015-07/msg00004.html
> (and thread that led to it)
>
> ... hmm ... I thought there was a followup but I cannot find it.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c28706bf7d4a052ec98726
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le jeu. 24 mars 2016 12=
:10, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On Thu, Mar 24, 2016 at 1:20 PM, Olaf Hering &lt;<a href=3D"mailto:olaf@=
aepfle.de" target=3D"_blank">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; While trying to enable a german keymap in grub2 I run into some grub2 =
or<br>
&gt; BIOS bug on my Esprimo M9400. After &#39;terminal_input at_keyboard&#3=
9; reboot<br>
&gt; just hangs, in grub2, Linux and Xen. Poweroff still works. In Linux th=
e<br>
&gt; cursor stops blinking when the reboot is supposed to happen. In grub2<=
br>
&gt; the cursor does still blink.<br>
&gt;<br>
&gt; It looks like at_keyboard is required to get a non-US keymap in grub2.=
<br>
&gt;<br>
&gt; Any idea what might be the culprit, anything I can try?<br>
&gt;<br>
<br>
One potential problem is that at_keyboard directly competes with BIOS<br>
for input characters. It probably should disable BIOS keyboard<br>
processing on i386-pc platform while is is active.<br>
<br>
There was alternative suggestion (because at_keyboard was too<br>
unreliable) to use extended BIOS keyboard service.<br></blockquote></div><d=
iv>Which doesn&#39;t provide enough data to handle some of common keyboard =
layout features like AltGr</div><div class=3D"gmail_quote"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
<br>
<a href=3D"https://lists.gnu.org/archive/html/help-grub/2015-07/msg00004.ht=
ml" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive/html=
/help-grub/2015-07/msg00004.html</a><br>
(and thread that led to it)<br>
<br>
... hmm ... I thought there was a followup but I cannot find it.<br>
<br><br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a11c28706bf7d4a052ec98726--

