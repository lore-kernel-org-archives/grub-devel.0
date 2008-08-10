Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSBwB-0003ER-9h
	for mharc-grub-devel@gnu.org; Sun, 10 Aug 2008 10:30:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSBw9-0003Dq-8o
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:30:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSBw7-0003D7-0c
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:30:24 -0400
Received: from [199.232.76.173] (port=35647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSBw6-0003D4-R1
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:30:22 -0400
Received: from aybabtu.com ([69.60.117.155]:56496)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSBw6-0006oK-KU
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:30:22 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSBoJ-0002XM-1n
	for grub-devel@gnu.org; Sun, 10 Aug 2008 16:22:19 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSBuz-0007KX-KL
	for grub-devel@gnu.org; Sun, 10 Aug 2008 16:29:13 +0200
Date: Sun, 10 Aug 2008 16:29:13 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080810142913.GB27953@thorin>
References: <ca0f59980808100452u505cdc67x9a377929d96f3894@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808100452u505cdc67x9a377929d96f3894@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Split of raid scan code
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
X-List-Received-Date: Sun, 10 Aug 2008 14:30:25 -0000

On Sun, Aug 10, 2008 at 07:52:22PM +0800, Bean wrote:
>  	kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c 	\
>  	kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c	\
> +	disk/mdraid.c \

Perhaps it'd be a good idea to take the opportunity to add a "linux" prefix
there to indicate it's a Linux-specific feature, and call it
disk/linux_mdraid.c or so.

Btw, how does this affect grub-install / update-grub ?  Both currently detect
RAID by using grub-probe -t abstraction, and load raid.mod when necessary.
Maybe with your patch they will need some adjustment.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


