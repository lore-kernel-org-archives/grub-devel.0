Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JC07a-0004WT-KU
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 17:07:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JC07Y-0004V5-DC
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:07:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JC07T-0004SK-58
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:06:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JC07T-0004SH-07
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:06:55 -0500
Received: from ironport-smtp01.maxnet.net.nz ([123.100.71.100])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1JC07S-0003TS-EJ
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:06:54 -0500
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: Ao8CAJ8xgkfKWSAK/2dsb2JhbACoSw
X-IronPort-AV: E=Sophos;i="4.24,255,1196593200"; 
   d="scan'208";a="6065"
Received: from smtp02.maxnet.net.nz ([202.89.32.10])
	by ironport-smtp01.maxnet.net.nz with ESMTP; 08 Jan 2008 11:06:51 +1300
Received: from [192.168.2.90] (port166-126.ubs.maxnet.net.nz [203.89.166.126])
	by smtp02.maxnet.net.nz (Postfix) with ESMTP id 7E5066F6F3E
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 11:06:51 +1300 (NZDT)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080107220004.GA23660@thorin>
References: <1199735509.7308.68.camel@localhost.localdomain>
	<20080107220004.GA23660@thorin>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Tue, 08 Jan 2008 11:06:50 +1300
Message-Id: <1199743610.7308.77.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Debian Packaging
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
X-List-Received-Date: Mon, 07 Jan 2008 22:07:00 -0000


On Mon, 2008-01-07 at 23:00 +0100, Robert Millan wrote:
> On Tue, Jan 08, 2008 at 08:51:49AM +1300, Centurion Computer Technology (2005) Ltd wrote:
> > Hi,
> > 
> > I plan to spend some time working on the raid/lvm support which seems
> > rather broken at the moment.  To make this happen I need to be able to
> > build debian packages directly out of git as the test machines don't
> > have a dev environment, and I don't want to mess with my workstations
> > boot process.
> 
> Nice!  This is very needed.
> 
> > Robert, Can you please add the debian packaging specific stuff to the
> > git repo.
> 
> What git repo?
> 

The one Pavel setup at:
	http://repo.or.cz/w/grub2.git
(that's the project's web page, see it for download instructions)


-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



