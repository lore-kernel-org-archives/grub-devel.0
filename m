Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hm31w-000267-M1
	for mharc-grub-devel@gnu.org; Thu, 10 May 2007 03:25:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hm31v-00025g-CV
	for grub-devel@gnu.org; Thu, 10 May 2007 03:25:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hm31t-00025T-2D
	for grub-devel@gnu.org; Thu, 10 May 2007 03:25:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hm31s-00025Q-SL
	for grub-devel@gnu.org; Thu, 10 May 2007 03:25:36 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hm2ua-00063U-PM
	for grub-devel@gnu.org; Thu, 10 May 2007 03:18:04 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1Hm2uT-0006YE-P5; Thu, 10 May 2007 09:18:02 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1Hm2vZ-0003Fj-U6; Thu, 10 May 2007 09:19:10 +0200
Date: Thu, 10 May 2007 09:19:05 +0200
From: Robert Millan <rmh@aybabtu.com>
To: =?utf-8?B?U3rDoW50w7MgRMOhbmllbA==?= <dtr@chello.hu>
Message-ID: <20070510071905.GA12469@aragorn>
References: <20070506064150.4623.60299.reportbug@localhost>
	<20070507171054.GA24107@ananasz.dyndns.org>
	<20070508072217.GA9405@aragorn>
	<200705082208.36454.okuji@enbug.org>
	<20070508201650.GA31434@ananasz.dyndns.org>
	<20070509071548.GA20577@aragorn>
	<20070509202552.GA7470@ananasz.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20070509202552.GA7470@ananasz.dyndns.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org, "Yoshinori K. Okuji" <okuji@enbug.org>,
	422459-forwarded@bugs.debian.org
Subject: Re: grub2: update-grub generates broken grub.cfg when /boot is a
	separate partition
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
X-List-Received-Date: Thu, 10 May 2007 07:25:39 -0000

On Wed, May 09, 2007 at 10:25:53PM +0200, Szántó Dániel wrote:
> On Wed, May 09, 2007 at 09:15:48AM +0200, Robert Millan wrote:
> > > ananasz:~# cat /proc/mounts 
> > > [...]
> > > /dev/sda1 /boot ext3 rw,data=ordered 0 0
> > 
> > Here it is.  /dev/sda1 _is_ the right device, but your grub.cfg is still wrong.
> > 
> > What do you see during boot?
> 
> What details should I give? The output of dmesg with the correct grub.cfg
> or the error message I get when trying to boot with the wrong one?

The error message.

> > Can you try "ln -s . /boot/boot" and confirm this works around the problem?
> 
> Nothing changes, after symlinking /boot to /boot/boot update-grub 
> generates exactly the same grub.cfg.

Does it boot now?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


