Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWdoD-0003eP-Gg
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2007 15:27:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWdoB-0003Wu-3B
	for grub-devel@gnu.org; Wed, 28 Mar 2007 15:27:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWdoA-0003TR-1G
	for grub-devel@gnu.org; Wed, 28 Mar 2007 15:27:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWdo9-0003TB-Tg
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:27:45 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HWdle-0004Dd-A8
	for grub-devel@gnu.org; Wed, 28 Mar 2007 15:25:10 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 8A0B93CF23078
	for <grub-devel@gnu.org>; Thu, 29 Mar 2007 01:08:04 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0E8453CEF9F34
	for <grub-devel@gnu.org>; Thu, 29 Mar 2007 01:08:04 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 28 Mar 2007 20:25:06 +0100
User-Agent: KMail/1.8.2
References: <000001c7714d$8b841c60$030010ac@temjin>
In-Reply-To: <000001c7714d$8b841c60$030010ac@temjin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200703282125.06774.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000821, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: I write a patch for Japanese NEC i386 old computers.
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
X-List-Received-Date: Wed, 28 Mar 2007 19:27:47 -0000

On Wednesday 28 March 2007 17:27, Hitoshi Ozeki wrote:
> 1. name of architecture.
>
> In Japan, The 'PC-98' means the NEC PC-9800 series and its compatible
> machines.
> But, In the other country, 'PC98' means a hardware standard set by
> Microsoft and
> a consortium of hardware manufacturers.
> I afraid to mistake, so named as 'NEC98'. But, I do not have a intent to
> persist this name.

It is very difficult to say what name is appropriate. As far as I know, there 
is no consensus about this. FreeBSD uses "pc98", but I guess this is only 
because 386BSD(98) used "pc98", which was probably named by Ishii-san or 
Kojima-san.

Uhmm, very difficult. You are right, PC98 might be a bit confusing for some 
people. But NEC98 is unusual to me, and it sounds like excluding Epson's 
models.

For now, I prefer "pc98", because it is at least consistent with FreeBSD.

> 2. sharing of code with PC's.
>
> Sharing of code with PC's bring me several problems.
> Firstly, In this time, My patch includes a lot of PC's code. But amount of
> the PC-9800 depended code will increase.

Good point. If you think it is hard to share code, please don't try to share 
too much. Something I really want to avoid is to use a lot of cpp 
conditionals, only to share code.

> Secondaly, when changes PC's depended code, PC-9800 code shuld change also.
> I think GRUB2 is next generation
> of GRUB, not on the stable.

Yes, but I don't think it will change radically. I would like to change the 
way of reserving memory for GRUB, but this change should not affect so much.

> 4. Wish to discuss.
>
> * Support of different sector-sizes, MO(Magneto Optical) disk uses
> 512/1024/2048 b/s(bytes per sector).
>   CD-ROM uses 2048 b/s, FD of formatted by PC-9800 series often uses 1024
> b/s, Old OS uses 256/128 b/s.

I think there are two different ways to address this issue. One way is to use  
variable sector size. This looks elegant, but this affects the disk device 
API very much. The other is to use fixed sector size, as it is for now, but 
align boundaries at a device driver level. The latter way is used for GRUB 
Legacy to support CDROM, and it works well.

I don't know which way is better. What do you think?

> * When doing 'chainloader' command, the all disk devices cannot use via
> 'dev.c',
>   because of doing 'grub_loader_unload_func'  on 'grub_loader_set'.
>   I think it is disirable to do 'grub_loader_unload_func' on 'grub_*_boot'.

Could you elaborate on why this is bad?

Okuji


