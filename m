Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYrKQ-0000Ck-W6
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2006 17:45:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYrKP-00007i-83
	for grub-devel@gnu.org; Sat, 14 Oct 2006 17:45:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYrKN-0008UQ-LH
	for grub-devel@gnu.org; Sat, 14 Oct 2006 17:45:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYrKN-0008UG-IB
	for grub-devel@gnu.org; Sat, 14 Oct 2006 17:45:55 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GYrT8-0003oL-D7
	for grub-devel@gnu.org; Sat, 14 Oct 2006 17:54:58 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GYrK8-0002iQ-JZ
	for grub-devel@gnu.org; Sat, 14 Oct 2006 23:45:41 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GYrKF-0002j4-Vi
	for grub-devel@gnu.org; Sat, 14 Oct 2006 23:45:47 +0200
Date: Sat, 14 Oct 2006 23:45:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061014214547.GA10392@khazad.dyndns.org>
References: <20060921220838.GA12991@khazad.dyndns.org>
	<200609221357.41453.okuji@enbug.org>
	<20061014191826.GA27104@khazad.dyndns.org>
	<200610142308.18055.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200610142308.18055.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: Regression with grub-probefs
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
X-List-Received-Date: Sat, 14 Oct 2006 21:45:57 -0000

On Sat, Oct 14, 2006 at 11:08:17PM +0200, Yoshinori K. Okuji wrote:
> On Saturday 14 October 2006 21:18, Robert Millan wrote:
> > Any news on that?  In debian we have to maintain a patch that reverts this
> > commit, but this might have undesired effects.  We'd like to stay close to
> > upstream if possible.
> 
> Done.

Oops.  I noticed this other regression after my commit, and was working on it
but looks like you beat me to it :)

	* util/i386/pc/grub-probe.c (probe): Print DEVICE_NAME instead of
	DRIVE_NAME when grub_util_biosdisk_get_grub_dev fails. Open
	DRIVE_NAME instead of DEVICE_NAME. Make sure that DEVICE_NAME and
	DRIVE_NAME are always freed.

Anyways, glad to see CVS is usable again on i386!

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


