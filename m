Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D9qkL-0004Yj-Et
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2005 15:28:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D9qkJ-0004Xz-3g
	for grub-devel@gnu.org; Fri, 11 Mar 2005 15:28:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D9qkF-0004WL-WB
	for grub-devel@gnu.org; Fri, 11 Mar 2005 15:28:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D9qkF-0004VM-Oo
	for grub-devel@gnu.org; Fri, 11 Mar 2005 15:28:27 -0500
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D9qRu-0004b2-5z
	for grub-devel@gnu.org; Fri, 11 Mar 2005 15:09:30 -0500
Received: from [192.168.0.19] (unknown [213.189.171.127])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id D07FB19C818B
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 21:09:26 +0100 (CET)
Message-ID: <4231FAEF.2060606@auto.ucl.ac.be>
Date: Fri, 11 Mar 2005 21:09:19 +0100
From: Vincent Guffens <guffens@auto.ucl.ac.be>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.3) Gecko/20040913
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <423173E6.2070602@auto.ucl.ac.be> <871xamqauk.fsf@student.han.nl>
In-Reply-To: <871xamqauk.fsf@student.han.nl>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@auto.ucl.ac.be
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
X-List-Received-Date: Fri, 11 Mar 2005 20:28:31 -0000

Marco Gerards wrote:

[...]

>>Also, if we add a tftp command, what should we do with the downloaded
>>file. Maybe it would be convenient to have some kind of ramfs to be
>>able to copy the files there ?
> 
> 
> Why?  The loader could load the file into memory, no?

it is just that I was thinking about tftp'ing module in the filesystem 
and loading them from there or something like that but it not necessary 
now.

> 
>>What should I do now ? It is not practical to send a patch as they are
>>many news files coming directly from etherboot. Would it be an idea to
>>have a new netboot branch in the cvs so that it would be possible to
>>experiment with it without breaking anything else ?
> 
> 
> Perhaps it would be better to wait until you have things working?  I
> could test rtl8029, rtl8139 and some other cards I forgot about.

yes but I was just thinking about other people who would like to work on 
it meanwhile. As I have never done that before, it might take some time 
and I might not be able to do it at all. But, ok it is a good start to 
have this lspci working. I go back to work and see how it goes.

cheers !

-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman


