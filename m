Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2CVh-00079u-MY
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 19:28:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2CVg-000787-36
	for grub-devel@gnu.org; Sun, 25 Oct 2009 19:28:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2CVb-00076P-Cf
	for grub-devel@gnu.org; Sun, 25 Oct 2009 19:28:27 -0400
Received: from [199.232.76.173] (port=57946 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2CVb-00076B-9e
	for grub-devel@gnu.org; Sun, 25 Oct 2009 19:28:23 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:48467)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1N2CVa-0002qA-RY
	for grub-devel@gnu.org; Sun, 25 Oct 2009 19:28:23 -0400
Received: by pzk11 with SMTP id 11so7074200pzk.14
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 16:28:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=xEGoM2/hyqvTE6m+UqL4JGLb0DX1YTZxW37cXrHpFIM=;
	b=j0ixT5D7ojTH8WUjRvLtj8Bz3efxxPg8yPmlkwJmWYAx4XloYF4jIyuOXoHtdRQkwr
	Qmj4dLXEa4B0n8uXOXVj0pjnU9OTsGbmHh0l5vuPBJF+2ny81d3n5ARlmbg6oX5dUVd2
	RY2B68vXLo9f3A2logRITrNGvOFB+wbWGaZIw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=M86VSiba9WH1ZcCPpIyGCMbIMHVXS7vdHx3qXfU1sRlIhGueonvavvGk+ZfJMy/h1m
	04jfqsf5xHZIJ9iWcAlkF3rgEGAcXYKtq8JDa8uoJI/W365SvAv9ziJUKA8yGD/f4rdk
	ja0V/YN2xuwpnKtSLgaM7oLvmUzWst1ykj4Gg=
MIME-Version: 1.0
Received: by 10.142.122.24 with SMTP id u24mr1034444wfc.74.1256513301725; Sun, 
	25 Oct 2009 16:28:21 -0700 (PDT)
Date: Mon, 26 Oct 2009 10:28:21 +1100
Message-ID: <4116f8730910251628g426fe7aflcc76620608074333@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e0b9c90140f60476cacd37
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ntldr support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 25 Oct 2009 23:28:28 -0000

--001636e0b9c90140f60476cacd37
Content-Type: text/plain; charset=ISO-8859-1

> Agree.

>
> A 'ntldr' or 'chainloader --ntldr' command is not mandatory. But it is
'nice to have' because it allows to boot even if the boot
> code (6 sectors) in the area > behind the PBR is not present for whatever
reason. See my previsions mail with the test case.
>

> --
> Regards,
> Christian Franke

I've just checked the 0.97 release and find the ntldr patch is not
included. What version of grub2 was the original ntldr.diff patch
against??

I would definitely would like to see this implemented. Plenty of ppl
out there with "bootmgr is missing" error messages requiring
Win7/Vista
bootup into recovery console to correct..This solution would rectify
that. Also means could bootup into XP or Win7/Vista with
separate entries in grub.conf, rather than navigating the Vista
bootloader to do it. Eg:

menuentry "XP on /dev/sda1" {		
root (hd0,1)
ntldr /ntldr }

menuentry "Win7 on /dev/sda2" {		
root (hd0,2)
ntldr /bootmgr }

Nando

--001636e0b9c90140f60476cacd37
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<pre style=3D"margin: 0em;"><font size=3D"2">&gt; Agree.</font></pre><font =
size=3D"2">&gt; <br><tt>&gt; A &#39;ntldr&#39; or &#39;chainloader --ntldr&=
#39; command is not mandatory. But it is=20
&#39;nice to have&#39; because it allows to boot even if the boot<br>&gt; c=
ode (6=20
sectors) in the area &gt; behind the PBR is not present for whatever reason=
.=20
See my previsions mail with the test case.</tt><br>&gt; <br></font>


<pre style=3D"margin: 0em;"><font size=3D"2">&gt; --<br>&gt; Regards,<br>&g=
t; Christian Franke<br><br></font>I&#39;ve just checked the 0.97 release an=
d find the ntldr patch is not included. What version of grub2 was the origi=
nal ntldr.diff patch against??<br>
<br>I would <font size=3D"2">definitely would like to see this implemented.=
</font> Plenty of ppl out there with &quot;bootmgr is missing&quot; error m=
essages requiring Win7/Vista<br>bootup into recovery console to correct..Th=
is solution would rectify that. Also means could bootup into XP or Win7/Vis=
ta with <br>
separate entries in grub.conf, rather than navigating the Vista bootloader =
to do it. Eg:<br><br>menuentry &quot;XP on /dev/sda1&quot; {		<br>root (hd0=
,1)<br>ntldr /ntldr }<br><br>menuentry &quot;Win7 on /dev/sda2&quot; {		<br=
>
root (hd0,2)<br>ntldr /bootmgr }<br><br>Nando<br></pre>

--001636e0b9c90140f60476cacd37--


