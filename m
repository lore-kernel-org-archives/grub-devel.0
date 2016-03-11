Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeUuB-0006c6-Cn
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 16:47:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44647)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeRBs-0007t0-3O
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:49:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeRBo-0001wm-3A
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:49:32 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:45730)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeRBn-0001wi-T3
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:49:28 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u2BHnKHh017215
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 11 Mar 2016 17:49:20 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u2BHnJRr024497
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Fri, 11 Mar 2016 17:49:20 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u2BHnHGj000959;
	Fri, 11 Mar 2016 17:49:18 GMT
Received: from olila.local.net-space.pl (/10.175.176.247)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 11 Mar 2016 09:49:17 -0800
Date: Fri, 11 Mar 2016 18:49:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [GRUB2 PATCH v3 0/4] multiboot2: Add two extensions
Message-ID: <20160311174910.GM3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<20160309104838.GK3500@olila.local.net-space.pl>
	<CAEaD8JP3A=-f_kZtSaWxoKeFTcAYNrprkwRPviMEyXan+Ne81g@mail.gmail.com>
	<20160311131400.GX3500@olila.local.net-space.pl>
	<CAEaD8JOsY6DrGRcouuQ8hWQBU4V5S9B5DOCTYZD2Si1otAYeoA@mail.gmail.com>
	<20160311163233.GD3500@olila.local.net-space.pl>
	<CAEaD8JM7rP5TC8zrW-LT1vdXaCCj4c5DiS-DnS+xwq4p3iyKPQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JM7rP5TC8zrW-LT1vdXaCCj4c5DiS-DnS+xwq4p3iyKPQ@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
X-Mailman-Approved-At: Fri, 11 Mar 2016 16:47:25 -0500
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Fri, 11 Mar 2016 17:49:33 -0000

On Fri, Mar 11, 2016 at 06:33:15PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> On Friday, March 11, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > On Fri, Mar 11, 2016 at 04:44:00PM +0100, Vladimir 'phcoder' Serbinenko
> > wrote:
> >
> > [...]
> >
> > > multiboot2 spec is a rolling update.
> >
> > OK. So, I think that we should do this in that way:
> >   - apply this patch series after polishing;
> >     I hope that it will happen next week,
>
>   - update multiboot2 doc,
> >   - add grub_relocator32_efi;
> >     should it be 2.02 goal?
> >
> Only if it's small
>
> >   - agree and add support for ELF relocations;
> >     should it be 2.02 goal?
> >
> Full ELF relocations are definitely not for 2.02
>
> >
> > Does it make sense?
> >
> yes

Great! Stay tuned... I will polish and repost this patch series next week.

Daniel

