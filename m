Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VI3J0-0005AU-S7
	for mharc-grub-devel@gnu.org; Fri, 06 Sep 2013 17:11:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59412)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI3Iz-0005AE-1x
	for grub-devel@gnu.org; Fri, 06 Sep 2013 17:11:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI3Iw-0007Bi-30
	for grub-devel@gnu.org; Fri, 06 Sep 2013 17:11:00 -0400
Received: from mail-ie0-x22f.google.com ([2607:f8b0:4001:c03::22f]:60026)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI3Iv-0007BW-KQ
	for grub-devel@gnu.org; Fri, 06 Sep 2013 17:10:57 -0400
Received: by mail-ie0-f175.google.com with SMTP id u16so7712241iet.6
	for <grub-devel@gnu.org>; Fri, 06 Sep 2013 14:10:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=d4zXI5unIOjnkgQ1IeC5ZwSXS19H2sB5SUU9T8lpiKk=;
	b=YP695DnzO2r8nfXIL7sxaEL8usKkXSTewhJcA3Is61EuIp3QK6uDQJCAFAtr3tEVDg
	wChVThINYtvFBYBJSTtxw36Wc/fx+yPVxYynA0Fnvm0b8ax9BoQZQ9wEEolN8BwJ0fCG
	c0QR8cKjAow9qSgr8mukLRISEF+ZewjoFkyQkiYG0Fzy8yEUKNs/prKRXYMwBdXFVC3D
	zPbDTYg/c8FCVFELtt8Oasqah9w/loULWE/VQcw++M1s6XS/KBUh9FGaAk7Ho0tOOpMv
	Gtw7e7WI0JwQfiwZYzyo6+shVCrVHFsqBHdDckKPI9QOWWMgqvwSygb9Mcd2wI9b3UC+
	PW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=d4zXI5unIOjnkgQ1IeC5ZwSXS19H2sB5SUU9T8lpiKk=;
	b=FuAepY3Bax8oFVx/cn7Ux710hBPR1LAUBsthtvFHMKgRt/Cx/FDnuGa7QEjARXNv7W
	HC9RzR/U4BftQOrpHhvtIbXiPMQcetoQfp3vw4cY+62o/0mJ+/qANzeWsJofLU1qIiyk
	elYixjUVnp2jt3zh86/kcRiDfeZs9wdL43ohnU0igVc9NTtbRaP+RUZlTtHSEHGaOYRZ
	2KkYBv1GyTj8oC/pmwCkwPqX0bXEw4s0BVCRzI0eX80Ou2a4D3hhi3jly6aVLFvrMr1G
	QvlE0y7GUCqF65beRJ59maS0j7WMHIKs89LGjIj9gPiPwERdExhuRy/Gp+zJcawJ8TQ4
	ooeg==
X-Gm-Message-State: ALoCoQkjVyC51NF5LUUJvAfQNdFaDUgyqzdLmkYgPQcS/2b0fPV55UhjXoVIfxzilR08LIA9EpZLmti6Tn1mUIbd7EkcdS067T1hJPt5MGfDfv8E5UzWyzmdTLkO6SsVkmks2iPnukR9P5QjXfeOT6TyqbkavdbaymrpTxboa8ImG+djicClKRgmQHWlz70NQD1Ewz/T9zzu
MIME-Version: 1.0
X-Received: by 10.43.117.194 with SMTP id fn2mr22523icc.65.1378501857140; Fri,
	06 Sep 2013 14:10:57 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Fri, 6 Sep 2013 14:10:57 -0700 (PDT)
In-Reply-To: <20130906234010.72e07031@opensuse.site>
References: <1378484333-13577-1-git-send-email-jonmccune@google.com>
	<1378484333-13577-5-git-send-email-jonmccune@google.com>
	<20130906234010.72e07031@opensuse.site>
Date: Fri, 6 Sep 2013 14:10:57 -0700
Message-ID: <CADtfRCVkvOTPiP-N0hN=w7tQs9pRdepyzvM_URr0y3NhaxuaNQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] Add -k,
	--pubkey=FILE support to grub-install command
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec5186cbe847bf804e5bd792c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22f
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
X-List-Received-Date: Fri, 06 Sep 2013 21:11:02 -0000

--bcaec5186cbe847bf804e5bd792c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Good points, I'll fix these and send a new version of the patch after I
hear what folks think about the more substantial changes.

On Fri, Sep 6, 2013 at 12:40 PM, Andrey Borzenkov <arvidjaar@gmail.com>wrot=
e:

> =D0=92 Fri,  6 Sep 2013 09:18:52 -0700
> Jon McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>
> > +pubkey_file_arg=3D""
> > +if [ -e "$pubkey_file" ]; then
> > +    pubkey_file_arg=3D"--pubkey=3D$pubkey_file"
> > +fi
> > +
>
> You should return an error if file does not exist, not silently ignore
> it.


Will fix.


> > +     --pubkey | -k)
> > +         pubkey_file=3D`argument $option "$@"`;
> grub_process_install_options_consumed=3D2 ;;
> > +     --pubkey=3D*)
> > +         pubkey_file=3D`echo "$option" | sed 's/--pubkey=3D//'`
> grub_process_install_options_consumed=3D1;;
>
> grub-mkimage supports multiple keys. This will work only for exactly
> one.
>
>
Will fix.

Thanks,
-Jon

--bcaec5186cbe847bf804e5bd792c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Good points, I&#39;ll fix these and send a new version of =
the patch after I hear what folks think about the more substantial changes.=
<br><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Sep 6=
, 2013 at 12:40 PM, Andrey Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailt=
o:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span>=
 wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">=D0=92 Fri, =C2=A06 Sep 2013 09:18:52 -0700<=
br>
Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com" target=3D"_blank">jo=
nmccune@google.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div><br><br>
&gt; +pubkey_file_arg=3D&quot;&quot;<br>
&gt; +if [ -e &quot;$pubkey_file&quot; ]; then<br>
&gt; + =C2=A0 =C2=A0pubkey_file_arg=3D&quot;--pubkey=3D$pubkey_file&quot;<b=
r>
&gt; +fi<br>
&gt; +<br>
<br>
</div>You should return an error if file does not exist, not silently ignor=
e<br>
it.</blockquote><div><br></div><div>Will fix.</div><div>=C2=A0<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><div>
&gt; + =C2=A0 =C2=A0 --pubkey | -k)<br>
&gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 pubkey_file=3D`argument $option &quot;$@=
&quot;`; grub_process_install_options_consumed=3D2 ;;<br>
&gt; + =C2=A0 =C2=A0 --pubkey=3D*)<br>
&gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 pubkey_file=3D`echo &quot;$option&quot; =
| sed &#39;s/--pubkey=3D//&#39;` grub_process_install_options_consumed=3D1;=
;<br>
<br>
</div>grub-mkimage supports multiple keys. This will work only for exactly<=
br>
one.<br>
<div><br></div></blockquote><div><br></div><div>Will fix.</div><div><br></d=
iv><div>Thanks,</div><div>-Jon</div><div><br></div></div></div></div>

--bcaec5186cbe847bf804e5bd792c--

