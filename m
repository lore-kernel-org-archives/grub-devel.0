Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ed45S-00010t-9R
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2005 06:07:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ed459-0000ez-4C
	for grub-devel@gnu.org; Fri, 18 Nov 2005 06:07:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ed451-0000YJ-03
	for grub-devel@gnu.org; Fri, 18 Nov 2005 06:06:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ed44x-0000Sw-3v
	for grub-devel@gnu.org; Fri, 18 Nov 2005 06:06:51 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ed44w-00064S-Sx
	for grub-devel@gnu.org; Fri, 18 Nov 2005 06:06:51 -0500
Received: by kotoba.storever.com (Postfix, from userid 1067)
	id 221D03C000E6B; Fri, 18 Nov 2005 12:17:03 +0100 (CET)
Received: from ip6-localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id E84773C000F11
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 12:17:02 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 18 Nov 2005 12:06:49 +0100
User-Agent: KMail/1.7.2
References: <435B72E9.6070603@nic.fi> <43622EAE.3000604@nic.fi>
	<437D1001.8090603@nic.fi>
In-Reply-To: <437D1001.8090603@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200511181206.49374.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500000, version=0.17.2
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Fri, 18 Nov 2005 11:07:20 -0000

On Friday 18 November 2005 12:19 am, Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> What is the procedure to generate font file to font manager? Or should I
>  just add some functionality to import VGA font to font manager.

=46irst, download unifont.hex from <http://czyborra.com/unifont/HEADER.html=
>.=20
Then, convert it with util/unifont2pff.rb. If you invoke this script with n=
o=20
argument, you can a short summary of the usage. Let's say, you store the fo=
nt=20
in unifont.pff, then the command is "ruby util/unifont2pff.rb unifont.hex >=
=20
unifont.pff". Now you can put this generated file under /boot/grub, and loa=
d=20
it by the command "font".

You can also specify specific code ranges to unifont2pff.rb, if you need on=
ly=20
a subset of supported glyphs. This is necessary if you want to use the=20
ancient technology called "floppy".

Honestly, I haven't tried the font manager for a long time. So I won't be=20
surprised even if I hear it is not working well. But last time I tried it (=
it=20
was not GRUB 2, but PUPA), it worked well and I saw a menu with Japanese=20
titles.

Okuji


