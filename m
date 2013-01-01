Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TqAFj-0006Hn-Pv
	for mharc-grub-devel@gnu.org; Tue, 01 Jan 2013 17:24:07 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41768)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1TqAFg-0006HJ-QV
	for grub-devel@gnu.org; Tue, 01 Jan 2013 17:24:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1TqAFd-0004hj-I6
	for grub-devel@gnu.org; Tue, 01 Jan 2013 17:24:04 -0500
Received: from mail-vb0-f51.google.com ([209.85.212.51]:62868)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1TqAFd-0004hb-E0
	for grub-devel@gnu.org; Tue, 01 Jan 2013 17:24:01 -0500
Received: by mail-vb0-f51.google.com with SMTP id fq11so13443220vbb.24
	for <grub-devel@gnu.org>; Tue, 01 Jan 2013 14:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=P/uNvbxfu5soLOCyMc85GsYcdioXJrUAeFJxIvrhF80=;
	b=vzfykHo1JFnJiaxbtH6IlbX+w6kBt9yFPKD7O+6zzsDF17OVjF5JUMJHcAfDq93KLP
	UomUTLOFCmsv3SZxFFI8jACm/JNTBz+Azn3vTRjCCIA4GVl0EvjOvQ5VR2BL+p7lS0hH
	1/wOxbGm86PU4Aco26kiridjOOAL9/+RMgrsIrJnSTPk6XeBX5fhFjM2phVPb0NPal/B
	lzkqCeP6vmtj3ZfQugzL4A1GLROuD4w/K7Fs8pmK1yTkbbjoKbyvtzo0+9UCEFQjyw4q
	IGrvzuu4XWBot3NAkXU0WALzMaMw/uo07/3FCF4kTxtzQbFyIGA7j/9eWedfAcwbipTz
	brGQ==
MIME-Version: 1.0
Received: by 10.58.232.226 with SMTP id tr2mr70647103vec.48.1357079040734;
	Tue, 01 Jan 2013 14:24:00 -0800 (PST)
Received: by 10.58.207.14 with HTTP; Tue, 1 Jan 2013 14:24:00 -0800 (PST)
In-Reply-To: <20130102013738.0f1034cb@opensuse.site>
References: <20130101144204.GZ21216@riva.dynamic.greenend.org.uk>
	<20130102013738.0f1034cb@opensuse.site>
Date: Tue, 1 Jan 2013 17:24:00 -0500
Message-ID: <CAO_2OxWXhD48WucVBxJS7E8vhmNB25=0NjFX-L9aM5QiDmcJiw@mail.gmail.com>
Subject: Re: [PATCH] Removing nested functions, part one of lots
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e013a11a227b6a604d241966f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.212.51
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
X-List-Received-Date: Tue, 01 Jan 2013 22:24:06 -0000

--089e013a11a227b6a604d241966f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, Jan 1, 2013 at 4:37 PM, Andrey Borzenkov <arvidjaar@gmail.com>wrote=
:

> =D0=92 Tue, 1 Jan 2013 14:42:04 +0000
> Colin Watson <cjwatson@ubuntu.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> >
> >  * If a hook requires more than one local variable from its parent
> >    function, declare "struct <name-of-parent>_ctx" with the necessary
> >    variables, and convert both the hook and the parent to access the
> >    variables in question via that structure.
>
> Personally I find "ctx" part a bit confusing. It is not really execution
> context in usual sense, it is just collection of random variables. I
> would rather go with "struct <name-of-parent>_data" here.
>

It's acting as a closure.  That might be a more exact name.


>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e013a11a227b6a604d241966f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On Tue, Jan 1, 2013 at 4:37 PM, Andrey Borzenkov <span dir=
=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvid=
jaar@gmail.com</a>&gt;</span> wrote:<br><div class=3D"gmail_extra"><div cla=
ss=3D"gmail_quote">
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">=D0=92 Tue, 1 Jan 2013 14:42:04 +0000<br>
Colin Watson &lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div class=3D"im"><br>
&gt;<br>
&gt; =C2=A0* If a hook requires more than one local variable from its paren=
t<br>
&gt; =C2=A0 =C2=A0function, declare &quot;struct &lt;name-of-parent&gt;_ctx=
&quot; with the necessary<br>
&gt; =C2=A0 =C2=A0variables, and convert both the hook and the parent to ac=
cess the<br>
&gt; =C2=A0 =C2=A0variables in question via that structure.<br>
<br>
</div>Personally I find &quot;ctx&quot; part a bit confusing. It is not rea=
lly execution<br>
context in usual sense, it is just collection of random variables. I<br>
would rather go with &quot;struct &lt;name-of-parent&gt;_data&quot; here.<b=
r></blockquote><div><br></div><div style>It&#39;s acting as a closure. =C2=
=A0That might be a more exact name.</div><div>=C2=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">

<div class=3D"HOEnZb"><div class=3D"h5"><br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div></div>

--089e013a11a227b6a604d241966f--

