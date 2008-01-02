Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JADHv-0003oK-53
	for mharc-grub-devel@gnu.org; Wed, 02 Jan 2008 18:46:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JADHu-0003mP-5c
	for grub-devel@gnu.org; Wed, 02 Jan 2008 18:46:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JADHt-0003ko-Ot
	for grub-devel@gnu.org; Wed, 02 Jan 2008 18:46:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JADHt-0003kb-Fo
	for grub-devel@gnu.org; Wed, 02 Jan 2008 18:46:17 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JADHt-00007U-8i
	for grub-devel@gnu.org; Wed, 02 Jan 2008 18:46:17 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id B46123EB24
	for <grub-devel@gnu.org>; Thu,  3 Jan 2008 00:50:57 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 3 Jan 2008 00:46:15 +0100
User-Agent: KMail/1.9.4
References: <20080102170533.GA29024@thorin>
In-Reply-To: <20080102170533.GA29024@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801030046.15405.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] memtest86+ fix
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
X-List-Received-Date: Wed, 02 Jan 2008 23:46:18 -0000

On Wednesday 02 January 2008 18:05, Robert Millan wrote:
> This fixes boot for memtest86+ (and actually, Linux zImages since they were
> all affected).
>
> The problem was that the first code in grub_linux_boot_zimage copied the
> payload from  0x100000 to 0x10000.  Since GRUB starts at 0x8200 and is
> typicaly more than 8 kiB in size, it'll most likely overwrite part of it.
>
> A bit of reestructuring was necessary to allow grub_dl_unload_all() to
> happen unconditionally as first step, since the information on whether this
> is a "big linux" was not promptly available.
>
> Comments?

It is okay, except for "grub_linux_big"... I cannot figure out what it wants 
to say. As you want to make it global, please choose a more expressive name, 
such as "grub_big_linux_loaded".

Okuji


