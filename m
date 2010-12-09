Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PQngl-0004Kr-7p
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2010 16:06:07 -0500
Received: from [140.186.70.92] (port=48524 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PQn2L-0002ER-Rx
	for grub-devel@gnu.org; Thu, 09 Dec 2010 15:24:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PQmTV-000606-08
	for grub-devel@gnu.org; Thu, 09 Dec 2010 14:48:22 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:50280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PQmTU-0005ym-T3
	for grub-devel@gnu.org; Thu, 09 Dec 2010 14:48:20 -0500
Authentication-Results: cdptpa-omtalb.mail.rr.com smtp.user=psusi@cfl.rr.com;
	auth=pass (PLAIN)
X-Authority-Analysis: v=1.1 cv=Inhw+Jdt7z1D3BivGPfn2aw54OvUEJw5lAn/booRZkE=
	c=1 sm=0 a=8nJEP1OIZ-IA:10 a=pg4Dpxby4z7sZisWVyJ9NA==:17
	a=6UHOgz2Oq9M6MrSiv2UA:9 a=UZBFLPYUC8OT27il2W4A:7
	a=Q24tvMlaTp_lo55QLd2awlMPSvwA:4 a=wPNLvfGTeEIA:10
	a=pg4Dpxby4z7sZisWVyJ9NA==:117
X-Cloudmark-Score: 0
X-Originating-IP: 72.242.190.170
Received: from [72.242.190.170] ([72.242.190.170:1542] helo=[10.1.1.235])
	by cdptpa-oedge04.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTPA
	id 0E/50-13137-E72310D4; Thu, 09 Dec 2010 19:48:15 +0000
Message-ID: <4D01328D.9050503@cfl.rr.com>
Date: Thu, 09 Dec 2010 14:48:29 -0500
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.9.2.12) Gecko/20101027 Thunderbird/3.1.6
MIME-Version: 1.0
To: Neil Brown <neilb@suse.de>
References: <AANLkTinhWh4FQ7q=Vkym_fd9aucXLMhgzgFuw23Z9o59@mail.gmail.com>	<4CF55680.5010703@cfl.rr.com>	<20101201092508.7023f974@notabene.brown>	<4CF81A16.2010606@cfl.rr.com>	<20101203123615.6edce071@notabene.brown>	<4CF860EB.7010005@cfl.rr.com>
	<20101209094354.4c6aaa93@notabene.brown>
In-Reply-To: <20101209094354.4c6aaa93@notabene.brown>
X-Enigmail-Version: 1.1.1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Cc: linux-raid@vger.kernel.org,
	The development of GNU GRUB <grub-devel@gnu.org>,
	John Sheu <john.sheu@gmail.com>
Subject: Re: Software RAID and Fakeraid
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Dec 2010 21:06:06 -0000

On 12/8/2010 5:43 PM, Neil Brown wrote:
> Could you install to both??  Maybe not...

For a fakeraid raid1 you could do both, or either.  For a conventional
md raid1, or a fakeraid raid0 ( or raid5/6 ) you can not.

> What exactly needs to be installed?  My understanding is that you need to
> install a boot block which cal load a larger chunk from some fixed location,
> and the larger chunk understands raid and filesystems and everything and can
> figure out what to do.
> Where do you install that larger chunk??

The larger chunk is called the core image in grub terminology.  It is
generated during installation and written to /boot/grub/core.img and
contains the main kernel plus all disk, filesystem, and abstraction
modules required to access /boot/grub and load more modules and the
config file from there.  The MBR can be written with blocklists directly
pointing to that file, but this is inherently unreliable ( and not even
possible on some filesystems that do things like tail packing ) so it is
preferred to copy the core image to the embed area immediately following
the MBR, or to the BIOS boot partition if you are using GPT.

> I'd be happy to get mdadm to provide useful information for grub if I knew
> what information was needed, and knew that grub would use it.
> It would probably be an extension to "mdadm --detail --export".

What grub really needs to know is whether or not the array is accessible
via the bios int 13.  If it is not, then we need to figure out which
abstraction modules are needed to access the array ( md and possibly lvm
), build them into the core image, and install the mbr and core image to
the underlying physical disks.  If it is an int13 device, then the md
module is not required.

If mdadm --detail --export lists the metadata type being used, we can
probably use that to infer whether it is conventional md metadata, or
fakeraid metadata, and thus assume int13 access, but it might be better
to get a more explicit statement from mdadm about whether it is fakeraid
or some kind of pure software raid, whether it be conventional md or
otherwise.

Things get a little tricky with md using the whole disks instead of
partitions in them.  In that case, it is simply not possible to install
grub if using 1.1.  For 0.9 and 1.0, it is possible iff it is a
partitioned array and therefore, the primary component disk appears to
have a valid partition table and embed area and the stripe size is >=
32k ( except for raid1 ).  Even then it is only possible to install grub
to the primary disk, which obviously means you can not boot if that disk
fails, so this isn't a desirable setup.

I suppose it could be possible to install with 1.2, if mdadm can point
grub to a location it can install the core to, instead of the embed area
( since the md metadata is there ).  This would probably be the leftover
space at the end of the disk, that is not part of a stripe ( but still
needs to be >= 32k ).  This would even allow you to install to all
components and have redundant boot from each of them.

