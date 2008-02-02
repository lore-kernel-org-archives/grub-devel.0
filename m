Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLMsX-0001gh-I2
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 13:14:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLMsW-0001gL-9w
	for grub-devel@gnu.org; Sat, 02 Feb 2008 13:14:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLMsU-0001g9-L5
	for grub-devel@gnu.org; Sat, 02 Feb 2008 13:14:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLMsU-0001g6-Gv
	for grub-devel@gnu.org; Sat, 02 Feb 2008 13:14:10 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JLMsU-0001TS-Cs
	for grub-devel@gnu.org; Sat, 02 Feb 2008 13:14:10 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 02 Feb 2008 13:14:01 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 02 Feb 2008
	13:14:00 -0500
Message-ID: <20080202131400.97gqicjvv484kg0c@webmail.spamcop.net>
Date: Sat, 02 Feb 2008 13:14:00 -0500
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080201195424.GA28459@thorin> <877ihne89l.fsf@xs4all.nl>
	<20080202163559.GB24700@thorin>
In-Reply-To: <20080202163559.GB24700@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: hello command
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
X-List-Received-Date: Sat, 02 Feb 2008 18:14:12 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>> It's a good and simple example of how to write a module.  So I think
>> it serves its purpose.  `echo' has the purpose of being useful to end
>> users.
>
> If it's just an example, why not exclude it from the default builds?  It
> clutters the command list and doesn't serve any purpose to end users.
>
> I'd also suggest moving it to commands/.  It isn't that important to have
> its own directory IMHO ;-)

I think echo is a better example that hello.  It includes argument  
handling.  It's located in the right directory.  It's simple.  It's  
useful.  Many other commands are also simple and serve as good  
examples.  I think hello is superfluous.

-- 
Regards,
Pavel Roskin


