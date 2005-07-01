Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DoOM9-0006CL-UB
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2005 12:27:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DoOM7-0006AZ-RU
	for grub-devel@gnu.org; Fri, 01 Jul 2005 12:27:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DoOKY-0005oI-P1
	for grub-devel@gnu.org; Fri, 01 Jul 2005 12:25:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DoOKW-0005cm-D5
	for grub-devel@gnu.org; Fri, 01 Jul 2005 12:25:28 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DoOHL-0004Ca-1K
	for grub-devel@gnu.org; Fri, 01 Jul 2005 12:22:11 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 516E7FA39CEF
	for <grub-devel@gnu.org>; Fri,  1 Jul 2005 18:16:50 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=[::1]) by ASSP-nospam ;
	1 Jul 05 16:16:50 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 1 Jul 2005 18:16:51 +0200
User-Agent: KMail/1.7.2
References: <42C410AE.1030707@linbox.com> <871x6iq0f1.fsf@student.han.nl>
	<42C53A74.4090202@linbox.com>
In-Reply-To: <42C53A74.4090202@linbox.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507011816.51627.okuji@enbug.org>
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
X-List-Received-Date: Fri, 01 Jul 2005 16:27:08 -0000

Hello Ludovic,

On Friday 01 July 2005 14:43, Ludovic Drolez wrote:
> Marco Gerards wrote:
> > I think it is not possible for us to use syslinux/isolinux code I
> > think.  For GRUB the copyrights need to be assigned to the FSF before
> > a patch can be applied.
>
> !?!?!?

I am afraid that Marco misunderstood this.

We prefer assigning copyright to the FSF, but this does not mean that we may 
not use others' code. The important thing is that we must carefully treat who 
owns which code, so we must separate code into different files when we reuse 
code written for other projects.

This is only _my preference_, but I would like to keep critical parts of GRUB 
owned solely by the FSF. So, for example, I do not care about the copyright 
of a filesystem very much, but I do care about the copyright of bootstrap 
code.

In the case of the A20, I'm not sure how I want to implement it. It is not 
that bad to use syslinux code, because we have our own alternative. However, 
this code is very critical, and I prefer writing our own code. After all, my 
opinion looks like the same as Marco. :p

> There's no such requirement in the GNU GPL ! (and syslinux is GPLed)
> 
> If collaborative work is impossible with grub, then grub is not licensed
> under the GPL.

This is not related to GPL. GPL is just a license. It does not define how a 
project should be managed.

Okuji


