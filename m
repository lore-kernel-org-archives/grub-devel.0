Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoUpR-0006gq-Sy
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 23:39:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoUpQ-0006eQ-9V
	for grub-devel@gnu.org; Mon, 30 Mar 2009 23:39:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoUpL-0006Vm-Q2
	for grub-devel@gnu.org; Mon, 30 Mar 2009 23:39:55 -0400
Received: from [199.232.76.173] (port=37004 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoUpL-0006VY-HG
	for grub-devel@gnu.org; Mon, 30 Mar 2009 23:39:51 -0400
Received: from c60.cesmail.net ([216.154.195.49]:34963)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LoUpL-0005wk-6j
	for grub-devel@gnu.org; Mon, 30 Mar 2009 23:39:51 -0400
Received: from unknown (HELO webmail2) ([192.168.1.183])
	by c60.cesmail.net with ESMTP; 30 Mar 2009 23:39:50 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 30 Mar 2009
	23:40:36 -0400
Message-ID: <20090330234036.77nzq017kg8k8k0g-cebfxv@webmail.spamcop.net>
Date: Mon, 30 Mar 2009 23:40:36 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1236620234.16943.20.camel@mj>
	<20090323032339.GA27423@nubol.oskuro.net>
	<1237822796.23341.11.camel@mj>
	<20090328133838.GA26298@nubol.oskuro.net> <1238459195.6004.56.camel@mj>
	<20090331005706.GA19887@nubol.oskuro.net>
In-Reply-To: <20090331005706.GA19887@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Use hfs case ordering - another try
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
X-List-Received-Date: Tue, 31 Mar 2009 03:39:56 -0000

Quoting Jordi Mallach <jordi@gnu.org>:

>> > /dev/hda2             974K  697K  278K  72% /boot/grub
>>
>> It's OK for GRUB, but it's not big enough to hold kernels.  Also,
>> distributions may be reluctant to break the assumption that the kernels
>> are located on a filesystem with POSIX access control and three kinds of
>> timestamps.
>
> If you mean standard stuff people tend to boot (ie, Linux), every
> distribution out there installs them and expects them to be in /boot, not
> /boot/grub.

I'm sorry, I didn't realize your /boot/grub/ is on hfs and /boot is  
not.  Never mind.

-- 
Regards,
Pavel Roskin


