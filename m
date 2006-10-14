Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYp1r-00029A-E0
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2006 15:18:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYp1p-00026s-Fz
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:18:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYp1n-000255-DQ
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:18:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYp1m-00024t-In
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:18:34 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GYpAW-0008Sy-2o
	for grub-devel@gnu.org; Sat, 14 Oct 2006 15:27:36 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GYp1X-0002dA-H8
	for grub-devel@gnu.org; Sat, 14 Oct 2006 21:18:21 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GYp1e-00073y-Ta
	for grub-devel@gnu.org; Sat, 14 Oct 2006 21:18:26 +0200
Date: Sat, 14 Oct 2006 21:18:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061014191826.GA27104@khazad.dyndns.org>
References: <20060921220838.GA12991@khazad.dyndns.org>
	<200609221357.41453.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200609221357.41453.okuji@enbug.org>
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
X-List-Received-Date: Sat, 14 Oct 2006 19:18:37 -0000

On Fri, Sep 22, 2006 at 01:57:41PM +0200, Yoshinori K. Okuji wrote:
> On Friday 22 September 2006 00:08, Robert Millan wrote:
> > Looks like grub-probefs is broken in current CVS:
> 
> Thanks. I will take a look tomorrow.

Hi Okuji,

Any news on that?  In debian we have to maintain a patch that reverts this
commit, but this might have undesired effects.  We'd like to stay close to
upstream if possible.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


