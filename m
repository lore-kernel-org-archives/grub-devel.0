Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zrtkj-0001vU-Of
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2015 16:24:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zrtkh-0001v3-Ep
	for grub-devel@gnu.org; Thu, 29 Oct 2015 16:24:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zrtkg-0004Tq-IT
	for grub-devel@gnu.org; Thu, 29 Oct 2015 16:24:51 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:35502)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zrtkg-0004Td-CF
	for grub-devel@gnu.org; Thu, 29 Oct 2015 16:24:50 -0400
Received: by wicll6 with SMTP id ll6so237764633wic.0
	for <grub-devel@gnu.org>; Thu, 29 Oct 2015 13:24:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=yqPqfMgsdqOTne9Uu7KTNtLFDeGKQQGiqstRRXkiAwY=;
	b=ODDZUTTQRoQTdisKrOhtV2ghJZOveNIKGqLYuY0RapXZXKCghpc+H5G6O5Lf4K/eWk
	GaLXBNMuexKbKiNNjeIL6j5o5IfTt3RT5IVyE3ehqaY5FVbtzVEn8NBQsrwSzLtItCyR
	PyprK1ZKCYQe0FL1WrwpPIeeymbLDup0KvuR3DiNHh/7L2NyKFPlACKEMP4u5A4WLtlB
	osB7bI8ZjT4tJ5bOrBcBcI3S1TSO2l75XmjYaMRk+h3mdcDdhuHEa2Vp+LFI8gcE/lci
	LYkIDQyxuHZsyE5Gu0AQPI2i+66ClXaJH2uBrUQ/xJ4b/wezKmryfNVOaSOZyId0GcnQ
	PCNQ==
MIME-Version: 1.0
X-Received: by 10.194.78.135 with SMTP id b7mr4293895wjx.67.1446150289690;
	Thu, 29 Oct 2015 13:24:49 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Thu, 29 Oct 2015 13:24:49 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Thu, 29 Oct 2015 13:24:49 -0700 (PDT)
In-Reply-To: <563278B9.80508@gmail.com>
References: <CACRch+Y1Y5gAkwAZ62m9qWp84cxfwd8Y_3zmrc-18u5NUDTzLg@mail.gmail.com>
	<20150728213024.21f27a1f@opensuse.site>
	<CACRch+bWm=pOqksEsDa2Cdi4G17M0iMJ_9kFuH-BhemWB00dpg@mail.gmail.com>
	<5632377A.9000909@gmail.com> <563278B9.80508@gmail.com>
Date: Thu, 29 Oct 2015 21:24:49 +0100
Message-ID: <CAEaD8JNMWzu5oy1rWZ==91=uQ2aRsQrj9CqhV7Vw4w6oork1sA@mail.gmail.com>
Subject: Re: Be File System identified as bfs
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bd916b64f14a60523441a11
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Thu, 29 Oct 2015 20:24:52 -0000

--047d7bd916b64f14a60523441a11
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29 Oct 2015 8:51 pm, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:
>
> 29.10.2015 18:12, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
>
>>
>>> As you can see, it thinks /dev/sda6 a 'bfs' partition, causing script
>>> 83haiku to fail.
>>>
>> 12      befs|befs_be) debug "$partition is a BeFS partition" ;;
>> Looks like this is a simple one-line change. befs|befs_be is a name used
>> by old driver which had to be removed
>>
>>
> It still needs to handle case when grub-probe or grub-mount are not
available and blkid returns befs. It is probably easier to map grub bfs to
befs in 50mounted-tests, this avoids confusion with Linux bfs.
>
>
Would work as well. In any case it seems that we agree that it's better to
fix it on os-prober side. Then it's up to their maintainers to decide which
way to go. I don't know their code will enough to have an opinion
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bd916b64f14a60523441a11
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 29 Oct 2015 8:51 pm, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto:=
arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; 29.10.2015 18:12, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;&gt; As you can see, it thinks /dev/sda6 a &#39;bfs&#39; partition,=
 causing script<br>
&gt;&gt;&gt; 83haiku to fail.<br>
&gt;&gt;&gt;<br>
&gt;&gt; 12=C2=A0 =C2=A0 =C2=A0 befs|befs_be) debug &quot;$partition is a B=
eFS partition&quot; ;;<br>
&gt;&gt; Looks like this is a simple one-line change. befs|befs_be is a nam=
e used<br>
&gt;&gt; by old driver which had to be removed<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt; It still needs to handle case when grub-probe or grub-mount are not av=
ailable and blkid returns befs. It is probably easier to map grub bfs to be=
fs in 50mounted-tests, this avoids confusion with Linux bfs.<br>
&gt;<br>
&gt;<br>
Would work as well. In any case it seems that we agree that it&#39;s better=
 to fix it on os-prober side. Then it&#39;s up to their maintainers to deci=
de which way to go. I don&#39;t know their code will enough to have an opin=
ion<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bd916b64f14a60523441a11--

