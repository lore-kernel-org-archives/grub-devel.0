Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQUQp-0004pg-KK
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 15:41:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQUQn-0004oa-QV
	for grub-devel@gnu.org; Thu, 21 Sep 2006 15:41:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQUQm-0004n8-Rr
	for grub-devel@gnu.org; Thu, 21 Sep 2006 15:41:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQUQm-0004mo-FV
	for grub-devel@gnu.org; Thu, 21 Sep 2006 15:41:56 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQUUM-0007CX-8Y
	for grub-devel@gnu.org; Thu, 21 Sep 2006 15:45:38 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GQUQW-00065V-VE
	for grub-devel@gnu.org; Thu, 21 Sep 2006 21:41:41 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GQUQn-00048b-2o
	for grub-devel@gnu.org; Thu, 21 Sep 2006 21:41:57 +0200
Date: Thu, 21 Sep 2006 21:41:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060921194156.GA13078@khazad.dyndns.org>
References: <20060921182532.GA30720@khazad.dyndns.org>
	<87venh2heb.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87venh2heb.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: [PATCH] Sync grub-emu and grub-mkimage paths with i386 version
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
X-List-Received-Date: Thu, 21 Sep 2006 19:41:58 -0000

On Thu, Sep 21, 2006 at 08:39:40PM +0200, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > 2006-09-21  Robert Millan  <rmh@aybabtu.com>
> >
> > 	* conf/powerpc-ieee1275.rmk: Sync grub-emu and grub-mkimage paths with
> > 	i386 version.
> 
> Please describe what the patch changes in the changelog entry instead
> of what it conceptually does.

This better?

2006-09-21  Robert Millan  <rmh@aybabtu.com>

	Sync with i386 version.
	* conf/powerpc-ieee1275.rmk (bin_UTILITIES): Remove grub-emu, add grub-mkimage.
	* conf/powerpc-ieee1275.rmk (sbin_UTILITIES): Remove grub-mkimage, add grub-emu.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


