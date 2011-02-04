Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PlMCe-0007FA-TM
	for mharc-grub-devel@gnu.org; Fri, 04 Feb 2011 09:00:01 -0500
Received: from [140.186.70.92] (port=48699 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PlMCY-00079O-Iy
	for grub-devel@gnu.org; Fri, 04 Feb 2011 08:59:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1PlM7b-0001Ap-D5
	for grub-devel@gnu.org; Fri, 04 Feb 2011 08:54:48 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:57559)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1PlM7b-0001AQ-8L
	for grub-devel@gnu.org; Fri, 04 Feb 2011 08:54:47 -0500
Received: by iyi20 with SMTP id 20so2436984iyi.0
	for <grub-devel@gnu.org>; Fri, 04 Feb 2011 05:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=4fC+9MfIAlHNzi11ZA2+PTTN+NSP2hDnQx630B9BvOs=;
	b=rXl3JIOrx87aP/Wl/NtLUTsIZlcQbC6TLnWT5oZTh6gh9RACBylqyneFTEUsywGY/j
	DYpE94grWrI9iP02rGpxDVxZymLVUrqvvAQ5MS6PUzBgd4g0fKs9iChaJF7kXmwOAycJ
	tt2OI8NyY8mbBGvdcr2CJrmtM4H5vjpOBShsI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=OZL4blU30eD2vTh5VAqB0O0Ai8PRTCLJaZp+Vt9/DxSa/K9446TC+Ay72E18yhOiz0
	62tfnnhP1nHDmSSHNZWPNSTpxymBqPxztWLR195ok6YqaW9UgTrm/UphV9PLUq83dRw3
	BLWF0CvgyvzBVnpuVGbntAEJBTsGxRXVXaT2U=
Received: by 10.231.200.139 with SMTP id ew11mr13081123ibb.128.1296827685154; 
	Fri, 04 Feb 2011 05:54:45 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.75.160 with HTTP; Fri, 4 Feb 2011 05:54:15 -0800 (PST)
From: Nate Weibley <nweibley@gmail.com>
Date: Fri, 4 Feb 2011 08:54:15 -0500
Message-ID: <AANLkTikB2YmRyWPKWvXVr1_FrCSr65NLCEijJaZNa_Cb@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=90e6ba61537a823952049b75394b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Subject: AMI Aptio EFI booting problems on ASUS G73SW-A1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Feb 2011 13:59:58 -0000

--90e6ba61537a823952049b75394b
Content-Type: text/plain; charset=ISO-8859-1

Hey GRUB devs,

I've been having some trouble getting GRUB2 to load Arch x86_64 on my ASUS
G73SW-A1. Specifically, if I do not specify noefi on the kernel command line
in my grub.cfg everything stalls at initrd. I'm building GRUB2 from the bzr
repo, so to my knowledge it should be up-to-date.

I substituted noefi for add_efi_memmap and added set debug=all before initrd
is used.

The system stalled again, but I did get *some *debugging output. A link to
the output is below; apologies for having to take a picture with my cell
phone as the laptop does not have a usable serial port for capture.
http://imgur.com/40lLO
I should point out that adding set debug=all appears to stall the system at
the same point even if noefi is still set for the kernel... so perhaps this
stall is not indicative of the initrd failure. I read through the thread
suggesting that there was a bug present with system over 8GB, but it was my
impression that the bug was patched.

If I can provide any additional info or take any additional debugging steps,
please let me know.

-- 
--Nate Weibley

--90e6ba61537a823952049b75394b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<span class=3D"Apple-style-span" style=3D"border-collapse: collapse; font-f=
amily: arial, sans-serif; font-size: 13px; ">Hey GRUB devs,<div><br></div><=
div>I&#39;ve been having some trouble getting GRUB2 to load Arch x86_64 on =
my ASUS G73SW-A1. Specifically, if I do not specify noefi on the kernel com=
mand line in my grub.cfg everything stalls at initrd. I&#39;m building GRUB=
2 from the bzr repo, so to my knowledge it should be up-to-date.=A0</div>

<div><br></div><div>I substituted noefi for add_efi_memmap and added set de=
bug=3Dall before initrd is used.=A0</div><div><br></div><div>The system sta=
lled again, but I did get <i>some </i>debugging output. A link to the outpu=
t is below; apologies for having to take a picture with my cell phone as th=
e laptop does not have a usable serial port for capture.=A0</div>

<div><a href=3D"http://imgur.com/40lLO" target=3D"_blank" style=3D"color: r=
gb(0, 0, 204); ">http://imgur.com/40lLO</a></div><div>I should point out th=
at adding set debug=3Dall appears to stall the system at the same point eve=
n if noefi is still set for the kernel... so perhaps this stall is not indi=
cative of the initrd failure. I read through the thread suggesting that the=
re was a bug present with system over 8GB, but it was my impression that th=
e bug was patched.</div>

<div><br></div><div>If I can provide any additional info or take any additi=
onal debugging steps, please let me know.=A0</div></span><br>-- <br>--Nate =
Weibley<br>

--90e6ba61537a823952049b75394b--

