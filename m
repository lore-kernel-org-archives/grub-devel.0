Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtfCv-000082-Aw
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 04:41:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtfCs-00005w-OS
	for grub-devel@gnu.org; Wed, 07 May 2008 04:40:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtfCr-000050-Q4
	for grub-devel@gnu.org; Wed, 07 May 2008 04:40:58 -0400
Received: from [199.232.76.173] (port=44997 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtfCr-0008W8-AQ
	for grub-devel@gnu.org; Wed, 07 May 2008 04:40:57 -0400
Received: from [92.240.234.41] (helo=norkia.kexik.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <lkundrak@v3.sk>) id 1JteqR-0000ta-7C
	for grub-devel@gnu.org; Wed, 07 May 2008 04:17:47 -0400
Received: from [172.31.2.158] (hell.lan [89.102.4.189])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: lkundrak@v3.sk)
	by norkia.kexik.net (Postfix) with ESMTP id 22E3C70CD7
	for <grub-devel@gnu.org>; Wed,  7 May 2008 10:17:41 +0200 (CEST)
From: Lubomir Rintel <lkundrak@v3.sk>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080506151042.GF23773@thorin>
References: <1210072217.2773.75.camel@localhost.localdomain>
	<20080506151042.GF23773@thorin>
Content-Type: text/plain
Date: Wed, 07 May 2008 10:16:42 +0200
Message-Id: <1210148202.2773.93.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GDB Macros to ease debugging modules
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
X-List-Received-Date: Wed, 07 May 2008 08:40:59 -0000

On Tue, 2008-05-06 at 17:10 +0200, Robert Millan wrote:
> On Tue, May 06, 2008 at 01:10:17PM +0200, Lubomir Rintel wrote:
> > +# GRUB  --  GRand Unified Bootloader
> > +# Copyright (C) 2003,2004,2005,2006,2007,2008  Free Software Foundation, Inc.
> 
> Where does this code originate?  I don't recall seeing any perl in GRUB
> before.  GDB maybe?

I just blindly copied that and forgot to adjust the years. It is my
original work. Fixed.

-- 
Lubomir Rintel (Was: Kundrak)
http://v3.sk/~lkundrak/



