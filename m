Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4hmF-0001q9-7x
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 12:25:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4hlo-0001kb-9C
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:25:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4hla-0001fK-Qt
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:24:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4hlY-0001Xj-8q
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:24:48 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4hrU-0003nf-HB
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:30:56 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0BDB5FF65C04
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 18:15:06 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	15 Aug 05 16:15:05 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 15 Aug 2005 18:13:57 +0200
User-Agent: KMail/1.7.2
References: <42FF3097.7030904@nic.fi> <200508150019.30101.okuji@enbug.org>
	<4300BA58.1010706@nic.fi>
In-Reply-To: <4300BA58.1010706@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200508151813.58164.okuji@enbug.org>
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Mon, 15 Aug 2005 16:25:29 -0000

On Monday 15 August 2005 17:52, Vesa J=E4=E4skel=E4inen wrote:
> Now only problem is what is the best location for vbe.c that would
> contain helper functions for modules that needs VBE. Currently I have it
> in term/i386/pc/vbe.c but is there better location for this?

It would be better to create a new directory. video/i386/pc/vbe.c?

> And is=20
> GRUB_MOD_INIT and GRUB_MOD_FINI mandory as I do not have need for those
> in this module? Seems to work without them.

No. If you don't need to use them, you do not need to define them.

> Is the file include/grub/i386/pc/vbe.h correct place to put function
> prototypes?

Yes.

> Is directory commands/i386/pc/ correct place for commands vbe_list_modes
> and vbe_test?

Yes.

Okuji


