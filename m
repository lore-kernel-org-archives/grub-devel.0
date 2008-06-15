Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7yql-00008Q-Ko
	for mharc-grub-devel@gnu.org; Sun, 15 Jun 2008 16:29:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7yqj-000080-MO
	for grub-devel@gnu.org; Sun, 15 Jun 2008 16:29:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7yqf-00007M-7C
	for grub-devel@gnu.org; Sun, 15 Jun 2008 16:29:16 -0400
Received: from [199.232.76.173] (port=57216 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7yqf-000068-27
	for grub-devel@gnu.org; Sun, 15 Jun 2008 16:29:13 -0400
Received: from aybabtu.com ([69.60.117.155]:40119)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K7yqa-0002OX-M5
	for grub-devel@gnu.org; Sun, 15 Jun 2008 16:29:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K7yoN-0007NP-LB
	for grub-devel@gnu.org; Sun, 15 Jun 2008 22:26:52 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K7ypx-0001zq-Mt
	for grub-devel@gnu.org; Sun, 15 Jun 2008 22:28:29 +0200
Date: Sun, 15 Jun 2008 22:28:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080615202829.GA7659@thorin>
References: <FAE63F05-20CA-42DA-93A7-039435A67800@it-loops.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <FAE63F05-20CA-42DA-93A7-039435A67800@it-loops.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Latest LVM/RAID patch in CVS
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
X-List-Received-Date: Sun, 15 Jun 2008 20:29:17 -0000

On Mon, Jun 09, 2008 at 05:39:55PM +0200, Guntsche Michael wrote:
> Hi,
> 
> Looking at the latest change in CVS
> 
> 2008-06-08  Robert Millan  <rmh@aybabtu.com>
> 
>   * util/i386/pc/grub-setup.c (main): If install drive is an LVM,
>   don't append the RAID prefix afterwards.
>   Reported by Clint Adams.
> 
> 
> I noticed that this might cause problems with LVM on RAID setups.
> If you have LVM on a RAID "setup" needs to be called for every disk  
> that is part of the RAID.
> Now in this case, setup is only called once and not for every disk. I  
> haven't looked if setup takes care of this situation itself but I  
> doubt that.
> If you look in the archives you find emails dating back to April that  
> already took care of this problem. I wonder what happened to these  
> changes.
> 
> http://lists.gnu.org/archive/html/grub-devel/2008-04/msg00052.html
> 
> Right now I am running a simple Boot on RAID setup so I do not have a  
> problem here.

Thanks, I'll take this into account.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


