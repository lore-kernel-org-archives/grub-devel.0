Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afsjv-00016y-G5
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 13:26:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54060)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afsjr-00014z-GN
	for grub-devel@gnu.org; Tue, 15 Mar 2016 13:26:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afsjq-0000ms-1v
	for grub-devel@gnu.org; Tue, 15 Mar 2016 13:26:35 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:35199)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afsjp-0000mT-JT
	for grub-devel@gnu.org; Tue, 15 Mar 2016 13:26:33 -0400
Received: by mail-wm0-x22e.google.com with SMTP id l68so159688117wml.0
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 10:26:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=iWI0t4Pb4gGm3vN5EnljfReN2ifIMJcjTAcVkWlS3/8=;
	b=Mub9gq4CGUTvCO+J8rleKLCQ0ZvOeiY9cVon2UPGgSyR44T53a4vP4Q8krJDPF3Gjd
	XiqRLr9GmzETy9C3RRwGSC/nHz5UqUga/z1x4C6gMYTNt/09uL47nAruMO328+0024WI
	0oD8E9zy/Va794xutJQJwQP3B0LlNX8aeh2CSwfk4lASmc3d1M58T3u0C99fHyf35cz4
	tfohKkW4Zc6AkEZwWWKzyxfdrEz2TzUCeArIKVsL/rFAVCVqUKPyPnzWAmsA+O64E3Cq
	fmzssV4/6B6BhMQDKb1gxXEGxxL1oFXujQ5frZ67G6ol1L+MUv8l0B3Gf4uwxieDmN2/
	9OKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=iWI0t4Pb4gGm3vN5EnljfReN2ifIMJcjTAcVkWlS3/8=;
	b=gT2fYHeaS7OJfM/0qI1dG3Y0ndfuZXh3jTqemSkgA2CVOV2IarnCn4h42uYY2b8Q9D
	uC2kK5+VFKwB7JibBEBTdQz7xr3HeuciBVHySiV1Dq0tGC1JtMVANKkkdhS8LuGxyw6d
	0W6B4DjbsRh9yRAV1rOr3fKR16xPR7xZPLdyUUr6iqkihaf+u9JyX7GGq3qL+BLEow6P
	x51AMqlX2fwGooO20hrvnWc+R8HqhZ1UGxxelsVeNEcw3q2NK9mZGKgEVZJ5KE3Gjf8N
	qxfgpZlFmD+WgqrEiwPR0qWchkav4ZT2JWCojcPNSm7HDa4NMUtvjrKLTvRFy5SE2V3K
	XDAA==
X-Gm-Message-State: AD7BkJL0Km2KXfhIyQyl3QfnUvenW1nK0ru3IwsI5DwVUWOoUUnHQ1eSR7jKSdCv6szCsasH68ba9aEAhkkrOg==
X-Received: by 10.194.249.42 with SMTP id yr10mr31471941wjc.12.1458062792639; 
	Tue, 15 Mar 2016 10:26:32 -0700 (PDT)
MIME-Version: 1.0
References: <1457713715-31708-1-git-send-email-jbacik@fb.com>
	<CAEaD8JN_vuGx6oz8+5Mch-GvXw4tTPYTU2zz9mhdZ1CZhnQ5Dw@mail.gmail.com>
	<56E30AD0.80702@fb.com>
	<CAEaD8JOncu5WPNgCxOqAQ0zjcUpYMy8Y5nfjos65V3DfBJRJjw@mail.gmail.com>
	<56E32BEB.5050002@fb.com>
	<CAEaD8JP0Xmpc4Aj_fk4_+DW45ov2Vj6g5KQaoe+QHbNffTMatw@mail.gmail.com>
	<56E3BEC2.3040200@gmail.com>
In-Reply-To: <56E3BEC2.3040200@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 15 Mar 2016 17:26:22 +0000
Message-ID: <CAEaD8JOUdNVr6n6hRAobhHUmHAEb++55ux=2uUgg70T51QJG2Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] push/pop errno in initrd read file path
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Josef Bacik <jbacik@fb.com>
Content-Type: multipart/alternative; boundary=001a11c28706d0ccad052e19b229
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
Cc: "kernel-team@fb.com" <kernel-team@fb.com>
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
X-List-Received-Date: Tue, 15 Mar 2016 17:26:37 -0000

--001a11c28706d0ccad052e19b229
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Fri, Mar 11, 2016 =C3=A0 11:01 PM, Andrei Borzenkov <arvidjaar@gmail.com=
> a
=C3=A9crit :

> 12.03.2016 01:00, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > On Friday, March 11, 2016, Josef Bacik <jbacik@fb.com> wrote:
> >
> >> On 03/11/2016 02:34 PM, Vladimir 'phcoder' Serbinenko wrote:
> >>
> >>>
> >>>
> >>> Le ven. 11 mars 2016 19:13, Josef Bacik <jbacik@fb.com
> >>> <mailto:jbacik@fb.com>> a =C3=A9crit :
> >>>
> >>>     On 03/11/2016 12:23 PM, Vladimir 'phcoder' Serbinenko wrote:
> >>>      >
> >>>      >
> >>>      > On Friday, March 11, 2016, Josef Bacik <jbacik@fb.com
> >>>     <mailto:jbacik@fb.com>
> >>>      > <mailto:jbacik@fb.com <mailto:jbacik@fb.com>>> wrote:
> >>>      >
> >>>      >     If you try to load an initrd from http and it errors out w=
e
> >>> will
> >>>      >     free the initrd
> >>>      >     context but continue on because net_tcp_socket_close() wil=
l
> >>> reset
> >>>      >     the grub_errno
> >>>      >     as will grub_initrd_close().  So we'll lose the errno and
> >>> return
> >>>      >     GRUB_ERR_NONE
> >>>      >     instead of the original error.  Add push/pulls to the
> >>> appropriate
> >>>      >     places so we
> >>>      >     don't lose our errno.  Thanks,
> >>>      >
> >>>      > Close functions shouldn't do this. Can you fix them instead?
> Also
> >>>     please
> >>>      > add [2.02] to the subjectwhen appropriate, like in this case.
> >>>      >
> >>>
> >>>     So do we not want close functions to do grub_error() at all?  See=
ms
> >>> like
> >>>     there may be some cases where we want to know there was an error
> >>> closing
> >>>     a tcp socket or the initrd?  Maybe not, just want to make sure
> before
> >>> I
> >>>     go make these two functions void.
> >>>
> >>> How can a failure occur in close routines? What can we do with the
> >>> failure anyway?
> >>>
>
> It is not about problems in close routines themselves, but we call them
> to cleanup and lose errors that caused us to clean up.
>
> Yes, and if we don't put the logic to preserve errors in the close
functions, we'll have to repeat this code at every call site which is
error-prone and is code duplication.

> >>
> >> So sending the FIN packet for the tcp close was failing for example.  =
I
> >> don't think we can do anything really, I just don't like doing a patch=
 4
> >> times, so I want to make sure turning these close functions into void'=
s
> is
> >> ok.  Thanks,
> >>
> >> I prefer void close functions.  Give it another day and if nobody
> objects
> > by then, then it's fine for everyone.
> >
>
> May be I miss something obvious here - which close functions do you
> mean? grub_net_tcp_close() is void already, like is grub_initrd_close.
> So what exactly do you suggest to change?
>
I suggest to make them preserve grub_errno properly.

>
> The problem is that we lose error indication from upper level protocols
> or preceding code every time we close file or socket due to previous erro=
r.
>
Yes, and we need to change close routines, to preserve grub_errno

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c28706d0ccad052e19b229
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Fri, Mar 11, 2016 =C3=A0=C2=A011:01 PM, Andrei Borzenkov &lt;<a href=3D"=
mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">12.03.2016 01:00, Vladimir &#39;ph=
coder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On Friday, March 11, 2016, Josef Bacik &lt;<a href=3D"mailto:jbacik@fb=
.com" target=3D"_blank">jbacik@fb.com</a>&gt; wrote:<br>
&gt;<br>
&gt;&gt; On 03/11/2016 02:34 PM, Vladimir &#39;phcoder&#39; Serbinenko wrot=
e:<br>
&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Le ven. 11 mars 2016 19:13, Josef Bacik &lt;<a href=3D"mailto:=
jbacik@fb.com" target=3D"_blank">jbacik@fb.com</a><br>
&gt;&gt;&gt; &lt;mailto:<a href=3D"mailto:jbacik@fb.com" target=3D"_blank">=
jbacik@fb.com</a>&gt;&gt; a =C3=A9crit :<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0On 03/11/2016 12:23 PM, Vladimir &#39;phcod=
er&#39; Serbinenko wrote:<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt; On Friday, March 11, 2016, Josef Baci=
k &lt;<a href=3D"mailto:jbacik@fb.com" target=3D"_blank">jbacik@fb.com</a><=
br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:jbacik@fb.com"=
 target=3D"_blank">jbacik@fb.com</a>&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt; &lt;mailto:<a href=3D"mailto:jbacik@f=
b.com" target=3D"_blank">jbacik@fb.com</a> &lt;mailto:<a href=3D"mailto:jba=
cik@fb.com" target=3D"_blank">jbacik@fb.com</a>&gt;&gt;&gt; wrote:<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0If you try to load=
 an initrd from http and it errors out we<br>
&gt;&gt;&gt; will<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0free the initrd<br=
>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0context but contin=
ue on because net_tcp_socket_close() will<br>
&gt;&gt;&gt; reset<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0the grub_errno<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0as will grub_initr=
d_close().=C2=A0 So we&#39;ll lose the errno and<br>
&gt;&gt;&gt; return<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0GRUB_ERR_NONE<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0instead of the ori=
ginal error.=C2=A0 Add push/pulls to the<br>
&gt;&gt;&gt; appropriate<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0places so we<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0don&#39;t lose our=
 errno.=C2=A0 Thanks,<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt; Close functions shouldn&#39;t do this=
. Can you fix them instead? Also<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0please<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt; add [2.02] to the subjectwhen appropr=
iate, like in this case.<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0So do we not want close functions to do gru=
b_error() at all?=C2=A0 Seems<br>
&gt;&gt;&gt; like<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0there may be some cases where we want to kn=
ow there was an error<br>
&gt;&gt;&gt; closing<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0a tcp socket or the initrd?=C2=A0 Maybe not=
, just want to make sure before<br>
&gt;&gt;&gt; I<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0go make these two functions void.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; How can a failure occur in close routines? What can we do with=
 the<br>
&gt;&gt;&gt; failure anyway?<br>
&gt;&gt;&gt;<br>
<br>
It is not about problems in close routines themselves, but we call them<br>
to cleanup and lose errors that caused us to clean up.<br>
<br></blockquote><div>Yes, and if we don&#39;t put the logic to preserve er=
rors in the close functions, we&#39;ll have to repeat this code at every ca=
ll site which is error-prone and is code duplication.=C2=A0</div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">
&gt;&gt;<br>
&gt;&gt; So sending the FIN packet for the tcp close was failing for exampl=
e.=C2=A0 I<br>
&gt;&gt; don&#39;t think we can do anything really, I just don&#39;t like d=
oing a patch 4<br>
&gt;&gt; times, so I want to make sure turning these close functions into v=
oid&#39;s is<br>
&gt;&gt; ok.=C2=A0 Thanks,<br>
&gt;&gt;<br>
&gt;&gt; I prefer void close functions.=C2=A0 Give it another day and if no=
body objects<br>
&gt; by then, then it&#39;s fine for everyone.<br>
&gt;<br>
<br>
May be I miss something obvious here - which close functions do you<br>
mean? grub_net_tcp_close() is void already, like is grub_initrd_close.<br>
So what exactly do you suggest to change?<br></blockquote><div>I suggest to=
 make them preserve grub_errno properly.=C2=A0</div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">
<br>
The problem is that we lose error indication from upper level protocols<br>
or preceding code every time we close file or socket due to previous error.=
<br></blockquote><div>Yes, and we need to change close routines, to preserv=
e grub_errno=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a11c28706d0ccad052e19b229--

