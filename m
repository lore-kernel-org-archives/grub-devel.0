Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4Ibl-0005wX-UB
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 06:56:13 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4Ibi-0005tt-Az
	for grub-devel@gnu.org; Fri, 19 Mar 2004 06:56:10 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4IbB-0005lu-FD
	for grub-devel@gnu.org; Fri, 19 Mar 2004 06:56:08 -0500
Received: from [213.228.0.62] (helo=postfix4-1.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B4Ib8-0005jb-Nj
	for grub-devel@gnu.org; Fri, 19 Mar 2004 06:55:34 -0500
Received: from openbrick.enbug.org (boitelle-1-82-66-127-114.fbx.proxad.net
	[82.66.127.114])
	by postfix4-1.free.fr (Postfix) with ESMTP id 441BCD6B96
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 12:55:23 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by openbrick.enbug.org (Postfix) with ESMTP id 55B9F177500
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 14:55:40 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 19 Mar 2004 12:58:24 +0100
User-Agent: KMail/1.5.3
References: <4059603F.2080507@ciam.ru> <200403191116.22404.okuji@enbug.org>
	<405AD30D.7060405@ciam.ru>
In-Reply-To: <405AD30D.7060405@ciam.ru>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200403191258.24106.okuji@enbug.org>
Subject: Re: GRUB2 hangs on boot from floppy
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Mar 2004 11:56:11 -0000

On Friday 19 March 2004 12:01, Sergey Matveychuk wrote:
> I installed bochs about a half year ago. But I couldn't to learn how
> can I debug grub with it.

Bochs is very convenient for debugging GRUB, so please study how to use 
it. :)

Basically, you just need to make a config file for bochs, based on a 
sample config file, and run bochs. And, you will know if your problem 
is hardware-specific or not.

Regards,
Okuji



