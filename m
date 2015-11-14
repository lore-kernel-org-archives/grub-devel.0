Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zxm57-0006v2-SX
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2015 20:26:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50290)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZxbZh-00014d-E5
	for grub-devel@gnu.org; Sat, 14 Nov 2015 09:13:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZxbZg-0003FE-79
	for grub-devel@gnu.org; Sat, 14 Nov 2015 09:13:05 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:33939)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZxbZg-0003F8-0K
	for grub-devel@gnu.org; Sat, 14 Nov 2015 09:13:04 -0500
Received: by wmvv187 with SMTP id v187so118651141wmv.1
	for <grub-devel@gnu.org>; Sat, 14 Nov 2015 06:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=FJOH1sHMKLcoUISKJmAj5X/bLlwjU16c/NTO5piyEbQ=;
	b=DPjd9oVlFXT3s3U9jaAzx2CDGuDgs9sELpvauy+mzT65kGQgd+OFwG9k7q/kJutzk2
	fz/ChtqHqLzPg7XofMssK/ZifncBNIZ5iDhFybhgAWb4nPunXWGGYABROqmG0ZExklTj
	enkM6f0QtofXCI1sZbHaKY1DTqnCENHWfuhL0rr9J6xniDdpm9vS7WFnKP5f7H4W2dKM
	UX+MMrGw7nm1vHvny9bZZc1T2sbTM697AnCYNIuDEBb4p+LQ9SBSB0rMri80BoQ5R9QP
	ot1r24P45j6FFvkLUYy0C1p1vhQ3AMy0tpLtW9HVHJS4KmMxJ0/OLhs4EXq8P39hWIcw
	crmQ==
MIME-Version: 1.0
X-Received: by 10.194.6.226 with SMTP id e2mr8320964wja.109.1447510383289;
	Sat, 14 Nov 2015 06:13:03 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sat, 14 Nov 2015 06:13:02 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sat, 14 Nov 2015 06:13:02 -0800 (PST)
In-Reply-To: <D228DF3D-D4D9-4E5C-9372-AD6E963EE29B@fb.com>
References: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
	<CAA91j0ULpi0EknUBRnPNDm+wNTKoTgYyakJeA+MTjxc_q55_AQ@mail.gmail.com>
	<5645F3F9.7030405@fb.com>
	<CAEaD8JMFVVzGr+5AumEa-UcyKVY7+fPgONciZDoPnR9_xKww9w@mail.gmail.com>
	<56463B5E.7000600@fb.com> <5646A82F.3060503@gmail.com>
	<D228DF3D-D4D9-4E5C-9372-AD6E963EE29B@fb.com>
Date: Sat, 14 Nov 2015 15:13:02 +0100
Message-ID: <CAEaD8JNe-570O+5AecjA4pNzG5S+5avKFsDV=21YFvTtxe6dYg@mail.gmail.com>
Subject: Re: [PATCH] efinet: check for broken firmware
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Josef Bacik <jbacik@fb.com>
Content-Type: multipart/alternative; boundary=047d7b5d354e346b91052480c65c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22c
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>, kernel-team@fb.com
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
X-List-Received-Date: Sat, 14 Nov 2015 14:13:06 -0000

--047d7b5d354e346b91052480c65c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 14 nov. 2015 5:08 AM, "Josef Bacik" <jbacik@fb.com> a =C3=A9crit :

>

>

> > On Nov 13, 2015, at 10:19 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> >

> > 13.11.2015 22:34, Josef Bacik =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> >>> On 11/13/2015 09:38 AM, Vladimir 'phcoder' Serbinenko wrote:

> >>> Please try the patch currently used in Solaris flavour of GRUB. I
think

> >>> of upstreaming their mnp driver

> >>

> >> This driver doesn't work at all for me.  I may have done a bad job

> >> porting it, or the firmware is even crappier with MNP, either way it's

> >> completely unusable.  I'll fix up this patch and send it along.
Thanks,

> >

> > So that I understand. You have a system where a) there is MNP Binding
Protocol on network device and b) this does not work? Or your system does
not offer MNP Binding Protocol for device?

>

> There is a MNP binding and the driver does not work. It sets everything
up right but doesn't transmit or receive properly.

>

Are you sure that the driver itself works? Could you have introduced bugs
when adapting it?

> I figured out why my original approach wasn't working and why it works if
I don't switch to exclusive.  I can now switch to exclusive and have things
still working, just fixing up the patch now, I'll finish it on Monday and
send it out.  Thanks,

>

> Josef

--047d7b5d354e346b91052480c65c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p></p><p>Le=C2=A014 nov. 2015 5:08 AM, &quot;Josef Bacik&quot; &lt;<a href=
=3D"mailto:jbacik@fb.com">jbacik@fb.com</a>&gt; a =C3=A9crit=C2=A0:</p><p>&=
gt;</p><p>&gt;</p><p>&gt; &gt; On Nov 13, 2015, at 10:19 PM, Andrei Borzenk=
ov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; w=
rote:</p><p>&gt; &gt;</p><p>&gt; &gt; 13.11.2015 22:34, Josef Bacik =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:</p><p>&gt; &gt;&gt;&gt; On 11/13/2015 09:38 AM, V=
ladimir &#39;phcoder&#39; Serbinenko wrote:</p><p>&gt; &gt;&gt;&gt; Please =
try the patch currently used in Solaris flavour of GRUB. I think</p><p>&gt;=
 &gt;&gt;&gt; of upstreaming their mnp driver</p><p>&gt; &gt;&gt;</p><p>&gt=
; &gt;&gt; This driver doesn&#39;t work at all for me.=C2=A0 I may have don=
e a bad job</p><p>&gt; &gt;&gt; porting it, or the firmware is even crappie=
r with MNP, either way it&#39;s</p><p>&gt; &gt;&gt; completely unusable.=C2=
=A0 I&#39;ll fix up this patch and send it along.=C2=A0 Thanks,</p><p>&gt; =
&gt;</p><p>&gt; &gt; So that I understand. You have a system where a) there=
 is MNP Binding Protocol on network device and b) this does not work? Or yo=
ur system does not offer MNP Binding Protocol for device?</p><p>&gt;</p><p>=
&gt; There is a MNP binding and the driver does not work. It sets everythin=
g up right but doesn&#39;t transmit or receive properly.</p><p>&gt;</p><p>A=
re you sure that the driver itself works? Could you have introduced bugs wh=
en adapting it?</p><p>&gt; I figured out why my original approach wasn&#39;=
t working and why it works if I don&#39;t switch to exclusive.=C2=A0 I can =
now switch to exclusive and have things still working, just fixing up the p=
atch now, I&#39;ll finish it on Monday and send it out.=C2=A0 Thanks,</p><p=
>&gt;</p><p>&gt; Josef</p>

--047d7b5d354e346b91052480c65c--

