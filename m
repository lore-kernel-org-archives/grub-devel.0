Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DEzZK-0004HN-4x
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2005 19:54:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DEzZC-0004Et-62
	for grub-devel@gnu.org; Fri, 25 Mar 2005 19:54:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DEzZ2-00049J-LT
	for grub-devel@gnu.org; Fri, 25 Mar 2005 19:54:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DEzZ2-000477-56
	for grub-devel@gnu.org; Fri, 25 Mar 2005 19:54:08 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DEzCs-0006Ac-LG
	for grub-devel@gnu.org; Fri, 25 Mar 2005 19:31:14 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 37DDAFF1F701
	for <grub-devel@gnu.org>; Sat, 26 Mar 2005 01:31:14 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	26 Mar 05 00:31:14 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 26 Mar 2005 01:31:13 +0100
User-Agent: KMail/1.7.1
References: <423173E6.2070602@auto.ucl.ac.be> <4243D51F.6090604@auto.ucl.ac.be>
	<877jjwszdh.fsf@student.han.nl>
In-Reply-To: <877jjwszdh.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200503260131.13735.okuji@enbug.org>
Subject: Re: network support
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
X-List-Received-Date: Sat, 26 Mar 2005 00:54:21 -0000

On Friday 25 March 2005 01:07 pm, Marco Gerards wrote:
> > Probing for the config here means looking for a dhcp server, obtaining
> > an IP address, the gateway and the next-server. It does not yet look
> > for the dhcp option-150 for the menu.
>
> Okuji, I have seen a discussion about this option 150 on bug-grub.
> How should this work for GRUB 2?

As Ted Lemon suggested, a vendor excapsulated option is a clean solution. And, 
we should use a vendor class identifier to request such an option. This would 
be safer especially when PXE is used. Since GRUB 2 has no compatibility 
issue, GRUB 2 may not need to use 150 at all.

But I don't decide how to do for GRUB Legacy yet. I might want to insist on 
keeping the usage of 150, simply because I am not willing to work on GRUB 
Legacy.

Okuji


