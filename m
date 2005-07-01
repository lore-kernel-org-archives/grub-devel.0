Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DoPO5-0001KE-Fs
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2005 13:33:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DoPKC-0000TD-9i
	for grub-devel@gnu.org; Fri, 01 Jul 2005 13:29:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DoPJt-0000Fm-Nc
	for grub-devel@gnu.org; Fri, 01 Jul 2005 13:28:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DoPJs-0000Cg-LP
	for grub-devel@gnu.org; Fri, 01 Jul 2005 13:28:52 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DoPHo-0004S0-6y
	for grub-devel@gnu.org; Fri, 01 Jul 2005 13:26:44 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 1A9BDFA39CEF
	for <grub-devel@gnu.org>; Fri,  1 Jul 2005 19:21:24 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=[::1]) by ASSP-nospam ;
	1 Jul 05 17:21:23 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 1 Jul 2005 19:21:25 +0200
User-Agent: KMail/1.7.2
References: <42C410AE.1030707@linbox.com> <200507011816.51627.okuji@enbug.org>
	<42C576EC.1090908@linbox.com>
In-Reply-To: <42C576EC.1090908@linbox.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507011921.25504.okuji@enbug.org>
Subject: Re: Broken A20 gate handling (about GPL)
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
X-List-Received-Date: Fri, 01 Jul 2005 17:33:12 -0000

On Friday 01 July 2005 19:01, Ludovic Drolez wrote:
> Yes this code is critical, as you see flaws in this code makes grub
> unusable on new PCs (freeze without *any* error message). Since it's the
> most critical part of grub, why simply not use the most stable code
> available for A20 handling: the linux kernel ?

Because I do not trust the copyright management in Linux at all.

You must understand that we are volunteers. We very much prefer not being sued 
to taking risk only for your computer. You say "new PCs", but this wording is 
too brave. It is only with the braindead Compaq computer.

> Moreover, IMHO, it makes no sense trying to rewrite such low level
> functions, since there are not hundreds ways of writing it !

So? Does anything prevent you from writing your own code?

Okuji


