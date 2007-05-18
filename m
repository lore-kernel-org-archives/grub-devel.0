Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hp56x-00063m-8S
	for mharc-grub-devel@gnu.org; Fri, 18 May 2007 12:15:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hp56u-00061n-PW
	for grub-devel@gnu.org; Fri, 18 May 2007 12:15:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hp56s-0005zT-NY
	for grub-devel@gnu.org; Fri, 18 May 2007 12:15:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hp56s-0005zK-Ky
	for grub-devel@gnu.org; Fri, 18 May 2007 12:15:18 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hp4ye-0002WO-3o
	for grub-devel@gnu.org; Fri, 18 May 2007 12:06:48 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hp4yd-00089g-0M
	for grub-devel@gnu.org; Fri, 18 May 2007 18:06:47 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hp50Z-0005uc-AQ
	for grub-devel@gnu.org; Fri, 18 May 2007 18:08:47 +0200
Date: Fri, 18 May 2007 18:08:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070518160847.GB22483@aragorn>
References: <87d50z2l8z.fsf@xs4all.nl> <20070518064837.GC1783@aragorn>
	<874pma39cu.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <874pma39cu.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Host filesystem access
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
X-List-Received-Date: Fri, 18 May 2007 16:15:21 -0000

On Fri, May 18, 2007 at 08:59:45AM +0200, Marco Gerards wrote:
> >
> > I find it counter-intuitive that grub_init_all doesn't imply grub_hostfs_init;
> > if there's a design reason for this, maybe the function should be renamed ?
> > (how about grub_filesystems_init + grub_partmaps_init ?)
> 
> The reason why I did this is that hostfs is not a module.
> grub_init_all initializes all modules, there is no way you can split
> this up in an easy way.

But it could be renamed to grub_init_all_modules :-)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


