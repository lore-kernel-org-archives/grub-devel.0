Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeSIo-0005YF-SO
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 08:33:34 -0400
Received: from [140.186.70.92] (port=55156 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeDZr-0006cV-EQ
	for grub-devel@gnu.org; Wed, 28 Jul 2010 16:50:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mlang@delysid.org>) id 1OeDZp-0007Bu-Lx
	for grub-devel@gnu.org; Wed, 28 Jul 2010 16:50:11 -0400
Received: from fep19.mx.upcmail.net ([62.179.121.39]:54125)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mlang@delysid.org>) id 1OeDZp-0007BQ-9E
	for grub-devel@gnu.org; Wed, 28 Jul 2010 16:50:09 -0400
Received: from edge04.upcmail.net ([192.168.13.239]) by viefep19-int.chello.at
	(InterMail vM.8.01.02.02 201-2260-120-106-20100312) with ESMTP
	id <20100728205005.TEAQ17503.viefep19-int.chello.at@edge04.upcmail.net>;
	Wed, 28 Jul 2010 22:50:05 +0200
Received: from x4.delysid.org ([84.115.136.207])
	by edge04.upcmail.net with edge
	id nYq31e00w4UfZvY04Yq4BZ; Wed, 28 Jul 2010 22:50:05 +0200
X-SourceIP: 84.115.136.207
Received: from mlang by x4.delysid.org with local (Exim 4.72)
	(envelope-from <mlang@x4.delysid.org>)
	id 1OeDZi-0006Yx-R5; Wed, 28 Jul 2010 22:50:02 +0200
From: Mario Lang <mlang@delysid.org>
To: =?utf-8?Q?Vladimir_'=CF=86-coder=2Fphcoder'_Serbinenko?=
	<phcoder@gmail.com>
In-Reply-To: <4C4774BF.9060009@gmail.com> ("Vladimir =?utf-8?Q?'=CF=86-cod?=
	=?utf-8?Q?er=2Fphcoder'?=
	Serbinenko"'s message of "Thu, 22 Jul 2010 00:29:19 +0200")
References: <4C4774BF.9060009@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.2 (gnu/linux)
Date: Wed, 28 Jul 2010 22:50:02 +0200
Message-ID: <87iq3zqqkl.fsf@x4.delysid.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Cloudmark-Analysis: v=1.1 cv=LDjS4OUiOlTC72n1a9cQM4olW91MdL4bu39eiUxSmiw=
	c=1 sm=0 a=pOD7_K4M1AQA:10 a=QIbvTDmbKEcA:10 a=IkcTkHD0fZMA:10
	a=pGLkceISAAAA:8 a=JOyGh0UpKG0gIthAoR0A:9
	a=M5PP0tHvY49NUVK0FtZxXC2ZeAgA:4 a=QEXdDO2ut3YA:10
	a=MSl-tDqOz04A:10 a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
X-Mailman-Approved-At: Thu, 29 Jul 2010 08:33:33 -0400
Cc: The development of GRUB 2 <grub-devel@gnu.org>, BRLTTY@mielke.cc
Subject: Re: Fwd: [RFC] GRUB2 and braille support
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
X-List-Received-Date: Wed, 28 Jul 2010 20:50:13 -0000

"Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com> writes:

> Now I'm working on braille support. I already coded 40x1 menu selector
> and menuentry editor. For 40x1 console I need to add scrolling first.
> it's in branches/a11y
> I also coded FTDI and PL3203 usbserial drivers. It's in branches/usb.

Some of our existing drivers implement well-known serial adaptors,
others need more low-level USB access which we provide through our
own internal USB stack impementation.

> Now we need the braille drivers to go in-between. I thought of importing
> Linux braille drivers since they seem to be under GPLv2+. I hope that I
> CC the right list for it. My plan is to have an import similar to what
> we have with libgcrypt: we copy the patches verbatim and try to emulate
> the environment similar to native one. If any preprocessing is needed we
> have 2 directories: one with files as they are imported and another with
> the files to compile. The second one is generated from the first one
> with python script at autogen phase. This way we avoid forking and can
> easily resync

That sounds like a nice plan.

> What do you think?

The drivers you want to import are at

svn://mielke.cc/main/brltty in subdirectory Drivers/Braille minus
a few like Skeleton, Libbraille and possibly BrlAPI.

As mentioned, these drivers use IO functions provides in
Programs/io_{serial,usb,bluetooth}.h which are implemented
for several platforms (Linux, BSDs, Windows and a few others).

The way the drivers work is currently a bit of a mixture.  These
days, most of the drivers enqueue driver-specific keycodes
which are mapped to commands in so-called keytables.
However, a few drivers still return commands, hardcoding
the mapping from keycodes to commands in the driver itself.

That said, there is probably quite some infrastructure code
which you will need to copy as well to get the drivers to work.

I guess another approach could be to treat GRUB2 as a platform
supported by brltty, but I really dont know anything about
GRUBs support for plugins or externally compiled code...

--=20
CYa,
  =E2=A1=8D=E2=A0=81=E2=A0=97=E2=A0=8A=E2=A0=95

