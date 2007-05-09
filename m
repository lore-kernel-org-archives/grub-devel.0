Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HlgUp-0006c3-MW
	for mharc-grub-devel@gnu.org; Wed, 09 May 2007 03:21:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HlgUm-0006by-Vj
	for grub-devel@gnu.org; Wed, 09 May 2007 03:21:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HlgUk-0006bm-Id
	for grub-devel@gnu.org; Wed, 09 May 2007 03:21:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HlgUk-0006bj-CL
	for grub-devel@gnu.org; Wed, 09 May 2007 03:21:54 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HlgNZ-0002IX-6o
	for grub-devel@gnu.org; Wed, 09 May 2007 03:14:29 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HlgNV-0005FW-VJ; Wed, 09 May 2007 09:14:26 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HlgOq-0005Pc-6K; Wed, 09 May 2007 09:15:48 +0200
Date: Wed, 9 May 2007 09:15:48 +0200
From: Robert Millan <rmh@aybabtu.com>
To: =?utf-8?B?U3rDoW50w7MgRMOhbmllbA==?= <dtr@chello.hu>
Message-ID: <20070509071548.GA20577@aragorn>
References: <20070506064150.4623.60299.reportbug@localhost>
	<20070507171054.GA24107@ananasz.dyndns.org>
	<20070508072217.GA9405@aragorn>
	<200705082208.36454.okuji@enbug.org>
	<20070508201650.GA31434@ananasz.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20070508201650.GA31434@ananasz.dyndns.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org, "Yoshinori K. Okuji" <okuji@enbug.org>,
	422459-forwarded@bugs.debian.org
Subject: Re: grub2: After current update update-grub messes up device names,
	making the system unbootable.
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
X-List-Received-Date: Wed, 09 May 2007 07:21:57 -0000

retitle 422459 update-grub generates broken grub.cfg when /boot is a separate partition
thanks

On Tue, May 08, 2007 at 10:16:50PM +0200, Szántó Dániel wrote:
> > 
> > Is it really mounted correctly? What is the content of /proc/mount?
> > 
> > Okuji
> 
> Here it is:
> 
> ananasz:~# cat /proc/mounts 
> [...]
> /dev/sda1 /boot ext3 rw,data=ordered 0 0

Here it is.  /dev/sda1 _is_ the right device, but your grub.cfg is still wrong.

What do you see during boot?

Can you try "ln -s . /boot/boot" and confirm this works around the problem?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


