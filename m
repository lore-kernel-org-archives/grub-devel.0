Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MOFbM-0006wE-PD
	for mharc-grub-devel@gnu.org; Tue, 07 Jul 2009 14:41:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MOFbK-0006vV-Qp
	for grub-devel@gnu.org; Tue, 07 Jul 2009 14:41:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MOFbG-0006tp-76
	for grub-devel@gnu.org; Tue, 07 Jul 2009 14:41:10 -0400
Received: from [199.232.76.173] (port=36946 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MOFbG-0006ti-3M
	for grub-devel@gnu.org; Tue, 07 Jul 2009 14:41:06 -0400
Received: from aybabtu.com ([69.60.117.155]:33236)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MOFbF-0006vI-E4
	for grub-devel@gnu.org; Tue, 07 Jul 2009 14:41:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MOEWq-00064r-Rc
	for grub-devel@gnu.org; Tue, 07 Jul 2009 19:32:29 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MOFbC-0003oV-PH
	for grub-devel@gnu.org; Tue, 07 Jul 2009 20:41:02 +0200
Date: Tue, 7 Jul 2009 20:41:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090707184102.GB14645@thorin>
References: <20090705222007.l8b1dpgoco048cok-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090705222007.l8b1dpgoco048cok-cebfxv@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Linux loader breakage fixed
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
X-List-Received-Date: Tue, 07 Jul 2009 18:41:11 -0000

On Sun, Jul 05, 2009 at 10:20:07PM -0400, Pavel Roskin wrote:
> Hello!
>
> I have just fixed a breakage in the Linux loader that was committed  
> yesterday.  Linux would not be able to mount the root partition.  If  
> anyone ended up with an unbootable system, please use linux16 and  
> initrd16 instead on linux and initrd commands in the menu.

Sorry, my bad.  It looked so obvious that 0x36 + 0x04 == 0x40... ;-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


