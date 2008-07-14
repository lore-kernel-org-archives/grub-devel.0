Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIRKu-0002ic-MY
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2008 12:55:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIRKt-0002hF-0J
	for grub-devel@gnu.org; Mon, 14 Jul 2008 12:55:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIRKq-0002f1-QY
	for grub-devel@gnu.org; Mon, 14 Jul 2008 12:55:38 -0400
Received: from [199.232.76.173] (port=40343 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIRKq-0002eo-Ma
	for grub-devel@gnu.org; Mon, 14 Jul 2008 12:55:36 -0400
Received: from mailout03.t-online.de ([194.25.134.81]:60700)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1KIRKq-0005ye-BH
	for grub-devel@gnu.org; Mon, 14 Jul 2008 12:55:36 -0400
Received: from fwd32.aul.t-online.de by mailout03.sul.t-online.de with smtp 
	id 1KIRKn-0003Yu-04; Mon, 14 Jul 2008 18:55:33 +0200
Received: from [10.3.2.2]
	(VbSwi2ZcQhoNts2WkD4PXSEfDzAoEYWjfEZlr0ZTyB5HC2V-vvhhkee7t6a5hljguv@[217.235.194.33])
	by fwd32.aul.t-online.de
	with esmtp id 1KIRKc-0o1nfs0; Mon, 14 Jul 2008 18:55:22 +0200
Message-ID: <487B84FC.7050700@t-online.de>
Date: Mon, 14 Jul 2008 18:55:24 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.11) Gecko/20071128 SeaMonkey/1.1.7
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1216040584.9995.52.camel@dv>
In-Reply-To: <1216040584.9995.52.camel@dv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: VbSwi2ZcQhoNts2WkD4PXSEfDzAoEYWjfEZlr0ZTyB5HC2V-vvhhkee7t6a5hljguv
X-TOI-MSGID: 7adfff45-e01e-4161-9422-81b4fd0acd43
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Next release?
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
X-List-Received-Date: Mon, 14 Jul 2008 16:55:39 -0000

Pavel Roskin wrote:
> Hello!
>
> Now that we have lzma compression, we should probably consider making
> another release in a week or two.
>
> Before it happens, I'd like to add a configure test for working target
> compiler, so that users of pure x86_64 machines are not surprised by a
> message that "start" and "_start" are not found.
>
> By the way, that check could be generalized to allow more symbols, such
> as "Ltext0" on Cygwin.  It would be great if GRUB 1.97 compiled on
> Cygwin out-of-box.  Cygwin lacked some lzo development files, but we
> don't need them anymore.
>   

Thanks for considering Cygwin support for the next release.

The first (and last) grub package released in the Cygwin distribution 
was based on grub codebase from 2008-03-26. My latest reasonably tested 
merge is ~2 month old. If desired, I can merge & test all remaining 
changes to current HEAD and post the patches for review soon.

BTW:
- Supporting "Ltext0" would not help much for Cygwin, because a linker 
script is required due to the lack of "ld -N" support.
- Cygwin liblzo2* packages were released 1 week before the grub package :-)

Christian



