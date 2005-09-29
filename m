Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EL4Kv-00030V-AH
	for mharc-grub-devel@gnu.org; Thu, 29 Sep 2005 15:44:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EL4Km-0002ta-Fo
	for grub-devel@gnu.org; Thu, 29 Sep 2005 15:44:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EL4Ki-0002qg-Vy
	for grub-devel@gnu.org; Thu, 29 Sep 2005 15:44:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EL4Ki-0002q4-Nz
	for grub-devel@gnu.org; Thu, 29 Sep 2005 15:44:44 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EL4Jr-0004Cg-Nv
	for grub-devel@gnu.org; Thu, 29 Sep 2005 15:43:51 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 7AF933C009648
	for <grub-devel@gnu.org>; Fri, 30 Sep 2005 00:06:21 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	29 Sep 05 22:06:21 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 29 Sep 2005 21:43:49 +0200
User-Agent: KMail/1.7.2
References: <874q861b0z.fsf@student.han.nl>
	<200509290112.15925.okuji@enbug.org>
	<87mzlv1zjh.fsf@student.han.nl>
In-Reply-To: <87mzlv1zjh.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200509292143.49559.okuji@enbug.org>
Subject: Re: AFFS support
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
X-List-Received-Date: Thu, 29 Sep 2005 19:44:51 -0000

On Thursday 29 September 2005 08:47 pm, Marco Gerards wrote:
> Could you please describe the slowness and where it occurs and where
> it does not?  Perhaps it is something I could improve.

I'm not sure if this is specific to XFS, but grub-emu with a real disk is very 
slow. For example, when I use "ls /etc", I can see that each filename is 
printed, one by one. It's like the disk cache is not used at all.

Okuji


