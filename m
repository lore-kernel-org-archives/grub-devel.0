Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZvoY0-0007rH-Q6
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 10:39:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55494)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZvoXx-0007mz-P7
	for grub-devel@gnu.org; Mon, 09 Nov 2015 10:39:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZvoXu-0008OI-Bh
	for grub-devel@gnu.org; Mon, 09 Nov 2015 10:39:53 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:28928)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZvoXu-0008O8-6F
	for grub-devel@gnu.org; Mon, 09 Nov 2015 10:39:50 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id tA9FdhHO025343
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 9 Nov 2015 15:39:44 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id tA9FdhcT023807
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Mon, 9 Nov 2015 15:39:43 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id tA9FdhoC029745;
	Mon, 9 Nov 2015 15:39:43 GMT
Received: from olila.local.net-space.pl (/10.175.226.53)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 09 Nov 2015 07:39:43 -0800
Date: Mon, 9 Nov 2015 16:39:36 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko"
	<phcoder@gmail.com>
Subject: Re: [PATCH v2 1/6] gitignore: Ignore *.orig, *.rej and *.swp files
Message-ID: <20151109153936.GF26902@olila.local.net-space.pl>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-2-git-send-email-daniel.kiper@oracle.com>
	<1439370297.9747.318.camel@citrix.com>
	<CAEaD8JMFnCS=m4CwxHq8v_0WhQ2aK2jT+ZOUCEyRS_buW-Z8JQ@mail.gmail.com>
	<20151109152956.GE26902@olila.local.net-space.pl>
	<5640BCFC.6090106@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <5640BCFC.6090106@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	tA9FdhHO025343
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org,
	Ian Campbell <ian.campbell@citrix.com>,
	stefano.stabellini@eu.citrix.com, andrew.cooper3@citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com, wei.liu2@citrix.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Mon, 09 Nov 2015 15:39:54 -0000

On Mon, Nov 09, 2015 at 04:34:20PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 09.11.2015 16:29, Daniel Kiper wrote:
> > On Wed, Nov 04, 2015 at 01:03:56PM +0100, Vladimir 'phcoder' Serbinen=
ko wrote:
> >> Le 12 ao=C3=BBt 2015 11:04 AM, "Ian Campbell" <ian.campbell@citrix.c=
om> a =C3=A9crit :
> >>>
> >>>
> >>> (Having written the below I see too late that this is a grub patch =
not a
> >>> Xen one, a tag in the subject for such cross posted patches would b=
e
> >> useful
> >>> please. Anyway, my opinion counts for very little in this context b=
ut I
> >>> leave it below since already I wrote it. I notice that xen.git#.git=
ignore
> >>> _does_ list *.rej, which I think is wrong...)
> >>>
> >>> On Mon, 2015-07-20 at 16:35 +0200, Daniel Kiper wrote:
> >>>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> >>>
> >>> At least *.rej and perhaps *.orig are indicative of a failed patch
> >>> application, I think I want them to appear in "git status".
> >>>
> >>> By way of comparison Linux's .gitignore includes *.orig but not *.r=
ej and
> >>> Qemu's includes neither.
> >>>
> >>> So nack to the addition of *.rej from me. I'm more or less ambivale=
nt
> >> about
> >>> *.orig.
> >>>
> >> I have to agree. You should clean up *.rej *.orig after fixing confl=
icts
> >
> > Thanks for comment on this. Could you review rest of this patchset?
> > I am working on v3 and it will be nice to take your (and others if
> > possible) comments into it.
> >
> I will go through them today

Thanks a lot!

Daniel

