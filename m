Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D9hjJ-0007ue-NE
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2005 05:50:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D9hjC-0007tZ-0Q
	for grub-devel@gnu.org; Fri, 11 Mar 2005 05:50:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D9hj8-0007t2-6y
	for grub-devel@gnu.org; Fri, 11 Mar 2005 05:50:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D9hil-0007nq-Kp
	for grub-devel@gnu.org; Fri, 11 Mar 2005 05:50:20 -0500
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D9hSH-0007ku-IO
	for grub-devel@gnu.org; Fri, 11 Mar 2005 05:33:17 -0500
Received: from [130.104.239.234] (pc-babaorom.inma.ucl.ac.be [130.104.239.234])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id C5EED19C81A5;
	Fri, 11 Mar 2005 11:33:13 +0100 (CET)
Message-ID: <423173E6.2070602@auto.ucl.ac.be>
Date: Fri, 11 Mar 2005 11:33:10 +0100
From: Vincent Guffens <guffens@auto.ucl.ac.be>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.3) Gecko/20040913
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@auto.ucl.ac.be
Cc: 
Subject: network support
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
X-List-Received-Date: Fri, 11 Mar 2005 10:50:49 -0000

Hi,

I started to integrate network support into grub2 using the code from 
etherboot 5.3.14.

Although it is still very basic, I sent it now as I saw the post 
"question" about network support, so it might be time to discuss about it.

What I've done so far is simply to add a "lspci" command as a grub 
module, which seems to work on my pc. Because it uses the pci code from 
etherboot, it should be a good starting point to start porting all their 
drivers.

I was thinking that it could be a good idea to be able to use their 
drivers with no modification at all so that future management would be 
easier. New driver in grub would also mean new drivers in etherboot and 
the other way around.

In grub legacy, there was this problem when compiling a lot of drivers 
in. How do we avoid it here ? I was thinking that it could be possible 
to use the lspci to find out the device id and initialize only the right 
driver, but maybe it is not practical ? Is it done anywhere else like 
that or do they probe the card by trying the iniliazation routine of the 
driver ?

Also, if we add a tftp command, what should we do with the downloaded 
file. Maybe it would be convenient to have some kind of ramfs to be able 
to copy the files there ?

What should I do now ? It is not practical to send a patch as they are 
many news files coming directly from etherboot. Would it be an idea to 
have a new netboot branch in the cvs so that it would be possible to 
experiment with it without breaking anything else ?





-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman


