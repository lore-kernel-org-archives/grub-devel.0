Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JowRX-0008Ui-Aq
	for mharc-grub-devel@gnu.org; Thu, 24 Apr 2008 04:04:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JowRV-0008UV-No
	for grub-devel@gnu.org; Thu, 24 Apr 2008 04:04:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JowRU-0008UG-8d
	for grub-devel@gnu.org; Thu, 24 Apr 2008 04:04:33 -0400
Received: from [199.232.76.173] (port=41077 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JowRU-0008UD-4p
	for grub-devel@gnu.org; Thu, 24 Apr 2008 04:04:32 -0400
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JowRU-0005yA-70
	for grub-devel@gnu.org; Thu, 24 Apr 2008 04:04:32 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1JowPp-0000MY-Ra
	for grub-devel@gnu.org; Thu, 24 Apr 2008 04:02:50 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JowOR-0000KG-AZ
	for grub-devel@gnu.org; Thu, 24 Apr 2008 10:01:24 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JowNO-0007eT-9K
	for grub-devel@gnu.org; Thu, 24 Apr 2008 10:00:18 +0200
Date: Thu, 24 Apr 2008 10:00:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080424080018.GE28907@thorin>
References: <20080422184219.44620@gmx.net> <87y774hk9w.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87y774hk9w.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: First keystroke works, more do not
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
X-List-Received-Date: Thu, 24 Apr 2008 08:04:33 -0000

On Wed, Apr 23, 2008 at 01:40:11PM +0200, Marco Gerards wrote:
> 
> This is a known problem when working with the Mac.  Actually, GRUB
> Legacy has the same problem.  Here a hack is used by some
> distributions to work around this problem.  So I assume a firmware
> update might fix this.
> 
> I am not sure if I want this hack in GRUB 2, as it involved busy
> waiting...

Why not just use grub_cpu_idle() then?

-- 
Robert Millan

"The technological evasion of the license is as unacceptable as the
 legal evasion of the license [...].  That's the provision in section
 1 regarding keys. [...]  We say one thing: when you sell somebody a
 home... give him the keys"  -- Eben Moglen on GPLv3


