Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FuUmi-0001uU-7w
	for mharc-grub-devel@gnu.org; Sun, 25 Jun 2006 09:36:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FuUmg-0001uA-Of
	for grub-devel@gnu.org; Sun, 25 Jun 2006 09:36:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FuUme-0001rv-M4
	for grub-devel@gnu.org; Sun, 25 Jun 2006 09:36:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FuUme-0001rs-H5
	for grub-devel@gnu.org; Sun, 25 Jun 2006 09:36:16 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FuUyJ-0002xB-9C
	for grub-devel@gnu.org; Sun, 25 Jun 2006 09:48:19 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id A87FC3C95E474
	for <grub-devel@gnu.org>; Sun, 25 Jun 2006 17:21:42 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 3871E3C95E473
	for <grub-devel@gnu.org>; Sun, 25 Jun 2006 17:21:42 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 25 Jun 2006 15:36:12 +0200
User-Agent: KMail/1.8.2
References: <622834765@web.de>
In-Reply-To: <622834765@web.de>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606251536.13418.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.244925, version=0.17.2
Subject: Re: initrd in menu and command line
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
X-List-Received-Date: Sun, 25 Jun 2006 13:36:18 -0000

On Sunday 25 June 2006 14:48, Christian Demmer wrote:
> I have the same problem as mentioned earlier regarding initrd:
>
> If I place initrd in the grub.cfg file, it will not be loaded. Using the
> command line, I can easily boot my system:

It is not the same problem, if you can boot it from the command line.

> Athlon XP with 1 GB memory booting of the first IDE drive, /dev/hda1 aka.
> hd0,0 is grub's root and linux /boot, /dev/hda2 aka. hd0,1 is linux root
>
> My grub.cfg:
>
> set timeout=3
> set default

Here is an error. You should put "set default=0". Currently, the scripting 
engine is very fragile with an error.

> menuentry "Linux" {
> linux /vmlinuz quiet root=/dev/hda2
> initrd /initrd
> }

Okuji


