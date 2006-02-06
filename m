Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F69G2-0005SX-9z
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2006 11:30:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F69Fy-0005Rv-Gn
	for grub-devel@gnu.org; Mon, 06 Feb 2006 11:30:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F69Fw-0005RL-Mu
	for grub-devel@gnu.org; Mon, 06 Feb 2006 11:30:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F69Fw-0005RH-It
	for grub-devel@gnu.org; Mon, 06 Feb 2006 11:30:24 -0500
Received: from [66.111.43.50] (helo=ns2.zorus.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.52) id 1F69FW-0002Wd-E6
	for grub-devel@gnu.org; Mon, 06 Feb 2006 11:29:58 -0500
Received: (from apache@localhost)
	by ns2.zorus.com (8.11.6/8.11.6) id k16Gmd101794;
	Mon, 6 Feb 2006 11:48:39 -0500
X-Authentication-Warning: ns2.zorus.com: apache set sender to jon@raiford.org
	using -f
Received: from mauve.labware.com ([208.253.125.2])
	(SquirrelMail authenticated user jon@raiford.org)
	by www.raiford.org with HTTP; Mon, 6 Feb 2006 11:48:39 -0500 (EST)
Message-ID: <51850.208.253.125.2.1139244519.squirrel@www.raiford.org>
In-Reply-To: <87r76gy5g7.fsf@xs4all.nl>
References: <jbm.20060203130656.5c42a492@eps33-13> 
	<8764nve1ic.fsf@xs4all.nl><1113.213.81.186.66.1139225681.squirrel@mail
	.morph.sk> <87r76gy5g7.fsf@xs4all.nl>
Date: Mon, 6 Feb 2006 11:48:39 -0500 (EST)
From: jon@raiford.org
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.0-1.7.ct
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3
Importance: Normal
Subject: Re: booting grub, loading kernels and unloading kernels question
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
X-List-Received-Date: Mon, 06 Feb 2006 16:30:27 -0000

>Did you use GRUB 2 CVS?

Yes.

>> When I tried to boot against it, I saw the initial Grub welcome message,
>> but it immediately gave an error message.  I don't have the error message
>> to show as I've rebuilt the machine with extra partitions this
>> time.  I can now try dedicating one for /boot and possibly one for grub
>> itself (running the grub-install seemed to insist on one).
>
>Right, the reason for that is that the firmware can't load from ext2 (or
>whatever you use). So you need a HFS+ partition as /boot (assuming you use
>an apple).

I'm still a little confused by this.  In Gentoo at least, yaboot does not
require a /boot partition, but it does require the apple bootstrap
partition.  This is created by using the 'b' command in mac-fdisk, which
creates an 800k HFS partition.  Once created, mkofboot is run to format
the bootstrap partition and copy the yaboot files to it.  This is the
location where I put the grubof.modules and grub.cfg files.

For grub to work, does this partition need to be larger and then mounted
as /boot in Linux?

Or do I need a separate /boot partition, but it must be an HFS partition?

Can I see your /etc/fstab and partition map?  It might be easier for me to
just duplicate what you have.  Once I get it working, I can figure out
exactly what the requirements are.  For what its worth, I'm setting this
up on a MacMini with 256MB.  Not sure if that should make a difference.

I did try setting up separate /boot and /boot/grub partitions, but didn't
think these needed to be HFS.  I assumed that once grub was running from
the bootstrap partition it was no longer neccessary to stay within HFS.

>> Alternatively, is there a description of the layout of the grub2 code so I
>> can follow the process myself to figure it out?  I'm a developer, but I'm
>> having some difficulty figuring out the organization as I poke around.
>> Would the documentation for grub legacy help?  Is there some general
>> information floating around that I haven't found yet?
>
>I will write something for the wiki this evening or tomorrow, if nothing
>is there about the organisation of the code. Otherwise I'll point you to
>the
>right documents.

Have you looked into this yet?  I was hoping to dig through the code
before sending this email :)  I feel like I'm doing something
fundamentally wrong and it might be easier just following the logic..

Thanks,

Jon


