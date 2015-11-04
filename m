Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtwGB-0003RR-Ee
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 06:29:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwG8-0003RL-UM
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:29:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwG7-0004H2-Uw
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:29:44 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:36806)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwG7-0004Gy-OS
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:29:43 -0500
Received: by wmec75 with SMTP id c75so110459230wme.1
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 03:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EzzSs78lTxGlsDUTW2qVALHCTv9pQuXDKAqrwjTtf2E=;
	b=ZqTeH6pfuF7ma3qUkWw47gEmNlBAynQAVZzENh6QqkXmhzpOSCSZoLyRwdJJam6hQz
	KVFf/1doYk8jtwLbUwUezkGzH2/3GqDUtcMK4VQPtUQ7sakoqR5RhGH/FHybVN3Lda6K
	xULh6VY/TUcF0dfOLyvq1vKGgaloEdnhNhjxPWgTIle40u9ZNd9lSb61SX5xJlw3/Iho
	9wQapSA12t/YRPERSUDL6VJRx0t2X6utR+/MYqYhGgJMUl4f5nD3WuLolG1Lcyv3affX
	NKMiZHFbLI1U6bfmvTXXLIM6m3ul3wBRcIwoega98RPXX4nJ4YOOsOA17iC5UmTco8XS
	y9Jg==
MIME-Version: 1.0
X-Received: by 10.28.8.205 with SMTP id 196mr26832622wmi.50.1446636583050;
	Wed, 04 Nov 2015 03:29:43 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:29:43 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:29:43 -0800 (PST)
In-Reply-To: <5639EB62.9050703@gmail.com>
References: <56346783.20504@gmail.com>
	<CAEaD8JOhE+zs4sgmfGnVxC3DBG5GmxW2mCn5C2=Wg+NFxtc+yQ@mail.gmail.com>
	<5639EB62.9050703@gmail.com>
Date: Wed, 4 Nov 2015 12:29:43 +0100
Message-ID: <CAEaD8JOR-Nkx4UkN+JEYqDSfgWOk15=tNaaz4Aw=PEUfS6RkKQ@mail.gmail.com>
Subject: Re: modules size in mkimage
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11443a7ea6e5720523b5538c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Wed, 04 Nov 2015 11:29:46 -0000

--001a11443a7ea6e5720523b5538c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 4 nov. 2015 12:26 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :
>
> 04.11.2015 14:21, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
>> Le 31 oct. 2015 8:02 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> a
=C3=A9crit :
>>>
>>>
>>> mkimage sets module size to aligned value; later it is used to actually
>>
>> process it which /may/ lead to inconsistency (as any comparison is
against
>> stored aligned size, not actual module size).
>>>
>>>
>> Which inconsistency do you have in mind?
>
>
>   if (size < e->e_shoff + e->e_shentsize * e->e_shnum)
>     {
>       grub_error (GRUB_ERR_BAD_OS, "ELF sections outside core");
>
This is just to avoid accessing unallocated data. In this case the memory
is allocated. So it's a minor issue. I'm more concerned with some module
iterator breaking
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11443a7ea6e5720523b5538c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A04 nov. 2015 12:26 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"m=
ailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<=
br>
&gt;<br>
&gt; 04.11.2015 14:21, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt;&gt; Le 31 oct. 2015 8:02 AM, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit :<=
br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; mkimage sets module size to aligned value; later it is used to=
 actually<br>
&gt;&gt;<br>
&gt;&gt; process it which /may/ lead to inconsistency (as any comparison is=
 against<br>
&gt;&gt; stored aligned size, not actual module size).<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt; Which inconsistency do you have in mind?<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 if (size &lt; e-&gt;e_shoff + e-&gt;e_shentsize * e-&gt;e_shnum=
)<br>
&gt; =C2=A0 =C2=A0 {<br>
&gt; =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_OS, &quot;ELF sections o=
utside core&quot;);<br>
&gt;<br>
This is just to avoid accessing unallocated data. In this case the memory i=
s allocated. So it&#39;s a minor issue. I&#39;m more concerned with some mo=
dule iterator breaking<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11443a7ea6e5720523b5538c--

