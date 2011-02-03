Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pm5Ga-0004pY-0w
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2011 09:07:04 -0500
Received: from [140.186.70.92] (port=47521 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pl5WE-0001KW-TS
	for grub-devel@gnu.org; Thu, 03 Feb 2011 15:11:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1Pl5Vr-0001MS-IU
	for grub-devel@gnu.org; Thu, 03 Feb 2011 15:10:44 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:34720)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1Pl5Vr-0001MF-9Q
	for grub-devel@gnu.org; Thu, 03 Feb 2011 15:10:43 -0500
Received: by iyi20 with SMTP id 20so1620907iyi.0
	for <grub-devel@gnu.org>; Thu, 03 Feb 2011 12:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=j17nYwzQRfPXUaB8xvBOzO5BKk5fkwPPPV9zKDgSMsg=;
	b=uk9rbDYBzwbVkGd77/U0wsuRfa8jDxFxFB/LJ2FNpCK7mik88NYw469zv5feYOtVwk
	nvK6SshrEdvXkGxy2xOQbXcFkreCOtpGB36mX8Ftuy/vdTh0U2zjatt0/7thMlRGY6ED
	jxvl1XFPyAmlyD/lCHeMIZRJwHqKs9bpr4ljE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=XHMf5NISKWURiS7asSz5XjGu4N1AbdjpV5mNQnBy8LdNVNC6a99eVMfi5XZI5llwLL
	eChBZ4GyDTLFv4gI0kkZJoGnseNIExFJt92DVV1g+tnyUdcZKnBghHoK4Mg5cTENFrYR
	v6HUnpkWN+4yKNKiNFhF6mwfDIh6hDuYMo1i8=
Received: by 10.231.207.66 with SMTP id fx2mr12058586ibb.108.1296763842170;
	Thu, 03 Feb 2011 12:10:42 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.85.209 with HTTP; Thu, 3 Feb 2011 12:10:12 -0800 (PST)
From: Nate Weibley <nweibley@gmail.com>
Date: Thu, 3 Feb 2011 15:10:12 -0500
Message-ID: <AANLkTin9XyvD6OZsn=CwJ+KP6m25R1iu7U_GnFKc6w4r@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=90e6ba4fc4862b90d4049b665c64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
X-Mailman-Approved-At: Sun, 06 Feb 2011 09:07:02 -0500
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
X-List-Received-Date: Thu, 03 Feb 2011 20:11:08 -0000

--90e6ba4fc4862b90d4049b665c64
Content-Type: text/plain; charset=ISO-8859-1

Hey GRUB devs,

I've been having some trouble getting GRUB2 to load Arch x86_64 on my ASUS
G73SW-A1. Specifically, if I do not specify noefi on the linux command line
in my grub.cfg everything stalls at initrd.

I substituted noefi for add_efi_memmap and added set debug=all before initrd
is used.

The system stalled again, but I did get some debugging output. A link to the
output is below; apologies for having to take a picture with my cell phone
as the laptop does not have a usable serial port for capture.
http://imgur.com/40lLO

If I can provide any additional info or take any additional debugging steps,
please let me know.

-- 
--Nate Weibley

--90e6ba4fc4862b90d4049b665c64
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hey GRUB devs,<div><br></div><div>I&#39;ve been having some trouble getting=
 GRUB2 to load Arch x86_64 on my ASUS G73SW-A1. Specifically, if I do not s=
pecify noefi on the linux command line in my grub.cfg everything stalls at =
initrd.</div>

<div><br></div><div>I substituted noefi for add_efi_memmap and added set de=
bug=3Dall before initrd is used.=A0</div><div><br></div><div>The system sta=
lled again, but I did get some debugging output. A link to the output is be=
low; apologies for having to take a picture with my cell phone as the lapto=
p does not have a usable serial port for capture.=A0</div>

<div><a href=3D"http://imgur.com/40lLO">http://imgur.com/40lLO</a></div><di=
v><br></div><div>If I can provide any additional info or take any additiona=
l debugging steps, please let me know.=A0</div><div><br>-- <br>--Nate Weibl=
ey<br>


</div>

--90e6ba4fc4862b90d4049b665c64--

