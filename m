Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D6brA-0003dT-Ta
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2005 16:58:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D6br3-0003ZM-N2
	for grub-devel@gnu.org; Wed, 02 Mar 2005 16:58:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D6br1-0003YC-Pg
	for grub-devel@gnu.org; Wed, 02 Mar 2005 16:58:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D6br1-0003Y9-LJ
	for grub-devel@gnu.org; Wed, 02 Mar 2005 16:58:03 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D6bYa-00027a-9t
	for grub-devel@gnu.org; Wed, 02 Mar 2005 16:39:00 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 8A782FF0B4CF
	for <grub-devel@gnu.org>; Wed,  2 Mar 2005 22:38:58 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	2 Mar 05 21:38:58 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 2 Mar 2005 22:40:37 +0100
User-Agent: KMail/1.7.1
References: <42130AAA.7030500@omniflux.com>
	<200503022201.24046.okuji@enbug.org>
	<87mztloibp.fsf@student.han.nl>
In-Reply-To: <87mztloibp.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200503022240.37640.okuji@enbug.org>
Subject: Re: fs/fat.c assumes that 0UL is the same for 32bit and 64bit archs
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
X-List-Received-Date: Wed, 02 Mar 2005 21:58:11 -0000

On Wednesday 02 March 2005 22:20, Marco Gerards wrote:
> Because this seems to be the only way to fix this problem, I don't
> think there are copyright issues and the patch can be applied. 
> Right?

How about this instead of 0xffffffff:

~((grub_uint32_t) 0)

I don't know which is better.

You don't have to care about the copyright, because the change is very 
small.

Okuji


