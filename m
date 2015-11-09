Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZvlAZ-0002Tq-VX
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 07:03:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58168)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZvlAV-0002Lp-UY
	for grub-devel@gnu.org; Mon, 09 Nov 2015 07:03:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZvlAU-0007uq-Lk
	for grub-devel@gnu.org; Mon, 09 Nov 2015 07:03:27 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34021)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZvlAU-0007um-G0
	for grub-devel@gnu.org; Mon, 09 Nov 2015 07:03:26 -0500
Received: by wmnn186 with SMTP id n186so99370087wmn.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 04:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=9NWBkA3XWbDkF7XG+kn+OuBN0Ofo4tJ/+GqA/loK6lo=;
	b=nFHgqakInQHQ65h/SZB7la+jl4R4lizmheNJZQJdZ2CYtQcK16hRJkLLb471ck3BAy
	yYdWaf8qmb5tywIaVdrSiAIc8mZpnge3lcasmwM3iGt2E261vqVMh2u9GbzJzwiOpqes
	jQegmueZTDQChCry7mMbkdLH4iRsw3uSG/EAugW6gqms0tZnkRwo2B3Qi9SV5HttuOh7
	EyX66LXE7Vk5AWdVFurGGQ0xTGyec+HgpLo2/Hn2Oqqr3kL81fztOZJvM5j3x870it02
	RTmQwudjrr95DkQb7ZWW1Wfw1je6BQS4M8n/SOZ/6L9hpWraxQ7aPC4/kUPh9UFlfV3q
	ae+g==
MIME-Version: 1.0
X-Received: by 10.28.134.134 with SMTP id i128mr26939944wmd.50.1447070605927; 
	Mon, 09 Nov 2015 04:03:25 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 04:03:25 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 04:03:25 -0800 (PST)
In-Reply-To: <CABaM_XtSc99NDU=nyxGXgvO5Ff5rCdm5_oPMOhvK5afh+ohSQA@mail.gmail.com>
References: <1447032789-17670-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56407989.50903@gmail.com>
	<CABaM_XtSc99NDU=nyxGXgvO5Ff5rCdm5_oPMOhvK5afh+ohSQA@mail.gmail.com>
Date: Mon, 9 Nov 2015 13:03:25 +0100
Message-ID: <CAEaD8JM6wAb9fE2Uwmkg3mC2Mn-QCwZiiBa6KYCpLQYdm+VWSQ@mail.gmail.com>
Subject: Re: [PATCH] ofdisk: allocate space for vscsi table
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114974206e6a0f05241a615c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Mon, 09 Nov 2015 12:03:29 -0000

--001a114974206e6a0f05241a615c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 9 nov. 2015 1:00 PM, "Paulo Flabiano Smorigo" <pfsmorigo@gmail.com> a
=C3=A9crit :
>
> On Mon, Nov 9, 2015 at 8:46 AM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o
> <phcoder@gmail.com> wrote:
> > On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:
> >> +      /* 64 entries should be enough */
> >> +      table_size =3D sizeof (grub_uint64_t) * 64;
> > Can we do something better than assuming a particular upper limit? You
> > don't even pass this limit to the function in any way. You basically ge=
t
> > a buffer overflow. Should we perhaps pass the limit in nentries? Or do
> > something similar?
>
> For sas there is an input attribute called max that I use as an upper
> limit. AFAIK, vscsi method doesn't have it. nentries is a output
> attribute.
>
> I'll investigate it.
>
Can't we just properly free returned memory? Or perhaps even just tolerate
the leak and only ensure that it happens only once per controller per GRUB
run?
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

--001a114974206e6a0f05241a615c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A09 nov. 2015 1:00 PM, &quot;Paulo Flabiano Smorigo&quot; &lt;<a href=
=3D"mailto:pfsmorigo@gmail.com">pfsmorigo@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br>
&gt;<br>
&gt; On Mon, Nov 9, 2015 at 8:46 AM, Vladimir &#39;=CF=86-coder/phcoder&#39=
; Serbinenko<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt; On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 /* 64 entries should be enough */<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 table_size =3D sizeof (grub_uint64_t) *=
 64;<br>
&gt; &gt; Can we do something better than assuming a particular upper limit=
? You<br>
&gt; &gt; don&#39;t even pass this limit to the function in any way. You ba=
sically get<br>
&gt; &gt; a buffer overflow. Should we perhaps pass the limit in nentries? =
Or do<br>
&gt; &gt; something similar?<br>
&gt;<br>
&gt; For sas there is an input attribute called max that I use as an upper<=
br>
&gt; limit. AFAIK, vscsi method doesn&#39;t have it. nentries is a output<b=
r>
&gt; attribute.<br>
&gt;<br>
&gt; I&#39;ll investigate it.<br>
&gt;<br>
Can&#39;t we just properly free returned memory? Or perhaps even just toler=
ate the leak and only ensure that it happens only once per controller per G=
RUB run?<br>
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

--001a114974206e6a0f05241a615c--

