Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dr5Wk-0002rl-1c
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2005 22:57:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dr5Wb-0002n0-HS
	for grub-devel@gnu.org; Fri, 08 Jul 2005 22:57:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dr5WS-0002hg-07
	for grub-devel@gnu.org; Fri, 08 Jul 2005 22:56:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dr5WR-0002fn-Ro
	for grub-devel@gnu.org; Fri, 08 Jul 2005 22:56:55 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dr5WI-00005o-2H
	for grub-devel@gnu.org; Fri, 08 Jul 2005 22:56:46 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 1FE4CFE99347
	for <grub-devel@gnu.org>; Sat,  9 Jul 2005 04:49:39 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	9 Jul 05 02:49:38 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 9 Jul 2005 04:49:23 +0200
User-Agent: KMail/1.7.2
References: <42CE01B6.8050306@iinet.net.au>
	<200507080739.45861.okuji@enbug.org>
	<42CE23D4.2060202@iinet.net.au>
In-Reply-To: <42CE23D4.2060202@iinet.net.au>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507090449.24206.okuji@enbug.org>
Subject: Re: Update Multiboot spec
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
X-List-Received-Date: Sat, 09 Jul 2005 02:57:11 -0000

On Friday 08 July 2005 08:57, James Buchanan wrote:
> I'd be glad to help if I can.  I'm working on some GRUB-2 code at the
> moment, studying it and trying to figure out some video card stuff.

I think we need to list up what information must be passed by a boot loader on 
every architecture and each architecture first. I made two new pages on the 
wiki:

http://www.autistici.org/grub/moin.cgi/MultibootRequirements
http://www.autistici.org/grub/moin.cgi/MultibootIdeas

Feel free to edit these pages.

I think some survey is required. It would be worth checking how existing 
systems deal with each architecture (such as Linux, NetBSD and L4KA).

Okuji


