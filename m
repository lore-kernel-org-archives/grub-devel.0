Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dse0z-0000OK-UN
	for mharc-grub-devel@gnu.org; Thu, 14 Sep 2017 19:57:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44507)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dse0y-0000Nt-8w
	for grub-devel@gnu.org; Thu, 14 Sep 2017 19:57:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dse0v-0005nZ-7J
	for grub-devel@gnu.org; Thu, 14 Sep 2017 19:57:48 -0400
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:53387)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1dse0v-0005nE-0Z
	for grub-devel@gnu.org; Thu, 14 Sep 2017 19:57:45 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1dse0t-0000mg-UI
	for grub-devel@gnu.org; Fri, 15 Sep 2017 00:57:44 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1dse0p-00027o-6o
	for grub-devel@gnu.org; Fri, 15 Sep 2017 00:57:39 +0100
Date: Fri, 15 Sep 2017 00:57:39 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: ZFS boot environment patch
Message-ID: <20170914235739.lwvcahiy6qjevljg@riva.ucam.org>
References: <CALysVxuHzba_hgEKtAY1cZ28Ax+V13O+xBvpQ7w6cJEFcdr=Bw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALysVxuHzba_hgEKtAY1cZ28Ax+V13O+xBvpQ7w6cJEFcdr=Bw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Sep 2017 23:57:49 -0000

On Thu, Sep 14, 2017 at 09:22:01PM +0200, Paul Lagerweij wrote:
> On Wed, 13 Sep 2017 at 09:17:42PM +0100, Colin Watson wrote:
> > > On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rzeszutek Wilk wrote:
> > > > @@ -62,9 +63,15 @@ case x"$GRUB_FS" in
> > > > +   zfs_active_bootfs="`zpool list -H -o bootfs ${rpool} || true`"
> > >
> > > Is zpool usually in /sbin or such? Perhaps a full path?
> >
> > Full paths are brittle when they refer to something installed by a
> > different package.  If you need to do that kind of thing then it's
> > usually better to temporarily extend $PATH instead.
> 
> Do you mean that grub-mkconfig has its own $PATH and that I should
> temporarily change it to the user's $PATH? If so, can the 10_linux script
> see the user's $PATH?

No, that's not what we mean.  Konrad's point is that /sbin (and
/usr/sbin) may not be in $PATH when grub-mkconfig is invoked.  (I'm not
sure I agree that this is likely because grub-mkconfig is normally
invoked as root and root's $PATH normally includes /sbin, but Konrad
seems to think it's a possibility worth worrying about.)

A reasonable solution to this kind of thing is to set
PATH="$PATH:/sbin:/usr/sbin" to ensure that utilities there are
available.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

