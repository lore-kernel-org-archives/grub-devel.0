Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeNap-0007s7-Ji
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 08:59:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeMtg-0007m9-0Q
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:14:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeMtc-0004JN-0M
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:14:27 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:51135)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeMtb-0004JA-QB
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:14:23 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u2BDEApE003199
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 11 Mar 2016 13:14:11 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u2BDEAfl019251
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Fri, 11 Mar 2016 13:14:10 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u2BDE70b030761;
	Fri, 11 Mar 2016 13:14:08 GMT
Received: from olila.local.net-space.pl (/10.175.176.247)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 11 Mar 2016 05:14:07 -0800
Date: Fri, 11 Mar 2016 14:14:00 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [GRUB2 PATCH v3 0/4] multiboot2: Add two extensions
Message-ID: <20160311131400.GX3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<20160309104838.GK3500@olila.local.net-space.pl>
	<CAEaD8JP3A=-f_kZtSaWxoKeFTcAYNrprkwRPviMEyXan+Ne81g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JP3A=-f_kZtSaWxoKeFTcAYNrprkwRPviMEyXan+Ne81g@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
X-Mailman-Approved-At: Fri, 11 Mar 2016 08:59:01 -0500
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
X-List-Received-Date: Fri, 11 Mar 2016 13:14:29 -0000

On Fri, Mar 11, 2016 at 01:27:32PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> On Wednesday, March 9, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > On Wed, Mar 02, 2016 at 05:51:36PM +0100, Daniel Kiper wrote:
> > > Hi,
> > >
> > > This patch series:
> > >   - enables EFI boot services usage in loaded images
> > >     by multiboot2 protocol,
> > >   - add support for multiboot2 protocol compatible
> > >     relocatable images.
> > >
> > > Earlier versions of this patch series are extensively tested
> > > and used internally at least in Oracle. It should be mentioned
> > > that this release does not change any functionality introduced
> > > by earlier releases. It just takes into account comments posted
> > > by various people.
> > >
> > > Hmmm... Ugh... Cough... Is it possible to get this stuff
> > > into 2.02 train?
> >
> > Andrei, Vladimir, ping?
> >
> They look reasonable for 2.02. Strictly speaking they're features but code

Great! Thanks a lot!

> is well isolated and the alternative is painful. I answered the individual
> mails with review.

I have some questions which I send you shortly.

> Is there a followup with updating multiboot2 docs?

Do you want to have updated docs in 2.02?

By the way, where is multiboot2 doc file, which I should update, in git tree?

Daniel

