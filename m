Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0vuo-00067U-L0
	for mharc-grub-devel@gnu.org; Thu, 22 Oct 2009 07:33:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0vum-00066j-Py
	for grub-devel@gnu.org; Thu, 22 Oct 2009 07:33:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0vuh-00066H-Sh
	for grub-devel@gnu.org; Thu, 22 Oct 2009 07:33:08 -0400
Received: from [199.232.76.173] (port=53436 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0vuh-00066E-P2
	for grub-devel@gnu.org; Thu, 22 Oct 2009 07:33:03 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:47526)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1N0vuh-0004hN-Cg
	for grub-devel@gnu.org; Thu, 22 Oct 2009 07:33:03 -0400
Received: by pwj10 with SMTP id 10so1460171pwj.26
	for <grub-devel@gnu.org>; Thu, 22 Oct 2009 04:33:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=KzuYINFGnT8Wtb8pX7d+5N0sXul/eOZj4B1JmhxddMc=;
	b=rTXhtL7WM8GTWthcF0S+6nPD1MKnoNKNCX/6RW5Cb5pSVZIkNDmZCEH77XwB/lPRTS
	xwfVIHcjgP1XNbqAcwfWQq6ezL9KZCwDjS7Zy2Gppeej3jBmZ805VB0AMrV3I3UX493L
	ke3S4F41fzB/JLQHaR7SSrr9WrVuiat8JrBIw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=vA0mHPCHCPoVffh0c6hJBKehR4z1+YJ8Bwc+LFaS9QlQaTyMqw5GcjZMVzXDLedEJx
	iGU30fwrhrSu0kxTtHjY2qiGAnOIHd/PQl8k0oNMsERYwmUt94lOc+/gpN4w9Fso/5qA
	+T5yPTLKk7erA6qwESxUkUxfrloYTg5Lc74HU=
MIME-Version: 1.0
Received: by 10.142.202.9 with SMTP id z9mr668037wff.166.1256211181791; Thu, 
	22 Oct 2009 04:33:01 -0700 (PDT)
Date: Thu, 22 Oct 2009 22:33:01 +1100
Message-ID: <4116f8730910220433ga7d2237q8a72589713c13d94@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000e0cd2e0a640ea8204768475ea
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Feature Request: 32-bit mem write and 'setpci -s' type command in 
	menu.lst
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
X-List-Received-Date: Thu, 22 Oct 2009 11:33:09 -0000

--000e0cd2e0a640ea8204768475ea
Content-Type: text/plain; charset=ISO-8859-1

Hi everyone,

I wanted to ask if the following features could be added to grub?

1/ Ability to write to 32-bit memory space
===============================

I need to set my ICH8M chipset to enable the SMBUS, since the bios disables
it. Rather than add the code to the kernel, I'd prefer to do it in grub.
Grub4dos has such a facility but no such facility in grub's menu.lst. None
that I found anyway. I need to write to following to have access ot my ICS
PLL to be able to do overclocking:

write 0xFED93418 0xC330005

2/ Ability to do a setpci -s type command
==============================

Also, if possible, could a small subset of 'setpci' be incorporated as well?
I guess I could figure out the address I need to write to by calculation,
but would be nice if I could do the equivalent of the following in grub,
associated with a menu entry. This would help the DIY ViDock project that
needs to setup PCI Bridge windows prior to Windows load, something that many
bios doesn't do, neither does Windows.

setpci -s 00:02.0 40l=20

Comments?? Suggestions??

Nando

--000e0cd2e0a640ea8204768475ea
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi everyone,<br><br>I wanted to ask if the following features could be adde=
d to grub?<br><br>1/ Ability to write to 32-bit memory space<br>=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D<br><br>I need to set my ICH8M chipset to enable the SMBUS, since =
the bios disables it. Rather than add the code to the kernel, I&#39;d prefe=
r to do it in grub. Grub4dos has such a facility but no such facility in gr=
ub&#39;s menu.lst. None that I found anyway. I need to write to following t=
o have access ot my ICS PLL to be able to do overclocking:<br>
<br>write 0xFED93418 0xC330005<br><br>2/ Ability to do a setpci -s type com=
mand<br>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D<br><br>Also, if possible, could a small subset of =
&#39;setpci&#39; be incorporated as well? I guess I could figure out the ad=
dress I need to write to by calculation, but would be nice if I could do th=
e equivalent of the following in grub, associated with a menu entry. This w=
ould help the DIY ViDock project that needs to setup PCI Bridge windows pri=
or to Windows load, something that many bios doesn&#39;t do, neither does W=
indows.<br>
<br>setpci -s 00:02.0 40l=3D20<br><br>Comments?? Suggestions??<br><br>Nando=
<br>

--000e0cd2e0a640ea8204768475ea--


