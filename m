Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YTaQv-0006q2-7m
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2015 13:23:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57512)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YTaQs-0006mq-Ra
	for grub-devel@gnu.org; Thu, 05 Mar 2015 13:23:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YTaQr-00080R-SC
	for grub-devel@gnu.org; Thu, 05 Mar 2015 13:23:38 -0500
Received: from mail-we0-x229.google.com ([2a00:1450:400c:c03::229]:37141)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YTaQr-00080D-LP
	for grub-devel@gnu.org; Thu, 05 Mar 2015 13:23:37 -0500
Received: by wesx3 with SMTP id x3so8093842wes.4
	for <grub-devel@gnu.org>; Thu, 05 Mar 2015 10:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=B2dEO4BHilq+XTnU71akSqIa/236KiVWBJVyeroAC9c=;
	b=tUurQQdBkYumize/1z13f4W+4i7nnoCXQHTjTSdMCa0IgdO1FXxM4Mw+95Ag6YmMkO
	wbj9L6J3UX3WbQftQcgM7GBUUGYGAz+igZYbRRCAOWnOLOt613oVxRQUIcqIyWCd74y/
	pHU9UTF/HRObXopaivdTpERHCZK0jx0xxNrCyWGni6pQUcpL31/NNgBVlmYxtA3I7W1Z
	X0qWLVuDvyJzC9pD0cwEu6+1O6z94w7BOqno7qLCER6+i8qsyCkITk7Ns57x64fofVUF
	zS6OE7CaNU+hEMTw/cwQozOWeTi0khvxesWsjB07Afm7VqW2dmWY4eFZQZ0HwkzwMwp5
	FHsA==
MIME-Version: 1.0
X-Received: by 10.180.108.199 with SMTP id hm7mr67661716wib.5.1425579816377;
	Thu, 05 Mar 2015 10:23:36 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Thu, 5 Mar 2015 10:23:35 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Thu, 5 Mar 2015 10:23:35 -0800 (PST)
In-Reply-To: <20150305202245.6d521876@opensuse.site>
References: <20141207203457.04a30cc0@opensuse.site>
	<20150123213859.52a50809@opensuse.site>
	<20150305202245.6d521876@opensuse.site>
Date: Thu, 5 Mar 2015 19:23:35 +0100
Message-ID: <CAEaD8JOBb05fa8yB-S2Zrd0p3yw8GaK3JYFpj_xth8asMw8MeQ@mail.gmail.com>
Subject: Re: gnulib update policy
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8f3bae5d8de56105108eaa21
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::229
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
X-List-Received-Date: Thu, 05 Mar 2015 18:23:40 -0000

--e89a8f3bae5d8de56105108eaa21
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thank you. Do you know how big the gnulib update would be?
=D0=92 Fri, 23 Jan 2015 21:38:59 +0300
Andrei Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> =D0=92 Sun, 7 Dec 2014 20:34:57 +0300
> Andrei Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > I have two pending patches for gnulib; each one is included upstream.
> > What is the policy in this case - update individual files, add patches
> > to be applied at autogen step or update from upstream (latter I'd
> > rather avoid at this stage)?
>
> ping?

I went ahead and committed both. They fix obvious bugs, they are self
contained and do not depend on anything else, they are upstream.

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--e89a8f3bae5d8de56105108eaa21
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Thank you. Do you know how big the gnulib update would be?</=
p>
<div class=3D"gmail_quot&lt;blockquote class=3D" style=3D"margin:0 0 0 .8ex=
;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Fri, 23 Jan 2015 21:38=
:59 +0300<br>
Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail=
.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; =D0=92 Sun, 7 Dec 2014 20:34:57 +0300<br>
&gt; Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt; I have two pending patches for gnulib; each one is included upstr=
eam.<br>
&gt; &gt; What is the policy in this case - update individual files, add pa=
tches<br>
&gt; &gt; to be applied at autogen step or update from upstream (latter I&#=
39;d<br>
&gt; &gt; rather avoid at this stage)?<br>
&gt;<br>
&gt; ping?<br>
<br>
I went ahead and committed both. They fix obvious bugs, they are self<br>
contained and do not depend on anything else, they are upstream.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div>

--e89a8f3bae5d8de56105108eaa21--

