Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9HYj-0005DH-OA
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 07:16:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9HYi-0005Cz-77
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:16:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9HYc-00059j-1y
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:16:50 -0500
Received: from [199.232.76.173] (port=59294 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9HYb-00059g-U5
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:16:45 -0500
Received: from mail.gmx.net ([213.165.64.20]:57721)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dfnsonfsduifb@gmx.de>) id 1N9HYb-0007h4-Be
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:16:45 -0500
Received: (qmail invoked by alias); 14 Nov 2009 12:16:43 -0000
Received: from dslb-092-075-088-184.pools.arcor-ip.net (EHLO [192.168.2.2])
	[92.75.88.184]
	by mail.gmx.net (mp013) with SMTP; 14 Nov 2009 13:16:43 +0100
X-Authenticated: #20629184
X-Provags-ID: V01U2FsdGVkX1/LOCpFxp/LIP/4882O3radtS3JNdQ1nqMHsNGMJO
	jZmkuVymmIhB5p
Message-ID: <4AFE9FAA.40801@gmx.de>
Date: Sat, 14 Nov 2009 13:16:42 +0100
From: Johannes Bauer <dfnsonfsduifb@gmx.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091110)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AFD9755.90805@gmx.de> <4AFD9860.8050102@gmx.de>
	<4AFD9AEC.1040906@duboucher.eu>
In-Reply-To: <4AFD9AEC.1040906@duboucher.eu>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.72
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Booting TrueCrypt Windows Hard Drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 14 Nov 2009 12:16:52 -0000

Duboucher Thomas schrieb:

> 	I suggest chainloading from bootmgr to Grub2, instead of the opposite.
> You should give a try and it's not difficult to do.

Actually, I'd rather not. The reason for this is that the Linux hard
drive is my productive drive and the Windows is only of secondary use
and rather dispensable. At any point in time I want to be able to
completely remove the Windows drive and have no impairment whatsoever to
my productive environment.

Also, I've just seen far too many fuckups with the crappy Windows boot
loader - I do not trust it at all. Thinking about booting my productive
environment through that junk gives me shivers.

I guess I'll keep try fiddling around.

Kind regards,
Johannes


