Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOMwg-0002XM-2u
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 17:45:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOMwe-0002WE-JQ
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:45:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOMwa-0002Ua-Sw
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:45:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOMwa-0002UX-Lj
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:45:44 -0500
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOMyP-0003Kt-CA
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:47:37 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11.20060308/8.12.11) with ESMTP id
	k2SMjcHD003738
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:45:38 -0500
Received: from devserv.devel.redhat.com (devserv.devel.redhat.com
	[172.16.58.1])
	by int-mx1.corp.redhat.com (8.12.11.20060308/8.11.6) with ESMTP id
	k2SMjcWD014384
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:45:38 -0500
Received: from vroomfondel.internal.datastacks.com
	(dhcp68.install.boston.redhat.com [10.13.0.68])
	by devserv.devel.redhat.com (8.12.11/8.12.11) with ESMTP id
	k2SMjco8013076
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:45:38 -0500
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by vroomfondel.internal.datastacks.com (8.13.5/8.13.4) with ESMTP id
	k2SMjmIJ009659
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:45:48 -0500
From: Peter Jones <pjones@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4429A22D.9010203@personnelware.com>
References: <44209DCE.4070208@personnelware.com>
	<1143044200.24732.10.camel@vroomfondel.internal.datastacks.com>
	<4429A22D.9010203@personnelware.com>
Content-Type: text/plain
Organization: Red Hat, Inc.
Date: Tue, 28 Mar 2006 17:45:47 -0500
Message-Id: <1143585947.3095.63.camel@vroomfondel.internal.datastacks.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 (2.6.0-1) 
Content-Transfer-Encoding: 7bit
Subject: Re: software raid1 grub patches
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
X-List-Received-Date: Tue, 28 Mar 2006 22:45:49 -0000

On Tue, 2006-03-28 at 14:53 -0600, Carl Karsten wrote:
> > Not exactly -- I've got patches for GRUB Legacy's grub-install if you're
> > interested in looking at them.  They're in the Fedora grub package, or I
> > can mail them to you if you need.
> 
> looks like I have it:
> 
> http://changelogs.ubuntu.com/changelogs/pool/main/g/grub/grub_0.97-1ubuntu8/changelog
> 
> grub (0.95+cvs20040624-14) unstable; urgency=low
> 
>    * update-grub: add support for raid1
>      (closes: #292274)
> 
>   -- Jason Thomas <jason@debian.org>  Fri,  4 Feb 2005 13:28:53 +1100
>
> 
> 
> Any idea how I tell if that is your patch?

Pull it apart and see if it's the same code?

-- 
  Peter



