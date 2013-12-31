Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxqZu-0001Hy-Pb
	for mharc-grub-devel@gnu.org; Mon, 30 Dec 2013 23:05:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48967)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VxqZo-0001Fk-VU
	for grub-devel@gnu.org; Mon, 30 Dec 2013 23:05:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VxqZk-0000Hn-9N
	for grub-devel@gnu.org; Mon, 30 Dec 2013 23:05:08 -0500
Received: from mail-oa0-x22a.google.com ([2607:f8b0:4003:c02::22a]:56577)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VxqZk-0000Fp-2U
	for grub-devel@gnu.org; Mon, 30 Dec 2013 23:05:04 -0500
Received: by mail-oa0-f42.google.com with SMTP id i4so12694541oah.15
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 20:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=oWqJfA6HVMMcxyuIA7ekAtsH6Hp5nv6dtcmeX0/YyF4=;
	b=ysHahuMiyBwbtvXi8XXvzA2HDTo2611AowCnOGAgGPS/3lv4E4labySVg1xt/voe0A
	4ibUnILKEnYQv729zHhHlG9iblRYO1RoITUKjFZW7j5o0khhY+ldikpmI3KzxXxSIFMT
	/BOKx2MSRzG7PNlWA3EnIDIAowA9BIOtW1/y3jlY8/2rVG4wSj88f7+PsvCr4r3s93A0
	7UqwRkU98jAVlNQu5yQBAJ04FqNIHJqg/ZKyCdo1/+/EBYY9P6aX/2aJCLPNzSLJuKE+
	ebP//xb7ymQY2jYpVLp1qkUme0B0JtWRpw4nXsdjVXKOb5wSqJsOdfEHALwB1xYNOnn4
	0ONQ==
X-Received: by 10.182.246.39 with SMTP id xt7mr46773748obc.16.1388462703180;
	Mon, 30 Dec 2013 20:05:03 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id
	ii8sm56727510obb.11.2013.12.30.20.05.00 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 30 Dec 2013 20:05:02 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 31 Dec 2013 12:02:15 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
Message-ID: <20131231040215.GB12355@linux-dsax.tai.apac.novell.com>
References: <20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<20131230101816.GA12355@linux-dsax.tai.apac.novell.com>
	<52C158EC.1030508@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52C158EC.1030508@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22a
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
X-List-Received-Date: Tue, 31 Dec 2013 04:05:13 -0000

On Mon, Dec 30, 2013 at 12:28:44PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 30.12.2013 11:18, Michael Chang wrote:
> > On Mon, Dec 23, 2013 at 08:43:34PM -0700, Chris Murphy wrote:
> >>
> >> On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> wrote:
> >>
> >>> Now I tend to agree that supporting config for snapshot booting
> >>> shouldn't be upstream's consideration due to it's compliexity and
> >>> dependency to system, Despite on this, I still like to ask : Did
> >>> upstream think about any patch trying to provide relative path support
> >>> for btrfs subvolume name or id's a worthy work or not?
> >>
> >> My vague recollection is that it did used to work this way before 2.00, but maybe was unintended?
> > 
> > It used to follow relative path of set-default volume, but was reverted
> > to always use absolute path of real root. It's similar to my question
> > but mine is to have a path intepretation per any subvolume set via
> > environment variable or so.
> > 
> > It will work like this way.
> > 
> > set btrfs_subvol=.snapshot_1
> > <All path intepretation by the .snapshot_1 subvolume ..>
> > 
> > set btrfs_subvol=.snapshot_2
> > <All path intepretation by the .snapshot_2 subvolume ..>
> > 
> > But this would bring ambiguous path back that I'm not sure a good idea
> > or not to have such feature.
> > 
> No. Just add $btrfs_subvol into paths that you want modified.

OK. Good to know. Though I think it could provide usefulness in some
cases but now I am also convinced that having consistent path
outweights them.

> > 
> > Yes. I think this is suggested approch for modifying grub configs.
> > What bothers me in hooking into grub-mkconfig is it takes time to
> > finish the "entire" config and will slow down snapshot tools in
> > creating the snapshot if we hook grub-mkconfig into it's post
> > processing scripts.
> > 
> > Does offer an option like `--run-script=90_btrfs_snapshot` to
> > grub-mkconfig feasible or not? My apologies if this is off topic
> > here.

Sorry I didn't make this clear. In openSUSE, we manage snapshots with
one tool called snapper. And it uses it's own metadata to describe the
snapshots (creation date, types, etc ..) and that script is actually
intended to get the snapshots named and organized from metadata
provided by snapper.

I thought this is not interested by upstream as it's not general and is
customed feature of downstream distribution, also that it would be
installed and maintained by snapper or any other package according to
feature requirments. It's submenu will be created side-by-side with
the default one we're discussing here (which's dynamically created) as
add-on to it to offer more choice.

That's why this is off topic in my mind as it seems to deviate the
discussion. :) I bumped to the issue of running grub-mkconfig slowing
down the creation process, although there could use other way to get
around it, I'd like to poke if any one has different ideas.

> > 
> Not necessarry.Read my e-mail for explanation on how to do sanely and
> raise any problems you see with it.
> 

Overall it works for me with your recipe config of dynamic entries.
The problem I had was extract_entries_configfile cannot execute
commnads due to they are jailed[1], so no entry could boot under it. 
OTOH the menu was correctly displayed.

I have no idea how to unjail the commands, subsequent tests using
configfile was successful, but not as ideal as having
extract_entries_configfile as it offers less risk on different menu
contexts, among other things.

[1]
error: setparams isn't allowed to execute in an extractor.
error: insmod isn't allowed to execute in an extractor.
error: insmod isn't allowed to execute in an extractor.
error: insmod isn't allowed to execute in an extractor.
error: insmod isn't allowed to execute in an extractor.
error: echo isn't allowed to execute in an extractor.
error: linux isn't allowed to execute in an extractor.
error: echo isn't allowed to execute in an extractor.
error: initrd isn't allowed to execute in an extractor.

Anyone can help to pointer me this?

Thanks,
Michael

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


