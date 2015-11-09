Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZvpdM-0001yt-QN
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 11:49:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51615)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZvpdI-0001vK-74
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:49:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZvpdG-0002cF-UH
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:49:28 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:34874)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZvpdG-0002bZ-Lw
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:49:26 -0500
Received: by wmdw130 with SMTP id w130so37503756wmd.0
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 08:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=YkpTI7WuDOOz2fp8XOYAK+Y8GOVZ+9P2vjeLaYEE8I8=;
	b=oT2jQ2O6SYET2J6fghx37lJlRPgyK1qOs5o007tqf96gN+N/QiYAcVJweJwJltlPjm
	KBdV6Ch7Tv3cdBssowpyd6groapTlchp+p27zkF/ZwoI7QpCc3zeUIC8CDUQikWfyZjH
	jhZDKI/V3LVYD6qlVA8ykxASqtO9GjsfkepOncD3u46/i3HTZ1i0YlqVJItws73eyHxL
	/zYsnQiMnZfErsJeA9hk8O18dTZz/jsCX2TBBJ7D56G6Yc6mq4txNFX5ebQD7me+mz1T
	mqHLo4yMg8/F1bgXbIN2UEyGgyyid8gxGCxErRaNpMCDbVhHWg+90srYMjQ9n/mCM/30
	om1g==
MIME-Version: 1.0
X-Received: by 10.28.23.206 with SMTP id 197mr28567908wmx.88.1447087764319;
	Mon, 09 Nov 2015 08:49:24 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 08:49:23 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 08:49:23 -0800 (PST)
In-Reply-To: <CABaM_Xs4g4tbCPFFK8fJGT=6+z+wEy6o9KmpEwEXyxzSrUL53w@mail.gmail.com>
References: <1447032789-17670-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56407989.50903@gmail.com>
	<CABaM_XtSc99NDU=nyxGXgvO5Ff5rCdm5_oPMOhvK5afh+ohSQA@mail.gmail.com>
	<CAEaD8JM6wAb9fE2Uwmkg3mC2Mn-QCwZiiBa6KYCpLQYdm+VWSQ@mail.gmail.com>
	<CABaM_Xs4g4tbCPFFK8fJGT=6+z+wEy6o9KmpEwEXyxzSrUL53w@mail.gmail.com>
Date: Mon, 9 Nov 2015 17:49:23 +0100
Message-ID: <CAEaD8JPLYMNrAfVR_OCrgY45JPFutsmzfDusCmAOqAqhnqVfrA@mail.gmail.com>
Subject: Re: [PATCH] ofdisk: allocate space for vscsi table
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146e12426b1d505241e6050
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Mon, 09 Nov 2015 16:49:29 -0000

--001a1146e12426b1d505241e6050
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 9 nov. 2015 5:34 PM, "Paulo Flabiano Smorigo" <pfsmorigo@gmail.com> a
=C3=A9crit :
>
> On Mon, Nov 9, 2015 at 10:03 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > Le 9 nov. 2015 1:00 PM, "Paulo Flabiano Smorigo" <pfsmorigo@gmail.com> =
a
> > =C3=A9crit :
> >>
> >> On Mon, Nov 9, 2015 at 8:46 AM, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
> >> <phcoder@gmail.com> wrote:
> >> > On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:
> >> >> +      /* 64 entries should be enough */
> >> >> +      table_size =3D sizeof (grub_uint64_t) * 64;
> >> > Can we do something better than assuming a particular upper limit?
You
> >> > don't even pass this limit to the function in any way. You basically
get
> >> > a buffer overflow. Should we perhaps pass the limit in nentries? Or
do
> >> > something similar?
> >>
> >> For sas there is an input attribute called max that I use as an upper
> >> limit. AFAIK, vscsi method doesn't have it. nentries is a output
> >> attribute.
> >>
> >> I'll investigate it.
> >>
> > Can't we just properly free returned memory? Or perhaps even just
tolerate
> > the leak and only ensure that it happens only once per controller per
GRUB
> > run?
>
> Talked to the Open firmware team and we don't need to allocate the
> space. The vscsi implementation takes care of all of the memory
> management. The result of the call stays in a reserved memory and is
> never freed.
>
> For vscsi-report-luns method there are no input values.
>
> So, this patch isn't necessary. Should I put this info as a comment in
the code?
>
Sure, add this as a comment
> >> >
> >> >
> >> > _______________________________________________
> >> > Grub-devel mailing list
> >> > Grub-devel@gnu.org
> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a1146e12426b1d505241e6050
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A09 nov. 2015 5:34 PM, &quot;Paulo Flabiano Smorigo&quot; &lt;<a href=
=3D"mailto:pfsmorigo@gmail.com">pfsmorigo@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br>
&gt;<br>
&gt; On Mon, Nov 9, 2015 at 10:03 AM, Vladimir &#39;phcoder&#39; Serbinenko=
<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt;<br>
&gt; &gt; Le 9 nov. 2015 1:00 PM, &quot;Paulo Flabiano Smorigo&quot; &lt;<a=
 href=3D"mailto:pfsmorigo@gmail.com">pfsmorigo@gmail.com</a>&gt; a<br>
&gt; &gt; =C3=A9crit :<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On Mon, Nov 9, 2015 at 8:46 AM, Vladimir &#39;=CF=86-coder/ph=
coder&#39; Serbinenko<br>
&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt; wrote:<br>
&gt; &gt;&gt; &gt; On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:<br>
&gt; &gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 /* 64 entries should be enough=
 */<br>
&gt; &gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 table_size =3D sizeof (grub_ui=
nt64_t) * 64;<br>
&gt; &gt;&gt; &gt; Can we do something better than assuming a particular up=
per limit? You<br>
&gt; &gt;&gt; &gt; don&#39;t even pass this limit to the function in any wa=
y. You basically get<br>
&gt; &gt;&gt; &gt; a buffer overflow. Should we perhaps pass the limit in n=
entries? Or do<br>
&gt; &gt;&gt; &gt; something similar?<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; For sas there is an input attribute called max that I use as =
an upper<br>
&gt; &gt;&gt; limit. AFAIK, vscsi method doesn&#39;t have it. nentries is a=
 output<br>
&gt; &gt;&gt; attribute.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; I&#39;ll investigate it.<br>
&gt; &gt;&gt;<br>
&gt; &gt; Can&#39;t we just properly free returned memory? Or perhaps even =
just tolerate<br>
&gt; &gt; the leak and only ensure that it happens only once per controller=
 per GRUB<br>
&gt; &gt; run?<br>
&gt;<br>
&gt; Talked to the Open firmware team and we don&#39;t need to allocate the=
<br>
&gt; space. The vscsi implementation takes care of all of the memory<br>
&gt; management. The result of the call stays in a reserved memory and is<b=
r>
&gt; never freed.<br>
&gt;<br>
&gt; For vscsi-report-luns method there are no input values.<br>
&gt;<br>
&gt; So, this patch isn&#39;t necessary. Should I put this info as a commen=
t in the code?<br>
&gt;<br>
Sure, add this as a comment<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; _______________________________________________<br>
&gt; &gt;&gt; &gt; Grub-devel mailing list<br>
&gt; &gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org=
</a><br>
&gt; &gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-d=
evel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; _______________________________________________<br>
&gt; &gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><=
br>
&gt; &gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
>https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">htt=
ps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a1146e12426b1d505241e6050--

