Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DoT4w-0001tn-T2
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2005 17:29:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DoT20-00010n-6l
	for grub-devel@gnu.org; Fri, 01 Jul 2005 17:26:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DoT1g-0000r2-Qq
	for grub-devel@gnu.org; Fri, 01 Jul 2005 17:26:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DoT1g-0000mf-8Z
	for grub-devel@gnu.org; Fri, 01 Jul 2005 17:26:20 -0400
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DoT2e-0002D1-J5
	for grub-devel@gnu.org; Fri, 01 Jul 2005 17:27:20 -0400
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11/8.12.11) with ESMTP id j61LLqaZ010727
	for <grub-devel@gnu.org>; Fri, 1 Jul 2005 17:21:52 -0400
Received: from devserv.devel.redhat.com (devserv.devel.redhat.com
	[172.16.58.1])
	by int-mx1.corp.redhat.com (8.11.6/8.11.6) with ESMTP id j61LLqu00435
	for <grub-devel@gnu.org>; Fri, 1 Jul 2005 17:21:52 -0400
Received: from localhost.localdomain (vpn83-141.boston.redhat.com
	[172.16.83.141])
	by devserv.devel.redhat.com (8.12.11/8.12.11) with ESMTP id
	j61LLqJn005483
	for <grub-devel@gnu.org>; Fri, 1 Jul 2005 17:21:52 -0400
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by localhost.localdomain (8.13.4/8.13.1) with ESMTP id j61LLrAK005114
	for <grub-devel@gnu.org>; Fri, 1 Jul 2005 17:21:53 -0400
From: Peter Jones <pjones@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <871x6iq0f1.fsf@student.han.nl>
References: <42C410AE.1030707@linbox.com> <42C507F5.4020102@linbox.com>
	<871x6iq0f1.fsf@student.han.nl>
Content-Type: text/plain
Date: Fri, 01 Jul 2005 17:21:52 -0400
Message-Id: <1120252913.3324.21.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.2.2 (2.2.2-5) 
Content-Transfer-Encoding: 7bit
Subject: Re: Broken A20 gate handling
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
X-List-Received-Date: Fri, 01 Jul 2005 21:29:39 -0000

On Fri, 2005-07-01 at 12:35 +0200, Marco Gerards wrote:
> Ludovic Drolez <ldrolez@linbox.com> writes:
> 
> > Ludovic Drolez wrote:
> >> I think it's really important to fix grub's code (by stealing code
> >> from isolinux ?),
> >
> > Also, I've just found that for the linux kernel, they also used
> > sys/isolinux's code.
> 
> Didn't syslinux/isolinux use linux code?

From setup.S:
# A20 code ported from SYSLINUX 1.52-1.63 by H. Peter Anvin.

That being said, he was certainly heavily involved in the Linux parts of
that anyway.
-- 
        Peter



