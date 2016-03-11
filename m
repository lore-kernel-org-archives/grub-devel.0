Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeV6g-0006K1-Th
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 17:00:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44849)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeV6e-0006Ir-2r
	for grub-devel@gnu.org; Fri, 11 Mar 2016 17:00:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeV6c-0005wm-P1
	for grub-devel@gnu.org; Fri, 11 Mar 2016 17:00:23 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:35581)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeV6c-0005wf-EW
	for grub-devel@gnu.org; Fri, 11 Mar 2016 17:00:22 -0500
Received: by mail-wm0-x234.google.com with SMTP id l68so36137799wml.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 14:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=5KfNrXq+aj7KyjELnvuzgDGv3lgWNrn00OpSJukLaqY=;
	b=tZgHG8TQTSIzaWB6H249LZi/+kbKhRhuE9zv8NTXXB8NXHabHsGs3TPu2ZuBcP06XZ
	dEH5b+DeAZenyizimBA5MniaPCSeFTcy4zaqUQbKC4DkTP1SAnupWFVJ9DZzoRuv6qSA
	DZ02jGq4YeqPdUwykMt3gNBZ/y9xtOdzIR9A+o9zWdaH51ZvWX5cJwX5+TersDWxjfEv
	UWbHpg8xoaStDfUhQGCAeJXCG2axvmt94uZNLkP7IzPuyF92VR4qIpuHFFgVzQJIpNVb
	RIJq9JRVw/J2LTcS7TBwFa1vqV3MvvxSRrmQy9uCX2sixWi3S5y9TzXnGhec9/LZVoW9
	6MNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=5KfNrXq+aj7KyjELnvuzgDGv3lgWNrn00OpSJukLaqY=;
	b=T2hZEk3Jse/fBkzOQ84QNE3RF02+b+xgifPxuQNpZq1TGjhHv8cJQFkOsl1JsTp9P4
	a/0gcXKZQtzOJrLcOOv3aAMt8sY5kv5L+wGdZ9cobqs/StzvLuS+REhCkI2inGXUQ+Iu
	elalSoM91EgZCUoFk21pWS37b5eAyo5EgqKzH+GE8Nx2Cl8ToWuSGSzUQ/hEZlu12J/Q
	TXDyBwBq/T+pQi98zWt5IUsN5yd862XswFV9Gf86gPPn9hWUJupDA8rvUxMrYO7fTDLX
	CQop3OJJRc2rB3ylnXqDlGwTgxvwe7O+Q9Yq3L3bfnyVicVfiOxRCYr77NmAN6VLPfmJ
	LRZQ==
X-Gm-Message-State: AD7BkJLSvLV02DujGC+6CdMXX1DxVcMwIy1w2Q2KH8SiBT4QuE8rRCNlP9wwnlG5tAZ+G1tIbY8Aby/bUN2yJg==
MIME-Version: 1.0
X-Received: by 10.28.177.132 with SMTP id a126mr4915907wmf.86.1457733621227;
	Fri, 11 Mar 2016 14:00:21 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 14:00:21 -0800 (PST)
In-Reply-To: <56E32BEB.5050002@fb.com>
References: <1457713715-31708-1-git-send-email-jbacik@fb.com>
	<CAEaD8JN_vuGx6oz8+5Mch-GvXw4tTPYTU2zz9mhdZ1CZhnQ5Dw@mail.gmail.com>
	<56E30AD0.80702@fb.com>
	<CAEaD8JOncu5WPNgCxOqAQ0zjcUpYMy8Y5nfjos65V3DfBJRJjw@mail.gmail.com>
	<56E32BEB.5050002@fb.com>
Date: Fri, 11 Mar 2016 23:00:21 +0100
Message-ID: <CAEaD8JP0Xmpc4Aj_fk4_+DW45ov2Vj6g5KQaoe+QHbNffTMatw@mail.gmail.com>
Subject: Re: [PATCH 1/3] push/pop errno in initrd read file path
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Josef Bacik <jbacik@fb.com>
Content-Type: multipart/alternative; boundary=001a114534c6aba71b052dcd0ef4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"kernel-team@fb.com" <kernel-team@fb.com>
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
X-List-Received-Date: Fri, 11 Mar 2016 22:00:25 -0000

--001a114534c6aba71b052dcd0ef4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Friday, March 11, 2016, Josef Bacik <jbacik@fb.com> wrote:

> On 03/11/2016 02:34 PM, Vladimir 'phcoder' Serbinenko wrote:
>
>>
>>
>> Le ven. 11 mars 2016 19:13, Josef Bacik <jbacik@fb.com
>> <mailto:jbacik@fb.com>> a =C3=A9crit :
>>
>>     On 03/11/2016 12:23 PM, Vladimir 'phcoder' Serbinenko wrote:
>>      >
>>      >
>>      > On Friday, March 11, 2016, Josef Bacik <jbacik@fb.com
>>     <mailto:jbacik@fb.com>
>>      > <mailto:jbacik@fb.com <mailto:jbacik@fb.com>>> wrote:
>>      >
>>      >     If you try to load an initrd from http and it errors out we
>> will
>>      >     free the initrd
>>      >     context but continue on because net_tcp_socket_close() will
>> reset
>>      >     the grub_errno
>>      >     as will grub_initrd_close().  So we'll lose the errno and
>> return
>>      >     GRUB_ERR_NONE
>>      >     instead of the original error.  Add push/pulls to the
>> appropriate
>>      >     places so we
>>      >     don't lose our errno.  Thanks,
>>      >
>>      > Close functions shouldn't do this. Can you fix them instead? Also
>>     please
>>      > add [2.02] to the subjectwhen appropriate, like in this case.
>>      >
>>
>>     So do we not want close functions to do grub_error() at all?  Seems
>> like
>>     there may be some cases where we want to know there was an error
>> closing
>>     a tcp socket or the initrd?  Maybe not, just want to make sure befor=
e
>> I
>>     go make these two functions void.
>>
>> How can a failure occur in close routines? What can we do with the
>> failure anyway?
>>
>
> So sending the FIN packet for the tcp close was failing for example.  I
> don't think we can do anything really, I just don't like doing a patch 4
> times, so I want to make sure turning these close functions into void's i=
s
> ok.  Thanks,
>
> I prefer void close functions.  Give it another day and if nobody objects
by then, then it's fine for everyone.

> Josef
>
>

--=20
Regards
Vladimir 'phcoder' Serbinenko

--001a114534c6aba71b052dcd0ef4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 11, 2016, Josef Bacik &lt;<a href=3D"mailto:jbacik=
@fb.com">jbacik@fb.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On =
03/11/2016 02:34 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
<br>
Le ven. 11 mars 2016 19:13, Josef Bacik &lt;<a>jbacik@fb.com</a><br>
&lt;mailto:<a>jbacik@fb.com</a>&gt;&gt; a =C3=A9crit :<br>
<br>
=C2=A0 =C2=A0 On 03/11/2016 12:23 PM, Vladimir &#39;phcoder&#39; Serbinenko=
 wrote:<br>
=C2=A0 =C2=A0 =C2=A0&gt;<br>
=C2=A0 =C2=A0 =C2=A0&gt;<br>
=C2=A0 =C2=A0 =C2=A0&gt; On Friday, March 11, 2016, Josef Bacik &lt;<a>jbac=
ik@fb.com</a><br>
=C2=A0 =C2=A0 &lt;mailto:<a>jbacik@fb.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0&gt; &lt;mailto:<a>jbacik@fb.com</a> &lt;mailto:<a>jbac=
ik@fb.com</a>&gt;&gt;&gt; wrote:<br>
=C2=A0 =C2=A0 =C2=A0&gt;<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0If you try to load an initrd fr=
om http and it errors out we will<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0free the initrd<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0context but continue on because=
 net_tcp_socket_close() will reset<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0the grub_errno<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0as will grub_initrd_close().=C2=
=A0 So we&#39;ll lose the errno and return<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0GRUB_ERR_NONE<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0instead of the original error.=
=C2=A0 Add push/pulls to the appropriate<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0places so we<br>
=C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0don&#39;t lose our errno.=C2=A0=
 Thanks,<br>
=C2=A0 =C2=A0 =C2=A0&gt;<br>
=C2=A0 =C2=A0 =C2=A0&gt; Close functions shouldn&#39;t do this. Can you fix=
 them instead? Also<br>
=C2=A0 =C2=A0 please<br>
=C2=A0 =C2=A0 =C2=A0&gt; add [2.02] to the subjectwhen appropriate, like in=
 this case.<br>
=C2=A0 =C2=A0 =C2=A0&gt;<br>
<br>
=C2=A0 =C2=A0 So do we not want close functions to do grub_error() at all?=
=C2=A0 Seems like<br>
=C2=A0 =C2=A0 there may be some cases where we want to know there was an er=
ror closing<br>
=C2=A0 =C2=A0 a tcp socket or the initrd?=C2=A0 Maybe not, just want to mak=
e sure before I<br>
=C2=A0 =C2=A0 go make these two functions void.<br>
<br>
How can a failure occur in close routines? What can we do with the<br>
failure anyway?<br>
</blockquote>
<br>
So sending the FIN packet for the tcp close was failing for example.=C2=A0 =
I don&#39;t think we can do anything really, I just don&#39;t like doing a =
patch 4 times, so I want to make sure turning these close functions into vo=
id&#39;s is ok.=C2=A0 Thanks,<br>
<br></blockquote><div>I prefer void close functions.=C2=A0 Give it another =
day and if nobody objects by then, then it&#39;s fine for everyone.</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">
Josef<br>
<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a114534c6aba71b052dcd0ef4--

