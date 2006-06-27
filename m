Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fv7AU-0006wh-M9
	for mharc-grub-devel@gnu.org; Tue, 27 Jun 2006 02:35:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fv7AS-0006vg-2r
	for grub-devel@gnu.org; Tue, 27 Jun 2006 02:35:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fv7AQ-0006vT-Ok
	for grub-devel@gnu.org; Tue, 27 Jun 2006 02:35:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fv7AQ-0006vQ-KV
	for grub-devel@gnu.org; Tue, 27 Jun 2006 02:35:22 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fv7MT-0000Ta-6M
	for grub-devel@gnu.org; Tue, 27 Jun 2006 02:47:49 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 25CC83C9697AE
	for <grub-devel@gnu.org>; Tue, 27 Jun 2006 10:21:30 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id AED173C9697AD
	for <grub-devel@gnu.org>; Tue, 27 Jun 2006 10:21:29 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 27 Jun 2006 08:35:15 +0200
User-Agent: KMail/1.8.2
References: <87hd2766b6.wl%jeroen@vrijschrift.org>
In-Reply-To: <87hd2766b6.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606270835.16320.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.088869, version=0.17.2
Subject: Re: Branch for my Google SOC RAID and LVM work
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
X-List-Received-Date: Tue, 27 Jun 2006 06:35:24 -0000

On Monday 26 June 2006 21:54, Jeroen Dekkers wrote:
> I just created a CVS branch ("google-soc2006") withthe work I've done
> so far for my Google SoC project.

Excellent!

> The next thing I'm going to work on is adding support for RAID devices
> in grub-setup. It should automatically detect whether /boot is on a
> RAID device and set everything up accordingly when this is the case.

I think you will have to extend the block list in diskboot in order to support 
RAID0 and some others, because diskboot assumes that it reads only from a 
single drive at the moment. Also, you will have to think how to set a boot 
drive correctly. Well, I guess you know all of these already. :)

Thanks,
Okuji


