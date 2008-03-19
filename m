Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jc6Pf-0007Id-RG
	for mharc-grub-devel@gnu.org; Wed, 19 Mar 2008 18:05:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jc6Pe-0007IM-97
	for grub-devel@gnu.org; Wed, 19 Mar 2008 18:05:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jc6Pc-0007Hv-Pa
	for grub-devel@gnu.org; Wed, 19 Mar 2008 18:05:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jc6Pc-0007Hq-Ma
	for grub-devel@gnu.org; Wed, 19 Mar 2008 18:05:32 -0400
Received: from mtaout3.012.net.il ([84.95.2.7])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bhyoram@zahav.net.il>) id 1Jc6Pc-0008Lb-55
	for grub-devel@gnu.org; Wed, 19 Mar 2008 18:05:32 -0400
Received: from [10.0.0.1] ([192.117.162.160]) by i_mtaout3.012.net.il
	(HyperSendmail v2004.12) with ESMTPA id
	<0JY000LKZ0NT9YO1@i_mtaout3.012.net.il> for grub-devel@gnu.org;
	Thu, 20 Mar 2008 00:19:06 +0200 (IST)
Date: Wed, 19 Mar 2008 23:58:53 +0200
From: yoram bar haim <bhyoram@zahav.net.il>
In-reply-to: <1205872633.29205.6.camel@dv>
X-012-Sender: bhyoram@inter.net.il
To: grub-devel@gnu.org
Message-id: <200803192358.54130.bhyoram@zahav.net.il>
MIME-version: 1.0
Content-type: text/plain; charset=iso-8859-8-i
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <200803162241.25560.bhyoram@zahav.net.il>
	<200803182131.29217.bhyoram@zahav.net.il>
	<1205872633.29205.6.camel@dv>
User-Agent: KMail/1.9.7
X-detected-kernel: by monty-python.gnu.org: Solaris 9.1
Subject: Re: whereis grub shell ?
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
X-List-Received-Date: Wed, 19 Mar 2008 22:05:34 -0000

On Tuesday 18 March 2008 22:37:13 Pavel Roskin wrote:
> On Tue, 2008-03-18 at 21:31 +0200, yoram bar haim wrote:
> > On Tuesday 18 March 2008 14:02:13 Robert Millan wrote:
> > > But it isn't the "grub shell" any
> >
> > So a real grub-hsell functionality does not exist anymore ?
>
> It depends on what you mean.
>
> > I work on grub2 support in the restart menu of kde4 everything (parsing
> > grub.cfg and letting the user choose boot option) works except of really
> > settings the defualt option for next boot... I can modify grub.cfg but is
> > ugly. is there a good way to do this ?
>
> In my opinion, modifying anything by directly accessing the filesystem
> on a running OS is much, much uglier.
>
> > on leggacy grub it is done simply by running "grub --batch" with pipe and
> > writing "savedefault --defualt=n" to the pipe, what can be done in grub2
> > ?
>
> There is no "savedefault".  It hasn't been implemented yet.  And if it's
> implemented, I would actually prefer that grub-emu is only allowed to do
> it by the means of hostfs, not directly.

I respcetfully disagree. I think that if possible, host filesystems should 
only be accessed as "readonly" by a bootloader. that also saves the efforts 
of implementing safe writing capabilities to all filesystems that grub can 
possibly read configuration from.
I understand that any alternative (probably exploiting reserved byte at the 
MBR or bootsector) is durty hack, so if there is an agreed way to 
implement "savedefault" but no time to do that, I will be happy to help by 
implementing it in any way that is agreed by the good people here.

again, respectfully.

-- 
This message was sent from Debian GNU/Linux lenny/sid


