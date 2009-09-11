Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmBat-0006Cx-6s
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 15:15:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmBaq-00069n-Ej
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:15:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmBak-00062r-FI
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:15:35 -0400
Received: from [199.232.76.173] (port=48609 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmBaj-00062R-Sl
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:15:29 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:44409)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <christopher.whaley@gmail.com>) id 1MmBaj-0005Kx-FK
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:15:29 -0400
Received: by fxm26 with SMTP id 26so1052375fxm.42
	for <grub-devel@gnu.org>; Fri, 11 Sep 2009 12:15:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=x0LTI0bGjZ5mBGPjKFfl227J8vPfdhDcm7H51K29EQc=;
	b=OWR304WKK82OCuaLfQLDDHCT3UaEocrgmyFp7WQTLBF7Mj5yMsamfmtAV5r/nTvhwl
	GYNviYyVNmiriR2d9R2nYWmclraRr0qGaVEUtwPEsHeh4mrq0mhNeF4FIQSwg2SoKdEH
	zAD4eAPpLolaUhSCk49zsjRiMCpERC0pDnK1g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=cVVSkPTLUxYpakXZ/q+j1WFGjiyYSJwDEDDa+gej3gK9ZSq08uExrzHli832YFjhmO
	PQqGmwNgP+ILvcnNVT2+CbXfEKNo3F7qWV/ZVOHEZnTOCigqYtDjomav1YMNLwSKr+oi
	iSIRjr+7z2rXq/WXkgzN/LXzjJF/xKzkprauc=
MIME-Version: 1.0
Received: by 10.204.24.145 with SMTP id v17mr2345571bkb.3.1252696525646; Fri, 
	11 Sep 2009 12:15:25 -0700 (PDT)
Date: Fri, 11 Sep 2009 14:15:25 -0500
Message-ID: <168a4c780909111215w79f2518cr8f9dbd85436e84e1@mail.gmail.com>
From: Christopher Whaley <christopher.whaley@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0003255583fa6c2e320473522362
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Upgrade bug: Misconfiguration of menu.lst in test stage of .97 to 
	GRUB 2 upgrade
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
X-List-Received-Date: Fri, 11 Sep 2009 19:15:37 -0000

--0003255583fa6c2e320473522362
Content-Type: text/plain; charset=ISO-8859-1

Ubuntu 9.04, kernel 2.6.28.15
Performing GRUB upgrade with debian installer

Hey Guys,

Pardon me if I'm off on the format of this message  -new to mailing lists.

I performed an upgrade from GRUB v. 97 to GRUB 2 today and was initially
stymied by an error the install program made in editing my original
menu.lst.

After successfully running:

"sudo apt-get install grub2"

from a terminal and ignoring the prompt to make changes to the "kopt"
section (in the installer, the field meant to show my current setting was
blank - I assumed that leaving it blank and hitting enter would cause the
installer to use current UUID settings),

I rebooted the machine and attempted to boot boot through the chainloader to
the GRUB2 image and (after restart) to windows. I also attempted to boot
from what appeared to be my old item entries for my current install of
ubuntu. All attempts were unsuccessful

I was informed that the partitions or files did not exist.

in the menu item "Chainload into GRUB 2" I entered the editing screen and
replaced the UUID with the drive number (hd0.4) on the "root" line and in
the "root=" section of the "kernel" line.

That did the trick, allowing me to use the GRUB2 image to successfully enter
and boot from the GRUB2 menu.

After booting into linux, I ran "sudo upgrade-from-boot-legacy" and had no
trouble booting with the GRUB2 boot loader on subsequent boots.

I'm assuming that the installer added the UUIDs incorrectly into the
modified menu.lst - maybe the script failed to add "UUID=" to the string
before adding it to the "root" line of the boot items?

This is how that menu item looks in my modified menu.lst file (actual UUID
obscured):

title        Chainload into GRUB 2
root        XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX
kernel        /boot/grub/core.img

The UUID in that section of the modified menu.lst file does match the UUID
of the partition holding the GRUB .97 files.

Hope that helps you guys work out the kinks before people start migrating
from ubuntu 9.04 to 9.10.
I think you guys have a great product and am looking forward to exploring
the capabilities of this latest version.

chris

--0003255583fa6c2e320473522362
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Ubuntu 9.04, kernel 2.6.28.15<br>Performing GRUB upgrade with debian instal=
ler<br><br>Hey Guys,<br><br>Pardon me if I&#39;m off on the format of this =
message=A0 -new to mailing lists.<br><br>I performed an upgrade from GRUB v=
. 97 to GRUB 2 today and was initially stymied by an error the install prog=
ram made in editing my original menu.lst.<br>
<br>After successfully running:<br><br>&quot;sudo apt-get install grub2&quo=
t;<br><br>from a terminal and ignoring the prompt to make changes to the &q=
uot;kopt&quot; section (in the installer, the field meant to show my curren=
t setting was blank - I assumed that leaving it blank and hitting enter wou=
ld cause the installer to use current UUID settings),<br>
<br>I rebooted the machine and attempted to boot boot through the chainload=
er to the GRUB2 image and (after restart) to windows. I also attempted to b=
oot from what appeared to be my old item entries for my current install of =
ubuntu. All attempts were unsuccessful<br>
<br>I was informed that the partitions or files did not exist.<br><br>in th=
e menu item &quot;Chainload into GRUB 2&quot; I entered the editing screen =
and replaced the UUID with the drive number (hd0.4) on the &quot;root&quot;=
 line and in the &quot;root=3D&quot; section of the &quot;kernel&quot; line=
.<br>
<br>That did the trick, allowing me to use the GRUB2 image to successfully =
enter and boot from the GRUB2 menu.<br><br>After booting into linux, I ran =
&quot;sudo upgrade-from-boot-legacy&quot; and had no trouble booting with t=
he GRUB2 boot loader on subsequent boots.<br>
<br>I&#39;m assuming that the installer added the UUIDs incorrectly into th=
e modified menu.lst - maybe the script failed to add &quot;UUID=3D&quot; to=
 the string before adding it to the &quot;root&quot; line of the boot items=
?<br>
<br>This is how that menu item looks in my modified menu.lst file (actual U=
UID obscured):<br><br>title=A0=A0=A0 =A0=A0=A0 Chainload into GRUB 2<br>roo=
t=A0=A0=A0 =A0=A0=A0 XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX<br>kernel=A0=A0=
=A0 =A0=A0=A0 /boot/grub/core.img<br>
<br>The UUID in that section of the modified menu.lst file does match the U=
UID of the partition holding the GRUB .97 files.<br><br>Hope that helps you=
 guys work out the kinks before people start migrating from ubuntu 9.04 to =
9.10.<br>
I think you guys have a great product and am looking forward to exploring t=
he capabilities of this latest version.<br><br>chris<br>

--0003255583fa6c2e320473522362--


