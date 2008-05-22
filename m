Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JzFf7-0006nZ-0B
	for mharc-grub-devel@gnu.org; Thu, 22 May 2008 14:37:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JzFf5-0006kT-8y
	for grub-devel@gnu.org; Thu, 22 May 2008 14:37:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JzFf3-0006fS-7b
	for grub-devel@gnu.org; Thu, 22 May 2008 14:37:10 -0400
Received: from [199.232.76.173] (port=41388 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JzFf3-0006fC-2w
	for grub-devel@gnu.org; Thu, 22 May 2008 14:37:09 -0400
Received: from [96.56.121.228] (port=36197 helo=orac.ofobscurity.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1JzFf3-0003in-7C
	for grub-devel@gnu.org; Thu, 22 May 2008 14:37:09 -0400
Received: from user-160u3fb.cable.mindspring.com ([76.15.13.235]
	helo=anan7.local) by orac.ofobscurity.com with esmtp (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1JzFf2-0005I2-CT
	for grub-devel@gnu.org; Thu, 22 May 2008 14:37:08 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 22 May 2008 14:37:00 -0400
User-Agent: KMail/1.9.9
References: <b82a89170805210729y504c4dc0t9d77ac5e2948b860@mail.gmail.com>
In-Reply-To: <b82a89170805210729y504c4dc0t9d77ac5e2948b860@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200805221437.00408.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: ext4 support in grub2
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
X-List-Received-Date: Thu, 22 May 2008 18:37:11 -0000

On Wednesday 21 May 2008, Niraj kumar wrote:
> Hi,
>
> Just wanted to know if anybody is working on supporting ext4 or
> are there any patches already?

   Last I had heard, ext4 was supposed to be backwardly compatible with ext3, 
at least in _most_ respects (even if boot loader support is not one of them).  
If you've verified that booting to ext4 directly does not work, then 
obviously the next backup option is to use a /boot partition using another 
filesystem that grub2 does support, at least until grub2 has ext4 support.
   Do you perhaps have a situation where a separate partition for /boot is 
undesirable?

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us


