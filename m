Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dsz3E-0002gV-Q7
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2005 04:26:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dsz2g-0002aZ-Rg
	for grub-devel@gnu.org; Thu, 14 Jul 2005 04:26:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dsz2b-0002Yn-Tc
	for grub-devel@gnu.org; Thu, 14 Jul 2005 04:25:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dsz2a-0002YE-4a
	for grub-devel@gnu.org; Thu, 14 Jul 2005 04:25:56 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dsz8D-0006UP-Jb
	for grub-devel@gnu.org; Thu, 14 Jul 2005 04:31:45 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 6BB5DFEFF2FA
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 10:23:28 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=[::1]) by ASSP-nospam ;
	14 Jul 05 08:23:28 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 14 Jul 2005 10:23:10 +0200
User-Agent: KMail/1.7.2
References: <42D41C13.7060409@yahoo.fr> <87wtnu8y71.fsf@student.han.nl>
In-Reply-To: <87wtnu8y71.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507141023.10637.okuji@enbug.org>
Subject: Re: [FILE] Tune generation tool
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
X-List-Received-Date: Thu, 14 Jul 2005 08:26:28 -0000

On Wednesday 13 July 2005 18:31, Marco Gerards wrote:
> > Here is the source of a little tool to generate tunes for Grub 2 play
> > command.
> > Quick coded, could be more powerful but I'm not sure it's worth the work.
> >
> > I'm not sure if it should enter the cvs, too. And if it does, where ?
>
> Perhaps `contrib/util/i386/' or so?

Nope. Please use the directory util for any utility. For the module, please 
create a new directory. I prefer "fun" to "contrib", as that is more 
explicit.

Okuji


