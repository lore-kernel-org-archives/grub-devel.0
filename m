Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HaB3r-0000wm-2G
	for mharc-grub-devel@gnu.org; Sat, 07 Apr 2007 09:34:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HaB3p-0000wL-FS
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:34:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HaB3o-0000w9-Vf
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:34:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HaB3o-0000w6-Qr
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:34:32 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HaB0D-00088D-2v
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:30:49 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 2F8A23CEC3C6E
	for <grub-devel@gnu.org>; Sat,  7 Apr 2007 19:17:56 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0B58E3CEC3C65
	for <grub-devel@gnu.org>; Sat,  7 Apr 2007 19:17:56 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 7 Apr 2007 15:30:43 +0200
User-Agent: KMail/1.8.2
References: <84ad660e0704060327h2951a2day8d44eb2d55d00dee@mail.gmail.com>
In-Reply-To: <84ad660e0704060327h2951a2day8d44eb2d55d00dee@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200704071530.43693.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.004079, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: roles of grub-install and grub-setup?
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
X-List-Received-Date: Sat, 07 Apr 2007 13:34:34 -0000

On Friday 06 April 2007 12:27, rob wilco wrote:
> I want to boot a system laying on lvm, on an intel mac mini, I used :
>
> # grub-mkimage -o /boot/grub/core.img pc lvm ext2
>
> Q1 : Are the cited modules sufficient? Does the 'pc' module means someting
> like BIOS or MBR partition table?

The pc module provides support for PC-type (DOS-compatible) partition map.

I cannot tell you if they are enough. I myself didn't play legacy boot very 
much.

> Q2 : What is the difference between grub-install and grub-setup? What is
> their respective role?

grub-setup is a low-level tool to set up GRUB to be bootable. grub-install is 
a wrapper script to provide an easier interface to install GRUB. Normally, 
you should want to use grub-install.

Okuji


