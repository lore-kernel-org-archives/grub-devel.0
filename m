Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeSpg-0003OG-Nv
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 14:34:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeSpe-0003Nq-5I
	for grub-devel@gnu.org; Fri, 11 Mar 2016 14:34:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeSpd-0007Kf-2G
	for grub-devel@gnu.org; Fri, 11 Mar 2016 14:34:42 -0500
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:34667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeSpc-0007Ka-OC
	for grub-devel@gnu.org; Fri, 11 Mar 2016 14:34:40 -0500
Received: by mail-wm0-x22a.google.com with SMTP id p65so30539695wmp.1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 11:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=iXA6upLJVxPV7mSudFn5/BEV3yJ1LUzpKNmv9jcojVo=;
	b=s3KL1SaqZ5L/xqFxi9S7uqG9TZURNbe4AXhZi1VuBpBMbZuIrqLrsbStIW1r+3t8BI
	2q83sHxC/v8SdMNg6bnShbGtkCV0Mh1+F/NgH1WwqqjPPi2sJhVKMqK+QNfTvtkvgG1g
	a/ptGBSkWNbJJjYPantvlfYLhoSMqxu/vV17FpHK/9QcRuONjsUkYYc4qTYpY74Kvgs8
	iemqfC8I2H7Ku5rsLO8LsVS2c+l9lYI94/s0o6WNHNiV6+aczZLphchxdCCJ3kdLZj1j
	+7YKnfqOcitpOxpi6xKZDVml22HpCUGeOz63qXN0jnlJDfrt1bZMBrlKebzEapDXXNfZ
	+m9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=iXA6upLJVxPV7mSudFn5/BEV3yJ1LUzpKNmv9jcojVo=;
	b=joJjDuBlcy1/OQ8bc4af+GyAdneRSeeAPBeZ06V3KFwaJ9NCZ0cz+mWx+kLMoE8FYW
	v8/CTcYWwKqCjNZomCES0jbL2DziF/mLWjmvpTq6RXNGx5r4yRFgF27cMxbWAoRz9meh
	U5BEJCwRfkwsdjeeZv+K977JH0ahxWlt5S9j5IQhI7awxtKLmkGo10AGtc1mZ8j1YT5D
	kd5KjyXSSedGqpKxhAza16yY6qSlQ376CkcfTDH2O5rU2jN1Aw59k+QEvpPf8swVoIRu
	aW3qtWDSgvLf00Gipu7gC6UJmGompwhTeKi/en1RCytmYI7ur7t/nCLCJsGYCxQ5dq3h
	MZhA==
X-Gm-Message-State: AD7BkJI4FS7IKA8K1RW1DZVzzq1p1S6mffTFto2VrQda2+uar07mO3U151ecOh4KorI4haTtN3gIVQY2Ao33/A==
X-Received: by 10.28.177.132 with SMTP id a126mr4458892wmf.86.1457724880063;
	Fri, 11 Mar 2016 11:34:40 -0800 (PST)
MIME-Version: 1.0
References: <1457713715-31708-1-git-send-email-jbacik@fb.com>
	<CAEaD8JN_vuGx6oz8+5Mch-GvXw4tTPYTU2zz9mhdZ1CZhnQ5Dw@mail.gmail.com>
	<56E30AD0.80702@fb.com>
In-Reply-To: <56E30AD0.80702@fb.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Mar 2016 19:34:30 +0000
Message-ID: <CAEaD8JOncu5WPNgCxOqAQ0zjcUpYMy8Y5nfjos65V3DfBJRJjw@mail.gmail.com>
Subject: Re: [PATCH 1/3] push/pop errno in initrd read file path
To: Josef Bacik <jbacik@fb.com>, The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114534c6a8126e052dcb05eb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
Cc: kernel-team@fb.com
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
X-List-Received-Date: Fri, 11 Mar 2016 19:34:43 -0000

--001a114534c6a8126e052dcb05eb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le ven. 11 mars 2016 19:13, Josef Bacik <jbacik@fb.com> a =C3=A9crit :

> On 03/11/2016 12:23 PM, Vladimir 'phcoder' Serbinenko wrote:
> >
> >
> > On Friday, March 11, 2016, Josef Bacik <jbacik@fb.com
> > <mailto:jbacik@fb.com>> wrote:
> >
> >     If you try to load an initrd from http and it errors out we will
> >     free the initrd
> >     context but continue on because net_tcp_socket_close() will reset
> >     the grub_errno
> >     as will grub_initrd_close().  So we'll lose the errno and return
> >     GRUB_ERR_NONE
> >     instead of the original error.  Add push/pulls to the appropriate
> >     places so we
> >     don't lose our errno.  Thanks,
> >
> > Close functions shouldn't do this. Can you fix them instead? Also pleas=
e
> > add [2.02] to the subjectwhen appropriate, like in this case.
> >
>
> So do we not want close functions to do grub_error() at all?  Seems like
> there may be some cases where we want to know there was an error closing
> a tcp socket or the initrd?  Maybe not, just want to make sure before I
> go make these two functions void.

How can a failure occur in close routines? What can we do with the failure
anyway?

> Thanks,
>
> Josef
>
>

--001a114534c6a8126e052dcb05eb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 11 mars 2016 19=
:13, Josef Bacik &lt;<a href=3D"mailto:jbacik@fb.com">jbacik@fb.com</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 03/11/2016 =
12:23 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt;<br>
&gt; On Friday, March 11, 2016, Josef Bacik &lt;<a href=3D"mailto:jbacik@fb=
.com" target=3D"_blank">jbacik@fb.com</a><br>
&gt; &lt;mailto:<a href=3D"mailto:jbacik@fb.com" target=3D"_blank">jbacik@f=
b.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0If you try to load an initrd from http and it error=
s out we will<br>
&gt;=C2=A0 =C2=A0 =C2=A0free the initrd<br>
&gt;=C2=A0 =C2=A0 =C2=A0context but continue on because net_tcp_socket_clos=
e() will reset<br>
&gt;=C2=A0 =C2=A0 =C2=A0the grub_errno<br>
&gt;=C2=A0 =C2=A0 =C2=A0as will grub_initrd_close().=C2=A0 So we&#39;ll los=
e the errno and return<br>
&gt;=C2=A0 =C2=A0 =C2=A0GRUB_ERR_NONE<br>
&gt;=C2=A0 =C2=A0 =C2=A0instead of the original error.=C2=A0 Add push/pulls=
 to the appropriate<br>
&gt;=C2=A0 =C2=A0 =C2=A0places so we<br>
&gt;=C2=A0 =C2=A0 =C2=A0don&#39;t lose our errno.=C2=A0 Thanks,<br>
&gt;<br>
&gt; Close functions shouldn&#39;t do this. Can you fix them instead? Also =
please<br>
&gt; add [2.02] to the subjectwhen appropriate, like in this case.<br>
&gt;<br>
<br>
So do we not want close functions to do grub_error() at all?=C2=A0 Seems li=
ke<br>
there may be some cases where we want to know there was an error closing<br=
>
a tcp socket or the initrd?=C2=A0 Maybe not, just want to make sure before =
I<br>
go make these two functions void.=C2=A0 </blockquote></div><div>How can a f=
ailure occur in close routines? What can we do with the failure anyway?</di=
v><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Thanks,<br>
<br>
Josef<br>
<br>
</blockquote></div>

--001a114534c6a8126e052dcb05eb--

