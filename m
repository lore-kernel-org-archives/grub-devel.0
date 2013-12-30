Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxZyK-00024R-MR
	for mharc-grub-devel@gnu.org; Mon, 30 Dec 2013 05:21:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49207)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VxZyD-00023d-6Q
	for grub-devel@gnu.org; Mon, 30 Dec 2013 05:21:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VxZy7-0003ZJ-Jt
	for grub-devel@gnu.org; Mon, 30 Dec 2013 05:21:13 -0500
Received: from mail-oa0-x22e.google.com ([2607:f8b0:4003:c02::22e]:65013)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VxZy7-0003ZF-Di
	for grub-devel@gnu.org; Mon, 30 Dec 2013 05:21:07 -0500
Received: by mail-oa0-f46.google.com with SMTP id o6so11848314oag.33
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 02:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=sD1MiJ5UFpqElK1BOwTX5RFkRxqbPX6MBEw+PENfdo4=;
	b=fFs3Q8w3yDZK+TTrn5dCVXsWIcc2xyaa2OGpPiYHbHE+mtrOGGr8+0gicA4WHNp6qv
	dKUoCDdzFcLYcQqqyHa1n58QdOaOLFROH9PNvNlery4zqPgYUo0DBZJ6eh5T4mSPUFD+
	0/YoeeIbJn0v91BPlO3ebntxB/tDeSyYGY7CfUFOqAbfAVdkoLBM6bfoamogM1ugpU45
	uICI8eTOp3iTiaEq9nRbPPSok2IpqO3dgfga/nNR0pub7pk8OY4KA7obLS2rGSNT6pDg
	zS0B1cO5DT/OAOrdPnnR/ib/cjllPX8cQ/yetJzUmd24vSUaEh5MyfYulMGTzbvr7ffl
	6Rog==
X-Received: by 10.60.73.36 with SMTP id i4mr7385524oev.1.1388398866553;
	Mon, 30 Dec 2013 02:21:06 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id fz6sm53247699obb.3.2013.12.30.02.21.00
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 30 Dec 2013 02:21:03 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Mon, 30 Dec 2013 18:18:16 +0800
From: Michael Chang <mchang@suse.com>
To: Chris Murphy <lists@colorremedies.com>
Subject: Re: booting btrfs
Message-ID: <20131230101816.GA12355@linux-dsax.tai.apac.novell.com>
References: <CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 30 Dec 2013 10:21:19 -0000

On Mon, Dec 23, 2013 at 08:43:34PM -0700, Chris Murphy wrote:
> 
> On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> wrote:
> 
> > Now I tend to agree that supporting config for snapshot booting
> > shouldn't be upstream's consideration due to it's compliexity and
> > dependency to system, Despite on this, I still like to ask : Did
> > upstream think about any patch trying to provide relative path support
> > for btrfs subvolume name or id's a worthy work or not?
> 
> My vague recollection is that it did used to work this way before 2.00, but maybe was unintended?

It used to follow relative path of set-default volume, but was reverted
to always use absolute path of real root. It's similar to my question
but mine is to have a path intepretation per any subvolume set via
environment variable or so.

It will work like this way.

set btrfs_subvol=.snapshot_1
<All path intepretation by the .snapshot_1 subvolume ..>

set btrfs_subvol=.snapshot_2
<All path intepretation by the .snapshot_2 subvolume ..>

But this would bring ambiguous path back that I'm not sure a good idea
or not to have such feature.

> 
> > Thanks.  It can be a solution for some use cases but for the one I
> > want to achieve it's insufficent. What I'm looking for is to list the
> > available snapshots in the boot menu for selecting and then booting to
> > it.
> 
> OK in that case the tool creates the snapshots, modifies its fstab, and updates grub.cfg so they're displayed.
> 
> Direct editing of grub.cfg is fragile in that the user could run grub-mkconfig at any time. It's better for the tool to use an existing entry as a template, and add snapshot entries to 40_custom, then run grub-mkconfig.

Yes. I think this is suggested approch for modifying grub configs.
What bothers me in hooking into grub-mkconfig is it takes time to
finish the "entire" config and will slow down snapshot tools in
creating the snapshot if we hook grub-mkconfig into it's post
processing scripts.

Does offer an option like `--run-script=90_btrfs_snapshot` to
grub-mkconfig feasible or not? My apologies if this is off topic
here.

Regards,
Michael


> 
> Another thing to note is that there are UEFI computers shipping that don't have USB initialized by the firmware by default at boot time. So the user couldn't use this menu on such systems - which some have suggested will become increasingly common. This implies a snapshot tool that provides the UI to choose snapshots prior to rebooting into that snapshot.
> 
> > Meanwhile the snapshot is not for os installation,
> > people occasionally want to boot into it for special reasons like he
> > want to find from when his system performance start downgrading. I'd
> > consider such multiboot should not consider os installtion be in
> > snapshots .. because it makes no sense.
> 
> I understand. I mean it's eventually feasible for a single Btrfs volume to contain multiple distributions in their own subvolumes, because Btrfs volumes are designed to be large, and easily extend to multiple devices.
> 
> It's essentially the same as multiboot without Btrfs at all, the core.img would point to a stable "master" grub.cfg that in turn uses configfile to point to the grub.cfg for each distribution. Each distribution maintains its own grub.cfg without modifying the "master" that core.img is pointing to. It would be nice if distributions made this configuration easy for users to implement.
> 
> I think this might be better than doing it with set-default and leave that strictly a user domain function/short cut to being able to mount without -o subvol= option.
> 
> > 
> >> 
> >> I think the idea of snapshots in the domain of a boot manager/boot loader is really overly complicated. For another thing, it's not really appropriate to do a rollback and then immediately start modifying it by booting from it. What you'd want to do is snapshot the rollback, and then use that "cloned" copy of the rollback, leaving the original rollback in place. Otherwise the provenance of that <inserttime> snapshot is obliterated.
> > 
> > I think that's like seed device and yes there should have such
> > handling in initrd to use a clone copy of read-only snapshots when
> > your kernel parameters are asking to mount it as /.
> 
> Yes good point. Your snapshot tool could first create a read only snapshot, then for no space cost also create a rw snapshot of the read only one, then add the rw snapshot to the grub.cfg. The tool could give the user the option to always "revert" the changes caused by booting a snapshot - this would cause the rw snapshot being deleted and a new rw snapshot created from the read only one.
> 
> 
> Chris Murphy
> 

-- 
Michael Chang
Software Engineer
Rm. B, 26F, No.216, Tun Hwa S. Rd., Sec.2
Taipei 106, Taiwan, R.O.C
+886223760030
mchang@suse.com
SUSE

