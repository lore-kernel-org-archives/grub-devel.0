Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICWNy-0000QV-Sc
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 04:01:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICWNx-0000QQ-KZ
	for grub-devel@gnu.org; Sun, 22 Jul 2007 04:01:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICWNx-0000QB-2K
	for grub-devel@gnu.org; Sun, 22 Jul 2007 04:01:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICWNw-0000Q1-Vz
	for grub-devel@gnu.org; Sun, 22 Jul 2007 04:01:49 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1ICWNw-0005mo-FT
	for grub-devel@gnu.org; Sun, 22 Jul 2007 04:01:48 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1ICWNu-0002K0-6k
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:01:46 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1ICWQc-0001ZY-Fc
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:04:34 +0200
Date: Sun, 22 Jul 2007 10:04:34 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070722080434.GA5972@aragorn>
References: <200707042140.15118.okuji@enbug.org>
	<200707141502.52528.okuji@enbug.org>
	<200707220138.31276.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200707220138.31276.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: GPL version 3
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
X-List-Received-Date: Sun, 22 Jul 2007 08:01:49 -0000

On Sun, Jul 22, 2007 at 01:38:30AM +0200, Yoshinori K. Okuji wrote:
> On Saturday 14 July 2007 15:02, Yoshinori K. Okuji wrote:
> > Thank you for your replies. As my time is limited, I don't reply to
> > individual messages, but I have read all of them. In my understanding, all
> > long-term contributors have agreed (or not replied) for GPLv3, so, as an
> > official representative of the GNU project, I conclude that we should
> > migrate to GPLv3.
> >
> > So GRUB 2 will be licensed under GPLv3. I keep GRUB Legacy as it is under
> > GPLv2. (Anyway, I am not planning to release any new version of GRUB
> > Legacy.)
> 
> So I have modified all the copyright notices, and now GRUB 2 is under GPLv3. I 
> will make a new release in next weekend, if everything looks good.

I don't think we're ready.  There are serious outstanding issues on LVM and
powerpc-ieee1275 systems (including Macs).  See the previous threads for
details.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


