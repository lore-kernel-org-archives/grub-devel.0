Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dwz6l-0003xi-I5
	for mharc-grub-devel@gnu.org; Mon, 25 Jul 2005 05:18:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dwz6h-0003vw-Aq
	for grub-devel@gnu.org; Mon, 25 Jul 2005 05:18:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dwz6d-0003uc-Aw
	for grub-devel@gnu.org; Mon, 25 Jul 2005 05:18:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dwz6b-0003lf-23
	for grub-devel@gnu.org; Mon, 25 Jul 2005 05:18:37 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DwzBC-0006CN-Ot
	for grub-devel@gnu.org; Mon, 25 Jul 2005 05:23:22 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 9AD6CFF26F6F
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 11:12:31 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	25 Jul 05 09:12:31 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 25 Jul 2005 11:11:56 +0200
User-Agent: KMail/1.7.2
References: <200507242044.19861.okuji@enbug.org>
	<b26fbc12845012da894d84a60dc0f2df@penguinppc.org>
In-Reply-To: <b26fbc12845012da894d84a60dc0f2df@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507251111.56217.okuji@enbug.org>
Subject: Re: grub-install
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
X-List-Received-Date: Mon, 25 Jul 2005 09:18:45 -0000

On Monday 25 July 2005 04:04, Hollis Blanchard wrote:
> Is there a reason not to add all modules all the time?

I should have written more info in English. This is documented well, but only 
in Japanese.

There are several reasons. In the context of i386-pc:

- The size problem. We must keep the core image at least 31KB, so that we can 
embed it into the space right after the MBR. This is the most important 
reason. Very specific to i386-pc. I have no idea if other architectures have 
similar restrictions, but probably they do.

- The loading time. Potentially, the number of modules is infinite in GRUB 2.

- Conflicts. For now, we do not have multiple modules which provide the same 
functionality, but it is one of the goals of modules to make this possible.

- Runtime slowness. For example, if I load amiga partition map support, this 
makes apparently it slower to access partitions in QEMU.

- Hardware probing. In particular, probing ISA ethernet devices which are not 
present in a system frequently causes a system crash or a too long timeout.

Actually, many reasons are the same as "why we don't make initrd with all 
modules of linux" or "why we don't build all features into linux".

Okuji


