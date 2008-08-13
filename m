Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTDO7-0006NS-ER
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 06:15:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTDO4-0006Mi-QH
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:15:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTDO1-0006MD-LF
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:15:27 -0400
Received: from [199.232.76.173] (port=52156 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTDO0-0006Lx-3H
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:15:24 -0400
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25]:3942)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KTDNz-0003Ya-KA
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:15:23 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7DAFMS6073743
	for <grub-devel@gnu.org>; Wed, 13 Aug 2008 12:15:22 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218029942.27785.3.camel@ct>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Aug 2008 12:18:58 +0200
In-Reply-To: <1218029942.27785.3.camel@ct> (Pavel Roskin's message of "Wed, 06
	Aug 2008 09:39:02 -0400")
Message-ID: <871w0t9q0d.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Warning fixes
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
X-List-Received-Date: Wed, 13 Aug 2008 10:15:29 -0000

Hi,

Pavel Roskin <proski@gnu.org> writes:

> I've fixed the trivial stuff, but this may require comments.  I'll be
> mostly offline for the next 3 weeks, so if it's OK, please apply it for
> me.
>
> ChangeLog:
>
> 	* disk/ata.c (grub_ata_pciinit): Mark pciid unused.

Oh, I changed this, so this might not apply anymore...

> 	* commands/i386/pc/pxecmd.c (grub_cmd_pxe): Mark argc and args
> 	unused.
> 	* include/grub/i386/pc/pxe.h (grub_pxenv_tftp_open): Use char
> 	instead of grub_uint8_t for strings.
> 	(grub_pxenv_tftp_get_fsize): Likewise.


--
Marco



