Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztwjz-0005EB-8q
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 07:00:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztwjw-0005Db-RR
	for grub-devel@gnu.org; Wed, 04 Nov 2015 07:00:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztwjv-0004et-JL
	for grub-devel@gnu.org; Wed, 04 Nov 2015 07:00:32 -0500
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:35651)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztwjv-0004eV-E0
	for grub-devel@gnu.org; Wed, 04 Nov 2015 07:00:31 -0500
Received: by wicll6 with SMTP id ll6so88315620wic.0
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 04:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=OLBuH6NFw75cXIOGhQk8SXuOm01vUDPZ8/EMhfdFwso=;
	b=tMiAjYbF6VlyK+00NI9qoV5jKwaGWdPmp/PJSYWzZ6zK816ZvFMT8ysy9+GT3vMNzX
	zZTdOwINM2IElr4TEzt1wRyB4//txCrY1ZSxIUkAVuMbf2tWs0uEsj5vQDOBWglVjboR
	69/oZ4GeSJkSFGz3Sn+EnhHpQKJGpPyMPtB/S4V79pchfxkBoK31fptIYS4S3E7Wnjhx
	eWoX0siUx+gxObGp9uMqGyCTBhqRWiBDXOHmjWMd8qwHSbWpF31ip2dNTEtSWSYlpUXK
	9Xl1qv3539G1Tcz7DgZ9OMEYf8c7jOZbnBvPV4QX45U8qCUST5l+iElbokyK22bpqSAS
	sS8A==
MIME-Version: 1.0
X-Received: by 10.194.204.202 with SMTP id la10mr1357045wjc.81.1446638430854; 
	Wed, 04 Nov 2015 04:00:30 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 04:00:26 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 04:00:26 -0800 (PST)
In-Reply-To: <23605156.RTsPClSAyz@melech-hp>
References: <16954915.kKtRLGMXJZ@melech-hp> <1467654.OnXeFgi1KE@melech-hp>
	<CAA91j0UX2zYTfikhza618Jtbk=We7_xXP0OMSrJSFeJUHqK1yQ@mail.gmail.com>
	<23605156.RTsPClSAyz@melech-hp>
Date: Wed, 4 Nov 2015 13:00:26 +0100
Message-ID: <CAEaD8JPj7ZFaLLga+ppfPJp9=Du4izvxcCL3Bzrg51DVyU6Gzg@mail.gmail.com>
Subject: Re: Kernel panics (in QEMU) when booting with GRUB2 + OVMF + QEMU.
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b873dd2ca278e0523b5c123
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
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
X-List-Received-Date: Wed, 04 Nov 2015 12:00:33 -0000

--047d7b873dd2ca278e0523b5c123
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 17 ao=C3=BBt 2015 5:26 PM, "Mark Lee" <mark@markelee.com> a =C3=A9crit :
>
> On Monday, August 17, 2015 05:22:43 PM Andrei Borzenkov wrote:
> > Error itself simply says that kernel cannot find root fs. It does not
> > say anything about why it happened.
> Yes. It boots on hardware (dd if=3Dtest.img of=3D<usb device>). Just  not=
 on
qemu
> + ovmf.
>
> > >               Find pictures of the qemu OVMF error :
> > >
https://drive.google.com/file/d/0Bx2cO4TT8XjeMTNLTHJRZzhiSHM/view?usp=3Dsha=
r
> > > ing
> > You have incorrect kernel command line. It should be root=3D/dev/sda3
> > not root/dev/sda3.
> >
> I apologize. I've fixed it. Find the errors at :
>
https://drive.google.com/file/d/0Bx2cO4TT8XjeTnY4a0luclpNUVk/view?usp=3Dsha=
ring
>
https://drive.google.com/file/d/0Bx2cO4TT8XjeRzFVRGZ1NF9ZZW8/view?usp=3Dsha=
ring
>
We need longer log to see what happened. I suggest capturing it on serial
port (after adding relevant kernel parameters). My bet is on your initrd
missing drivers for qemu disk
> Regards,
> Mark
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b873dd2ca278e0523b5c123
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A017 ao=C3=BBt 2015 5:26 PM, &quot;Mark Lee&quot; &lt;<a href=3D"mail=
to:mark@markelee.com">mark@markelee.com</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; On Monday, August 17, 2015 05:22:43 PM Andrei Borzenkov wrote:<br>
&gt; &gt; Error itself simply says that kernel cannot find root fs. It does=
 not<br>
&gt; &gt; say anything about why it happened.<br>
&gt; Yes. It boots on hardware (dd if=3Dtest.img of=3D&lt;usb device&gt;). =
Just=C2=A0 not on qemu<br>
&gt; + ovmf.<br>
&gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Find p=
ictures of the qemu OVMF error :<br>
&gt; &gt; &gt; <a href=3D"https://drive.google.com/file/d/0Bx2cO4TT8XjeMTNL=
THJRZzhiSHM/view?usp=3Dshar">https://drive.google.com/file/d/0Bx2cO4TT8XjeM=
TNLTHJRZzhiSHM/view?usp=3Dshar</a><br>
&gt; &gt; &gt; ing<br>
&gt; &gt; You have incorrect kernel command line. It should be root=3D/dev/=
sda3<br>
&gt; &gt; not root/dev/sda3.<br>
&gt; &gt;<br>
&gt; I apologize. I&#39;ve fixed it. Find the errors at :<br>
&gt; <a href=3D"https://drive.google.com/file/d/0Bx2cO4TT8XjeTnY4a0luclpNUV=
k/view?usp=3Dsharing">https://drive.google.com/file/d/0Bx2cO4TT8XjeTnY4a0lu=
clpNUVk/view?usp=3Dsharing</a><br>
&gt; <a href=3D"https://drive.google.com/file/d/0Bx2cO4TT8XjeRzFVRGZ1NF9ZZW=
8/view?usp=3Dsharing">https://drive.google.com/file/d/0Bx2cO4TT8XjeRzFVRGZ1=
NF9ZZW8/view?usp=3Dsharing</a><br>
&gt;<br>
We need longer log to see what happened. I suggest capturing it on serial p=
ort (after adding relevant kernel parameters). My bet is on your initrd mis=
sing drivers for qemu disk<br>
&gt; Regards,<br>
&gt; Mark<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--047d7b873dd2ca278e0523b5c123--

