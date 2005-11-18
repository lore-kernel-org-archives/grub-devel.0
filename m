Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EdFeK-0003fW-K5
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2005 18:28:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EdFeJ-0003fB-G6
	for grub-devel@gnu.org; Fri, 18 Nov 2005 18:28:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EdFeI-0003ey-Rh
	for grub-devel@gnu.org; Fri, 18 Nov 2005 18:28:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EdFeI-0003es-MV
	for grub-devel@gnu.org; Fri, 18 Nov 2005 18:28:06 -0500
Received: from [32.97.110.152] (helo=e34.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EdFeI-0004xn-Ie
	for grub-devel@gnu.org; Fri, 18 Nov 2005 18:28:06 -0500
Received: from d03relay04.boulder.ibm.com (d03relay04.boulder.ibm.com
	[9.17.195.106])
	by e34.co.us.ibm.com (8.12.11/8.12.11) with ESMTP id jAINS1YQ015598
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 18:28:01 -0500
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d03relay04.boulder.ibm.com (8.12.10/NCO/VERS6.8) with ESMTP id
	jAINTJLY072312
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 16:29:19 -0700
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	jAINS0OX016235
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 16:28:00 -0700
Received: from dyn95341153.austin.ibm.com (dyn95341153.austin.ibm.com
	[9.53.41.153])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	jAINS0HJ016221
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 16:28:00 -0700
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 18 Nov 2005 17:27:24 -0600
User-Agent: KMail/1.8.2
References: <200511182237.33441.T.E.Baldwin99@members.leeds.ac.uk>
In-Reply-To: <200511182237.33441.T.E.Baldwin99@members.leeds.ac.uk>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200511181727.24952.hollis@penguinppc.org>
Subject: Re: RISC OS rescue mode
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
X-List-Received-Date: Fri, 18 Nov 2005 23:28:07 -0000

On Friday 18 November 2005 16:37, Timothy Baldwin wrote:
> Here is the first patch for the RISC OS port.

Great! But I think you forgot to attach the patch...

> 2005-08-29  Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
> 	* boot/arm/RISC_OS/!Run,feb: New file.

What on earth is this file...? :)

> 	* kern/arm/RISC_OS/init.c: Likewise.

I'm a little confused about this "RISC_OS" naming. Is "RISC_OS" the name of 
the firmware that GRUB runs above? If not, I don't think that's an 
appropriate name.

-Hollis


