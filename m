Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vxu95-0004sr-VH
	for mharc-grub-devel@gnu.org; Tue, 31 Dec 2013 02:53:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vxu90-0004pZ-9F
	for grub-devel@gnu.org; Tue, 31 Dec 2013 02:53:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vxu8v-0003rk-Is
	for grub-devel@gnu.org; Tue, 31 Dec 2013 02:53:42 -0500
Received: from mail-ob0-x230.google.com ([2607:f8b0:4003:c01::230]:45796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vxu8v-0003re-CH
	for grub-devel@gnu.org; Tue, 31 Dec 2013 02:53:37 -0500
Received: by mail-ob0-f176.google.com with SMTP id vb8so12348841obc.7
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 23:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=RI2zgzEBcMv1FtPAA5SAeFpfskJk3nTj9Nd1zFCn+uQ=;
	b=Hg8+N/J03J/JY9VyGH3v91ynrlygd7pJQB1+o2ZADCE7C5i32VkUu4mH8hv51597O2
	pSD0DEoOcUyubUP1HFtNTNqY6L0YbFzbeKIFgD723YsKP3qbnFh3/+QWLzGe2Dtbob1f
	AyRlKD5yYR0TTGqTj3sCeXpCgDhz3PZURx9pyC6OfK5ovC1lbc75xrV5usjJIkXUkfGI
	a7yFp1Nh7PeldZEwRRtq9Kw9WVk+0c3fSDM+Uuriu6menoUL56Re6cMyajTbE92N+xKa
	fOxg/TCe6L0wBgEsL9vsZOylfQWQZ1tb0rwuHHRwidJNieJlRV5PP2pDMP670Do07d0H
	j36w==
X-Received: by 10.182.196.3 with SMTP id ii3mr46573901obc.11.1388476416496;
	Mon, 30 Dec 2013 23:53:36 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id qh4sm57466427obc.4.2013.12.30.23.53.33
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 30 Dec 2013 23:53:35 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 31 Dec 2013 15:50:48 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
Message-ID: <20131231075048.GA16706@linux-dsax.tai.apac.novell.com>
References: <52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<20131230101816.GA12355@linux-dsax.tai.apac.novell.com>
	<52C158EC.1030508@gmail.com>
	<CAA91j0VfXta+pQGDgOmBEBG=VO0qre--XnfsikY=gBO47eGSXw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAA91j0VfXta+pQGDgOmBEBG=VO0qre--XnfsikY=gBO47eGSXw@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::230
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
X-List-Received-Date: Tue, 31 Dec 2013 07:53:46 -0000

On Mon, Dec 30, 2013 at 03:52:36PM +0400, Andrey Borzenkov wrote:
> On Mon, Dec 30, 2013 at 3:28 PM, Vladimir 'φ-coder/phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > On 30.12.2013 11:18, Michael Chang wrote:
> >> On Mon, Dec 23, 2013 at 08:43:34PM -0700, Chris Murphy wrote:
> >>>
> >>> On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> wrote:
> >>>
> >>>> Now I tend to agree that supporting config for snapshot booting
> >>>> shouldn't be upstream's consideration due to it's compliexity and
> >>>> dependency to system, Despite on this, I still like to ask : Did
> >>>> upstream think about any patch trying to provide relative path support
> >>>> for btrfs subvolume name or id's a worthy work or not?
> >>>
> >>> My vague recollection is that it did used to work this way before 2.00, but maybe was unintended?
> >>
> >> It used to follow relative path of set-default volume, but was reverted
> >> to always use absolute path of real root. It's similar to my question
> >> but mine is to have a path intepretation per any subvolume set via
> >> environment variable or so.
> >>
> >> It will work like this way.
> >>
> >> set btrfs_subvol=.snapshot_1
> >> <All path intepretation by the .snapshot_1 subvolume ..>
> >>
> >> set btrfs_subvol=.snapshot_2
> >> <All path intepretation by the .snapshot_2 subvolume ..>
> >>
> >> But this would bring ambiguous path back that I'm not sure a good idea
> >> or not to have such feature.
> >>
> > No. Just add $btrfs_subvol into paths that you want modified.
> 
> I do not think that even this is required. We already have
> ${config_directory} so configuraton simply can be done relative to it.

Thanks for pointing me this. I think we can try to figure out
subvolume dynamically by combining it with ${prefix}. The script would
look like this.

regexp --set=prefix_path "(/.*)" "$prefix"
regexp --set=config_directory_path "(/.*)" "$config_directory"
regexp --set=subvol "(.*)$prefix_path" "$config_directory_path"

if [ -n "$subvol" -a -d "$subvol" ]; then
  rootflags="rootflags=subvol=${subvol}"
else
  rootflags=""
  subvol=""
fi

linux ${subvol}/boot/kernel $rootflags
initrd ${subvol}/boot/initrd

Thanks,
Michael

> 
> >>
> >> Yes. I think this is suggested approch for modifying grub configs.
> >> What bothers me in hooking into grub-mkconfig is it takes time to
> >> finish the "entire" config and will slow down snapshot tools in
> >> creating the snapshot if we hook grub-mkconfig into it's post
> >> processing scripts.
> >>
> >> Does offer an option like `--run-script=90_btrfs_snapshot` to
> >> grub-mkconfig feasible or not? My apologies if this is off topic
> >> here.
> >>
> > Not necessarry.Read my e-mail for explanation on how to do sanely and
> > raise any problems you see with it.
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Michael Chang
Software Engineer
Rm. B, 26F, No.216, Tun Hwa S. Rd., Sec.2
Taipei 106, Taiwan, R.O.C
+886223760030
mchang@suse.com
SUSE

