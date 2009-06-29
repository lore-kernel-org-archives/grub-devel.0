Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLMpF-000833-J0
	for mharc-grub-devel@gnu.org; Mon, 29 Jun 2009 15:47:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLMpD-00081P-Jf
	for grub-devel@gnu.org; Mon, 29 Jun 2009 15:47:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLMpB-0007yn-EH
	for grub-devel@gnu.org; Mon, 29 Jun 2009 15:47:34 -0400
Received: from [199.232.76.173] (port=36907 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLMpB-0007yk-9L
	for grub-devel@gnu.org; Mon, 29 Jun 2009 15:47:33 -0400
Received: from ey-out-1920.google.com ([74.125.78.147]:43404)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MLMpA-0000eS-Od
	for grub-devel@gnu.org; Mon, 29 Jun 2009 15:47:33 -0400
Received: by ey-out-1920.google.com with SMTP id 3so499058eyh.36
	for <grub-devel@gnu.org>; Mon, 29 Jun 2009 12:47:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=wJTEpYtct0UOmYajMsAvB/ucxlx1leilS18axu2WiRY=;
	b=XgWYJCRP5mk11ZOu5LY1lBwP9EZ3skevsXwm3ufkI7ObUU/PNUdt2/tNYSWeFMEqLZ
	0518yyKxVXtMj8WqeQv/VE0d1af2tL4gUCk5oeXrwkuxEZsmHRMNvJIcYnx96Azc/spW
	N8VoQtQJm8DAnB7pkZusaND3inx6LAceL2e8U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=mdYSGbkrLxe1ezSD6vfKCo94XenaoxVlgt+6aEceK0SBNeqs16drjanrQD5WxlVr0V
	Ks8VDsCBJEj+IoX9+scwbkh2hiZu/XIlz6kjn3RYVnLxcfKGwEaiDFUvWlRYLV6wsFHa
	u4DDrvdFZKQUwqI75q88eMT8g3tkyzVxGlDUY=
MIME-Version: 1.0
Received: by 10.210.70.8 with SMTP id s8mr23447eba.54.1246304851002; Mon, 29 
	Jun 2009 12:47:31 -0700 (PDT)
In-Reply-To: <4A490BF8.8090704@sun.com>
References: <4A02FB58.7060508@osunix.org> <4A03F700.4060200@opensolaris.org>
	<4A040A8B.3000505@osunix.org>
	<alpine.GSO.2.00.0905080433520.362362@oretfbsg.Jrfg.Fha.PBZ>
	<4A041A8A.4070700@osunix.org> <4A0478E1.7050608@sun.com>
	<4A04AD21.7060402@sun.com> <4A451D6E.4070201@osunix.org>
	<4A48E0FD.50709@opensolaris.org> <4A490BF8.8090704@sun.com>
Date: Mon, 29 Jun 2009 21:47:30 +0200
Message-ID: <d7ead6de0906291247t654ba61fr3ad9ba00895d0ff@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Jan Setje-Eilers <setje@sun.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Enrico <Enrico.Perla@sun.com>, Darren J Moffat <darrenm@opensolaris.org>,
	Dan Mick <Dan.Mick@sun.com>, Seth Goldberg <Seth.Goldberg@sun.com>,
	=?ISO-8859-1?B?Qy4gQmVyZ3N0cvZt?= <codestr0m@osunix.org>
Subject: Re: Anyone willing to sponsor an ARC case for grub2?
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
X-List-Received-Date: Mon, 29 Jun 2009 19:47:36 -0000

>>> 2) The one thing from the prior thread which stood out was the need for
>>> netboot support. =A0Maybe Vladimir (phcoder) can comment on how far alo=
ng this
>>> is in GRUB2
>>
>> If it isn't a complete replacement for what is in GRUB1 then switching t=
o
>> GRUB2 is a complete non starter.
>>
>> If that isn't what you are saying and I'm miss interpreting it can you
>> explain what, if anything, we lose by moving to GRUB2 ?
>>
>>> Is it possible to limit the ARC case for only GRUB2 + zfs support? =A0I=
s
>>
>> So you are proposing that we intentionally break net install ? =A0That w=
ould
>> not lead to a successful ARC review and very likely cause it to be denie=
d.
>>
GRUB2 already supports pxe. The only netboot present in grub1 and not
in grub2 is tftp support when grub is booted from hard drive. David
Miller was interested on coding TCP/IP stack for grub2 which would
mean FTP and network shell support. If he doesn't do it I'll do when I
have a bit more time (in September probably)
>
> =A0Switching to GRUB 2 is a medium sized undertaking that involves rollin=
g all
> the things we've fixed and added in legacy GRUB into it.
Forgive me the harsh wording that follow but at least some "fixes" for
grub-solaris are junk and not to be considered ok. One example is the
function is_top_dataset file. Basically grub2 checks the filename and
depending on it takes it from different datasets. This is a workaround
for a limitation introduced by coding procedure which normally doesn't
allow to access multiple datasets in the same time. In my personal
repository you can find a port of zfs to grub2. It uses the following
syntax to access files:
(hdX,Y)/fsname@[snapshot]/filename
as neither filesystem name nor snapshot name can contain @ and
snapshot name can't contain / this is unambiguous.
> It would be really
> nice if we could manage most of this in a manner that would allow =A0thes=
e
> changes to be accepted upstream.
I already did some fixes. AFAIK only one thing is missing: a command
to retrieve zfs information to pass it to kernel. Remaining fixes are
on the kernel side. I outlined it in
http://lists.gnu.org/archive/html/grub-devel/2009-03/msg00035.html
All 3 points are solaris bugs. One of them is workarounded in current
grub2 but it still has to be fixed on kernel side (you don't comply
with multiboot standard)
>
> =A0Since the menu changes significantly this will basically break all the
> legacy installers/upgraders and kill nevada for x86.
We now have a scripting support both for lua and sh. Both advance now
and with proposed patches lua scripting would be able to create menu
on runtime listing all installed OSes.
> I'm at peace with that,
> but this project can't be the one that drives that, so I'd suggest timing
> integration accordingly (this should roughly line up correctly if
> EFI drags GRUB 2 in).
I think multiboot standard could be extended to pass SMBIOS/RSDP
pointer to payload. It would allow kernel to stay unaware if it runs
on EFI, BIOS or Coreboot. We're also creating multiboot2 standard
which is meant to be portable. We have sparc64 grub port and in my git
grub2 already parses big-endian volumes. Perhaps solaris could use
multiboot2 everywhere? Your propositions for the multiboot2 standard
are welcome
>
> =A0The slim install and beadm will need to learn to deal with the new men=
us.
> Likely beadm will need to learn how to generate a new menu for existing
> entries. libgrubmgmt (which parses the GRUB menu for fast reboot) will ne=
ed
> to learn to deal with the new menus.
>
> -jan
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


