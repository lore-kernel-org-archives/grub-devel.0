Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9e7U-0002uV-A1
	for mharc-grub-devel@gnu.org; Tue, 01 Jan 2008 05:13:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9e7R-0002rH-Jy
	for grub-devel@gnu.org; Tue, 01 Jan 2008 05:13:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9e7M-0002hl-8u
	for grub-devel@gnu.org; Tue, 01 Jan 2008 05:13:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9e7M-0002hD-0r
	for grub-devel@gnu.org; Tue, 01 Jan 2008 05:13:04 -0500
Received: from relais.videotron.ca ([24.201.245.36])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <francisgendreau@videotron.ca>) id 1J9e7L-00016t-Np
	for grub-devel@gnu.org; Tue, 01 Jan 2008 05:13:03 -0500
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; CHARSET=US-ASCII
Received: from [192.168.0.2] ([66.130.161.69]) by VL-MO-MR004.ip.videotron.ca
	(Sun Java(tm) System Messaging Server 6.3-4.01 (built Aug  3 2007;
	32bit))
	with ESMTP id <0JTY0008AN1OG580@VL-MO-MR004.ip.videotron.ca> for
	grub-devel@gnu.org; Tue, 01 Jan 2008 05:13:01 -0500 (EST)
From: Francis Gendreau <francisgendreau@videotron.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <200712301338.46883.okuji@enbug.org>
References: <1198931806.11143.65.camel@latsun.main.fg>
	<200712301338.46883.okuji@enbug.org>
Date: Tue, 01 Jan 2008 05:12:59 -0500
Message-id: <1199182379.11143.73.camel@latsun.main.fg>
X-Mailer: Evolution 2.8.1.1 FreeBSD GNOME Team Port
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: grub-probe && statfs(2)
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
X-List-Received-Date: Tue, 01 Jan 2008 10:13:10 -0000



On Sun, 2007-12-30 at 13:38 +0100, Yoshinori K. Okuji wrote:
> Hello,
> 
> On Saturday 29 December 2007 13:36, Francis Gendreau wrote:
> > My recommendation would be relatively simple. grub_guess_root_device()
> > could simply call statfs() and extract the device name from struct
> > statfs f_mntfromname, maybe as simply as the following, but I may lack
> > of knowledge about some technologies on which this might not work (like
> > RAID ...).
> 
> Unfortunately, statfs in Linux does not return a filename. From statfs(2):
> 
>        The Linux statfs was inspired by the 4.4BSD one (but they  do  not  use
>        the same structure).
> 
> In fact, struct statfs does not contain f_mntfromname or anything equivallent 
> on Linux.
> 
> So I think it would be necessary to use statfs, only on *BSD (or if struct 
> statfs contains f_mntfromname).
> 
> Thanks,
> Okuji
> 

Well, after some googling, which I should have done before submitting, I
saw that Linux does not contain any informations required for the
operation. OpenBSD and FreeBSD does, but NetBSD do not offer this system
call.

I already wrote a patch for FreeBSD but lots of other errors makes it
almost useless. I'm currently tring to elaborate the necessary
alterations to the source so grub2 can be installed from a FreeBSD
system.

Francis Gendreau



