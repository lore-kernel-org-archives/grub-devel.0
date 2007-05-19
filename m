Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HpPa7-0004VY-Ob
	for mharc-grub-devel@gnu.org; Sat, 19 May 2007 10:06:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HpPa6-0004VA-Be
	for grub-devel@gnu.org; Sat, 19 May 2007 10:06:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HpPa5-0004Uq-MB
	for grub-devel@gnu.org; Sat, 19 May 2007 10:06:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HpPa5-0004Ui-DF
	for grub-devel@gnu.org; Sat, 19 May 2007 10:06:49 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HpPa4-0006Qb-UV
	for grub-devel@gnu.org; Sat, 19 May 2007 10:06:49 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HpPa2-0001Ff-7N; Sat, 19 May 2007 16:06:47 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HpPc1-0007AQ-02; Sat, 19 May 2007 16:08:49 +0200
Date: Sat, 19 May 2007 16:08:48 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Sam Morris <sam@robots.org.uk>
Message-ID: <20070519140848.GA27345@aragorn>
References: <20070509161344.GA25183@aragorn> <1179004601.3922.4.camel@xerces>
	<1179054146.4014.9.camel@xerces> <20070513164407.GA11143@aragorn>
	<20070518065137.GA2485@aragorn> <1179535793.4466.3.camel@xerces>
	<20070519093336.GA19265@aragorn> <1179575266.4466.5.camel@xerces>
	<20070519121051.GA7186@aragorn> <1179580232.4542.8.camel@xerces>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1179580232.4542.8.camel@xerces>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org, 423022@bugs.debian.org,
	Thomas Stewart <thomas@stewarts.org.uk>
Subject: Re: Bug#422851: "grub-probe -t partmap" doesn't work with software
	RAID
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
X-List-Received-Date: Sat, 19 May 2007 14:06:50 -0000

On Sat, May 19, 2007 at 02:10:32PM +0100, Sam Morris wrote:
> 
> Ok, here are the results.
> 
> 'grub-mkimage --output=/boot/grub/core.img ext2 pc gpt _chain' crashes
> at the menu

But raid is missing here.  Does "ext2 pc gpt raid _chain" work?  (at least,
to get to the rescue console)

> I wonder if I am hitting the rescue console because of the "out of disk"
> error that I see when inserting the 'raid' module by hand? The
> partitions in my raid array are 300 GiB, which is larger than the 128
> GiB limit imposed by LBA-28 addressing.
> 
> If this is the case then I guess the error is really my fault and I
> should fix it by creating a separate partition at the start of the disk
> for /boot. However, the code that brings me to the rescue console
> doesn't actually print any errors, it just dumps me there, so I may just
> be barking up the wrong tree. :)

There are two separate problems here.  I can't comment on the LBA addressing
issue, but if we can isolate the partmap detection one, then at least we can
"fix" [1] this (which is what affects the majority of users).

[1] With a kludge that loads "pc gpt" when partmap cannot be detected.  Not sure
    if this is suitable for official grub, but at least we would enable it in
    Debian.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


