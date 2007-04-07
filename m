Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HaAw8-0006g6-SH
	for mharc-grub-devel@gnu.org; Sat, 07 Apr 2007 09:26:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HaAw7-0006eT-Cn
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:26:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HaAw6-0006eG-Vp
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:26:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HaAw6-0006eD-MH
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:26:34 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HaAsU-00077h-SR
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:22:51 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id E5DD73CEC3C6E
	for <grub-devel@gnu.org>; Sat,  7 Apr 2007 19:09:57 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B99633CEC3C65
	for <grub-devel@gnu.org>; Sat,  7 Apr 2007 19:09:57 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 7 Apr 2007 15:22:45 +0200
User-Agent: KMail/1.8.2
References: <84ad660e0704011402x5f50f82ah332596dd6cfd7724@mail.gmail.com>
In-Reply-To: <84ad660e0704011402x5f50f82ah332596dd6cfd7724@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200704071522.45548.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: grub 1.95-4 on mac intel mini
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
X-List-Received-Date: Sat, 07 Apr 2007 13:26:35 -0000

On Sunday 01 April 2007 23:02, rob wilco wrote:
> I upgraded the mac mini firmware and installed boot camp. So now I
> guess grub can use the MBR emulation mode.

Yes, if it is compiled for "pc" but not for "efi". If you compile GRUB for 
"efi", GRUB uses the native API of EFI.

> The disk is now partitioned with a /boot (ext2), a / (ext2) and a swap.
> Ultimately I would like to partition only / on lvm and a swap, and boot on
> lvm.

I don't know if it is really possible. I heard that you need to keep a hidden 
partition at the beginning of a disk, which contains some EFI modules.

> At the end of the debian installation, I install grub 0.97 which does not
> work on its own. But it is convenient to do this step anyway so that
> /boot/grub is created and especially the file device.map.
>
> Then, I switch to a console, add the unstable respository to my package
> repository list and install grub2 (1.95-4) and refit on the system.
>
> With gptsync from refit, I try to sync the gpt but I get a message saying
> there is no GTP found so no need to resync (!?)

This sounds dangerous to me. But I don't know refit well. It would be better 
to ask the maintainer.

> Now with grub-probe I try "grub-probe -t fs", "grub-probe -t device" and
> "grub-probe -t drive" (verbose but no error, output seems OK to me)
>
> Then I recreate a core.img: "grub-mkimage -o /boot/grub/core.img pc ext2
> lvm _chain" and installs grub into the MBR with "grub-setup -r '(hd0,2)'
> '(hd0)'" (verbose but no error).

I don't know if this works correctly. The problem is that grub-setup might 
embed "diskboot" into right after the MBR, and if this happens, it might 
overwrite a GPT partition table, if you still have it. I haven't confirmed if 
this can really happen, though.

> I you have any hints on what to do, check or try, I would be happy to read
> it.

Please check if you have GPT or not. For instance, if you launch parted, 
parted can tell you what kind of partition map is in use.

Okuji


