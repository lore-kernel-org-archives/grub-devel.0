Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NacEf-0005jz-3P
	for mharc-grub-devel@gnu.org; Thu, 28 Jan 2010 16:49:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NacEd-0005j2-JC
	for grub-devel@gnu.org; Thu, 28 Jan 2010 16:49:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NacEc-0005iI-9S
	for grub-devel@gnu.org; Thu, 28 Jan 2010 16:49:07 -0500
Received: from [199.232.76.173] (port=52449 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NacEb-0005iF-Vz
	for grub-devel@gnu.org; Thu, 28 Jan 2010 16:49:06 -0500
Received: from mail.sigmos.de ([89.28.140.11]:43483)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chris@ilovelinux.de>) id 1NacEX-0006Vx-3k
	for grub-devel@gnu.org; Thu, 28 Jan 2010 16:49:01 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.sigmos.de (Postfix) with ESMTP id 4914113182D9
	for <grub-devel@gnu.org>; Thu, 28 Jan 2010 22:48:54 +0100 (CET)
Received: from mail.sigmos.de ([127.0.0.1])
	by localhost (mail.sigmos.de [127.0.0.1]) (amavisd-maia, port 10024)
	with ESMTP id 30082-05 for <grub-devel@gnu.org>;
	Thu, 28 Jan 2010 22:48:54 +0100 (CET)
Received: from chris.localnet (e183144096.adsl.alicedsl.de [85.183.144.96])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: chris@ilovelinux.de)
	by mail.sigmos.de (Postfix) with ESMTP id CBEA113182D8
	for <grub-devel@gnu.org>; Thu, 28 Jan 2010 22:48:53 +0100 (CET)
From: Christian Schmitt <chris@ilovelinux.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Thu, 28 Jan 2010 22:48:52 +0100
User-Agent: KMail/1.13.0 (Linux/2.6.32-gentoo-r2; KDE/4.3.95; x86_64; ; )
References: <201001271036.41690.chris@ilovelinux.de>
In-Reply-To: <201001271036.41690.chris@ilovelinux.de>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Message-Id: <201001282248.52403.chris@ilovelinux.de>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] grub-install PPC fixes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Jan 2010 21:49:07 -0000

Hello,

I'm sorry for not supplying a proper Changelog directly. Well, here it goes:

2010-01-28  Christian Schmitt  <chris@ilovelinux.de>

        * util/ieee1275/grub-install.in: fix the nvsetenv call to actually 
write the boot device to NVRAM. It did not produce an error but nothing was 
written. Now it is also in accordance with the nvsetenv 	manpage.
Do not hardcode ofpathname and nvsetenv paths as these can be different 		
on some systems.



On Wednesday 27 January 2010 10:36:41 Christian Schmitt wrote:
> Hello,
> 
> the latest trunk version of Grub works now nicely on my PPC machine,
> however, grub-install needs some fixes. The following patch changes the
> hardcoded ofpathname and nvsetenv paths to something more flexible.
> The most important change however ist that the script now passes the "boot-
> device" variable properly to nvsetenv. The old version did not produce an
> error, but the change was not written to nvram.
> 
> I hope this patch gets applied.
> 
> Changelog:
> "util/ieee1275/grub-install.in: do not hardcode ofpathname and nvsetenv
> paths and fix nvsetenv call to actually write the boot device to NVRAM"
> 
> Cheers,
> Chris


