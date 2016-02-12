Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUJom-0003Gi-KO
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 14:55:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36751)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aUJok-0003G8-MR
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:55:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aUJog-0004xv-Lc
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:55:50 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:27700)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aUJog-0004xr-DB
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:55:46 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1CJtZFs009293
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 12 Feb 2016 19:55:36 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1CJtZb4013776
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Fri, 12 Feb 2016 19:55:35 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by userv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1CJtY0l001799;
	Fri, 12 Feb 2016 19:55:34 GMT
Received: from olila.local.net-space.pl (/10.175.239.208)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 12 Feb 2016 11:55:33 -0800
Date: Fri, 12 Feb 2016 20:55:27 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [PATCH v2 2/6] relocator: Do not use memory region if its starta
	is smaller than size
Message-ID: <20160212195527.GN3482@olila.local.net-space.pl>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-3-git-send-email-daniel.kiper@oracle.com>
	<56BDF2F7.8040908@gmail.com>
	<20160212190119.GK3482@olila.local.net-space.pl>
	<CAEaD8JMnLa4Y_7hTvPfA-ki+khw6cJ4642YLy7CYqYOrzjri6w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JMnLa4Y_7hTvPfA-ki+khw6cJ4642YLy7CYqYOrzjri6w@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	u1CJtZFs009293
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org, ian.campbell@citrix.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com,
	xen-devel@lists.xenproject.org, wei.liu2@citrix.com,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 12 Feb 2016 19:55:51 -0000

On Fri, Feb 12, 2016 at 07:12:52PM +0000, Vladimir 'phcoder' Serbinenko w=
rote:
> Le ven. 12 f=C3=A9vr. 2016 20:01, Daniel Kiper <daniel.kiper@oracle.com=
> a
> =C3=A9crit :
>
> > On Fri, Feb 12, 2016 at 03:57:59PM +0100, Vladimir '=CF=86-coder/phco=
der'
> > Serbinenko wrote:
> > > Applied, thanks
> >
> > Thanks but here
> > http://lists.gnu.org/archive/html/grub-devel/2015-07/msg00100.html
> > Andrei and later here
> > http://lists.gnu.org/archive/html/grub-devel/2015-11/msg00110.html
> > you expressed concerns that patch is wrong and it should be fixed. Do=
es
> > anything have changed?
> >
> >
> > Daniel
> >
> Yes, I changed your patch before committing

Great! Thanks a lot!

Daniel

