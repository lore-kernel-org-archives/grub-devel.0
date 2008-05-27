Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K15ks-0005RA-JS
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 16:26:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K15kq-0005QT-Bn
	for grub-devel@gnu.org; Tue, 27 May 2008 16:26:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K15ko-0005Q4-Pp
	for grub-devel@gnu.org; Tue, 27 May 2008 16:26:43 -0400
Received: from [199.232.76.173] (port=50784 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K15ko-0005Q1-KY
	for grub-devel@gnu.org; Tue, 27 May 2008 16:26:42 -0400
Received: from c60.cesmail.net ([216.154.195.49]:64778)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K15ko-0003nm-B4
	for grub-devel@gnu.org; Tue, 27 May 2008 16:26:42 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 27 May 2008 16:26:41 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id D51DF619058
	for <grub-devel@gnu.org>; Tue, 27 May 2008 16:26:40 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200805231941.03147.isaacmarcos100010@gmail.com>
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<200805212021.11751.isaacmarcos100010@gmail.com>
	<1211453522.24846.3.camel@dv>
	<200805231941.03147.isaacmarcos100010@gmail.com>
Content-Type: text/plain
Date: Tue, 27 May 2008 16:26:40 -0400
Message-Id: <1211920000.17127.8.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Tue, 27 May 2008 20:26:44 -0000

On Fri, 2008-05-23 at 19:40 -0430, Isaac M. Marcos wrote:

> Sorry for the delay, other problems had higher priority :-)
> 
> Fine, to the problem at hand:
> 
> Patch applied, compiled, and  working OK:
> 	$ sudo grub-probe -t device /
> 	/dev/sda2
> 
> Would this change be committed to cvs?

Probably not.  There are more sanity check that are needed there, so I'm
leaving it to whoever is familiar with LVM.

-- 
Regards,
Pavel Roskin


