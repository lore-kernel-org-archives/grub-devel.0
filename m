Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QPbhY-0002EO-1x
	for mharc-grub-devel@gnu.org; Thu, 26 May 2011 10:38:16 -0400
Received: from eggs.gnu.org ([140.186.70.92]:59841)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cnalagala@gmail.com>) id 1QPbhV-0002EF-V9
	for grub-devel@gnu.org; Thu, 26 May 2011 10:38:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cnalagala@gmail.com>) id 1QPbhU-0006WW-0N
	for grub-devel@gnu.org; Thu, 26 May 2011 10:38:13 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:41571)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cnalagala@gmail.com>) id 1QPbhT-0006WD-Rv
	for grub-devel@gnu.org; Thu, 26 May 2011 10:38:11 -0400
Received: by bwz17 with SMTP id 17so621086bwz.0
	for <grub-devel@gnu.org>; Thu, 26 May 2011 07:38:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=/FCxu6y9g41H3OKWTmrOAyWWOhcaZsR31rnF3R8tcdg=;
	b=Wxy5Eb2MTixK7JNfo3amm1tSX2mRSB/XZtdhT7p31NOj3mE0aemqtcoQ1Gd0MbVvv6
	NFV3d6XY1Zvd5jjhqc01LDJB/teAD32TgzLQILF5oNwKOx+78uOHsP2XYPsJynnqbGhh
	/ciu5C73M2odXKXVGfrrXTDj72bNULXxoU2Vk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=jjCA8AQ+JDOrq/q4eK3o+ThPveezMbkUHugh4hp5XVOnElQmNH79Qz400P37GPZyPo
	WBNH5Y7DFAf5/HuYEQAQAq88Tild90C3h0YRHfBUidXminnZej0gSnXfzmt17K+xyErk
	FtzMlxxXXjuqTb4V081mRE7bLRL7tKcTbqLEU=
MIME-Version: 1.0
Received: by 10.204.76.83 with SMTP id b19mr686625bkk.126.1306420690073; Thu,
	26 May 2011 07:38:10 -0700 (PDT)
Received: by 10.204.73.74 with HTTP; Thu, 26 May 2011 07:38:10 -0700 (PDT)
Date: Thu, 26 May 2011 20:08:10 +0530
Message-ID: <BANLkTimyOS+25SPzUkiynroE7cjFz9uzGw@mail.gmail.com>
Subject: Facing problem when trying to enable TFTP in GRUB 0.97 legacy
From: chandra sekhar <cnalagala@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636499fbd28b9fe04a42ec505
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Thu, 26 May 2011 14:38:15 -0000

--001636499fbd28b9fe04a42ec505
Content-Type: text/plain; charset=ISO-8859-1

Hi,
I am new to grub boot loader.

I made set up like TFTP client is running at one machine and TFTP server is
running on another machine(I enabled TFTP server properly ). Client side I
am using GRUB0.97 where I need to set up TFTP client.

I am trying to do the TFTP using grub0.97 legacy at client side to download
the files from TFTP server(server is running as user application on another
linux machine).

I have compiled the grub0.97 legacy for client side as
   1. sudo ./configure --enable-rtl8139 --enable-diskless CC=gcc34
//--enable-rtl8139(adding the NIC driver)
                                                                     //
-enable-diskless  compiling as diskless for network boot
  2.  sudo make install

As I understand that first command generating the make files for network
boot and rtl8139 driver and same will add ifconfig command in command list
of grub. when I enter the command "ifconfig" at grub prompt it is giving
error as " Error 27: Unrecognised command"

and also I did some experiment as

I inserted debug message in /netboot/buildins.c under #def SUPPORT_NETBOOT,
it is printing properly
After executing ./grub/grub statement at command prompt, grub shall comes up
like GRUB>
when I enter the command "ifconfig" at grub prompt it is giving error as "
Error 27: Unrecognised command"

Can any one help me to resolve the same issue?
If I missed any thing suggest me to correct my mistake.
Am I added properly "ifconfig" or not. If not can you please advice me how
to add.

Thanks,
Chandra

--001636499fbd28b9fe04a42ec505
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<br>I am new to grub boot loader.<br><br>I made set up like TFTP client =
is running at one machine and TFTP server is running on another machine(I e=
nabled TFTP server properly ). Client side I am using GRUB0.97 where I need=
 to set up TFTP client.<br>
<br>I am trying to do the TFTP using grub0.97 legacy at client side to down=
load the files from TFTP server(server is running as user application on an=
other linux machine).<br>
<br>I have compiled the grub0.97 legacy for client side as<br>=A0=A0 1. sud=
o ./configure --enable-rtl8139 --enable-diskless CC=3Dgcc34 //--enable-rtl8=
139(adding the NIC driver)<br>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0 // -enable-diskless=A0 compiling as diskless for network boot<br>

=A0 2.=A0 sudo make install<br><br>As I understand that first command gener=
ating the make files for network boot and rtl8139 driver and same will add =
ifconfig command in command list of grub. when I enter the command &quot;if=
config&quot; at grub prompt it is giving error as &quot; Error 27: Unrecogn=
ised command&quot;<br>

<br>and also I did some experiment as <br><br>I inserted debug message in /=
netboot/buildins.c under #def SUPPORT_NETBOOT, it is printing properly<br>A=
fter executing ./grub/grub statement at command prompt, grub shall comes up=
 like GRUB&gt;<br>

when I enter the command &quot;ifconfig&quot; at grub prompt it is giving e=
rror as &quot; Error 27: Unrecognised command&quot;<br><br>Can any one help=
 me to resolve the same issue?<br>If I missed any thing suggest me to corre=
ct my mistake.<br>
Am I added properly &quot;ifconfig&quot; or not. If not can you please advi=
ce me how to add.<br><br>Thanks,<br>Chandra <br>
<br><br><br><br><br><br><br>

--001636499fbd28b9fe04a42ec505--

