Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYorl-0004uH-L6
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2006 15:08:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYork-0004rT-8t
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:08:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYori-0004nQ-GH
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:08:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYori-0004n7-8R
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:08:10 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GYp0R-00053B-9m
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:17:11 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GYorS-0002bD-SQ
	for grub-devel@gnu.org; Sat, 14 Oct 2006 21:07:56 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GYord-0006xF-ER
	for grub-devel@gnu.org; Sat, 14 Oct 2006 21:08:05 +0200
Date: Sat, 14 Oct 2006 21:08:05 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061014190805.GA26647@khazad.dyndns.org>
References: <200610141736.19721.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200610141736.19721.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: LVM and RAID merged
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
X-List-Received-Date: Sat, 14 Oct 2006 19:08:12 -0000

On Sat, Oct 14, 2006 at 05:36:19PM +0200, Yoshinori K. Okuji wrote:
> So I've merged the result by Jeroen into the main trunk. Please check it out, 
> if you are interested.
> 
> BTW we haven't released a new version for a while. Thus I'd like to make one 
> tomorrow. Does anybody have an objection? I think LVM and RAID support is 
> good enough to announce a new version.

I've noticed this:

  ./grub2/util/i386/pc/getroot.c:  if (!strncmp (os_dev, "/dev/md", 7) || !strncmp (os_dev, "/dev/.static/dev/md", 19))

I think checking for /dev/.static is no longer needed because of:

2006-09-14  Robert Millan  <rmh@aybabtu.com>
[...]
	* util/i386/pc/getroot.c: Don't recurse into dotdirs (e.g. ".static").

Anyone can confirm that?  I don't have a RAID system for testing here.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


