Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JImUY-0002Nj-GV
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 09:58:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JImUX-0002Ne-5I
	for grub-devel@gnu.org; Sat, 26 Jan 2008 09:58:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JImUU-0002NR-Or
	for grub-devel@gnu.org; Sat, 26 Jan 2008 09:58:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JImUU-0002NO-Jx
	for grub-devel@gnu.org; Sat, 26 Jan 2008 09:58:42 -0500
Received: from wa-out-1112.google.com ([209.85.146.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tsahmarco@gmail.com>) id 1JImUU-0004hq-GO
	for grub-devel@gnu.org; Sat, 26 Jan 2008 09:58:42 -0500
Received: by wa-out-1112.google.com with SMTP id k34so2272428wah.10
	for <grub-devel@gnu.org>; Sat, 26 Jan 2008 06:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=uPPv5A5WzEClDi39DnI4S72Ym411bIOlVmcUN76PRrE=;
	b=CtBc3TaTTEv+XIV6DUjX1HIrvQxykW78gVbdvRY3avlaxP09YbFwA+hjHCuA7qGJO5zW+FrWXkLZD/fgq4RUDdp1PZ6GJoXUYo5wmdmbAhU6JcG/da8qtelaW/2SdRwIsT8LnGj3VgaBzMJPr0A/LMyiHxRd7RXW2jgkzzPQdVE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=YLh4Y1e5HLQP3cDlt2u7G6PUSIYfdOXJbO3anL1URpeSRJC/xhKl/H9j9uHQ2HaxTb9WFE4GcGyWB+Nj1RcVc9SCFUg6IOIfbQwP5gGyD6mqB9xmGbBTiC856f4iIdUwL9fgi55caQa02xeb5BsNXxziYgwoW3RFDped76+3WJM=
Received: by 10.114.80.4 with SMTP id d4mr3810225wab.44.1201359521175;
	Sat, 26 Jan 2008 06:58:41 -0800 (PST)
Received: by 10.114.200.11 with HTTP; Sat, 26 Jan 2008 06:58:41 -0800 (PST)
Message-ID: <23dcc150801260658u1b81dd13w9ff3eb2b8ca55ea3@mail.gmail.com>
Date: Sat, 26 Jan 2008 16:58:41 +0200
From: "tsah marco" <tsahmarco@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <23dcc150801260648i32e06160k4c1d46af85ab3bd5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <23dcc150801260648i32e06160k4c1d46af85ab3bd5@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: install grub problem with scsi usb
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
X-List-Received-Date: Sat, 26 Jan 2008 14:58:45 -0000

 Hi all,

 help is needed  ?

 I am trying to install grub on usb inorder to load linux from grub,
 when i am connecting the usb i see that sg2 is added to /dev,(with dmesg)

 the usb is empty, so i will add /boot/grub/stage1 and stage2 and fat_stage1_5,
 then i will enter grub shell and do
 -find /boot/grub/stage1
 (hd0,1)

 only the Hard disk will be shown the sg2 will not appear,
 I don't understand why ?
 any one knows why? because i can't continue

 thanks and regards
 Tsah




-- 
Tsah
Marco
Cel - 972-54-5414357
Home - 972-774240642
Fax - 972-77-4240642


