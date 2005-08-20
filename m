Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E6M52-0000ht-7c
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2005 01:39:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E6M50-0000hE-7s
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:39:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E6M4y-0000gM-7O
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:39:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E6M4y-0000gA-2M
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:39:40 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E6Lzk-0007N9-VP
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:34:17 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id E4A91FFC1FE0
	for <grub-devel@gnu.org>; Sat, 20 Aug 2005 07:34:10 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	20 Aug 05 05:34:10 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 20 Aug 2005 07:32:50 +0200
User-Agent: KMail/1.7.2
References: <20050819221835.62269.qmail@web35314.mail.mud.yahoo.com>
In-Reply-To: <20050819221835.62269.qmail@web35314.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508200732.51203.okuji@enbug.org>
Subject: Re: [PATCH] x86_64 again (related with my previous topics)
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
X-List-Received-Date: Sat, 20 Aug 2005 05:39:42 -0000

On Saturday 20 August 2005 00:18, Ruslan Nikolaev wrote:
> First of all I want to say that all things I said are related with x86_64.
> x86_64 implements 48-bit virtual address space. As AMD writes the bits from
> 64 to 48 (or implementation limit) should be all ones or all zeros. In that
> case with have "sign-extended" address.

Yes, but this is all about the virtual address, isn't this? GRUB deals with 
the physical address of an ELF object, so I don't think GRUB should care 
about this.

Okuji


