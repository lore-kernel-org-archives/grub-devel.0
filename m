Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KuEMy-0005oA-D8
	for mharc-grub-devel@gnu.org; Sun, 26 Oct 2008 18:46:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KuEMw-0005nq-Gv
	for grub-devel@gnu.org; Sun, 26 Oct 2008 18:45:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KuEMt-0005nX-Qi
	for grub-devel@gnu.org; Sun, 26 Oct 2008 18:45:57 -0400
Received: from [199.232.76.173] (port=34900 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KuEMt-0005nU-KP
	for grub-devel@gnu.org; Sun, 26 Oct 2008 18:45:55 -0400
Received: from 166-70-186-42.ip.xmission.com ([166.70.186.42]:51262
	helo=onyx.sharktooth.org) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <joe@joe-lewis.com>) id 1KuEMt-0003JU-J1
	for grub-devel@gnu.org; Sun, 26 Oct 2008 18:45:55 -0400
Received: from ut51-217.dsl.relia.net ([72.250.217.51] helo=[192.168.1.183])
	by onyx.sharktooth.org with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.63 (FreeBSD)) (envelope-from <joe@joe-lewis.com>)
	id 1KuE5C-0004KY-CQ
	for grub-devel@gnu.org; Sun, 26 Oct 2008 15:27:39 -0700
Message-ID: <4904F303.3060704@joe-lewis.com>
Date: Sun, 26 Oct 2008 16:45:23 -0600
From: Joe Lewis <joe@joe-lewis.com>
User-Agent: Thunderbird 2.0.0.17 (Windows/20080914)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49033FA8.5010106@joe-lewis.com>
	<1224954862.8384.1.camel@manoel-laptop>
In-Reply-To: <1224954862.8384.1.camel@manoel-laptop>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 72.250.217.51
X-SA-Exim-Mail-From: joe@joe-lewis.com
X-SA-Exim-Version: 4.2
X-SA-Exim-Scanned: Yes (on onyx.sharktooth.org)
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Question about static compiling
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
X-List-Received-Date: Sun, 26 Oct 2008 22:45:58 -0000

Manoel wrote:
> Even if are using a 64-bit system you can still have 32-bit libraries.
> I'm not sure about it bur I think the configure script will take care of
> all flags for you.\
>   

It actually doesn't have the 32 bit.  In fact, configure errors out 
because it cannot find the 32 bit libc, which doesn't exist on an LFS 
64-bit system that was compiled purely for 64 bit.  So the configure 
script cannot handle those flags.

What I have resorted to is attempting to compile it on a fedora core 8 
platform.  Unfortunately, this isn't creating static libraries - it 
still requires some 32-bit shared objects, which means I cannot run it 
on the 64 bit to install it there.

Am I going to have to run another distribution's rescue prompt and 
manually install it from there?

Joe



