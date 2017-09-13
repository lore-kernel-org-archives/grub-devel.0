Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dsE6l-0003Yp-D2
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 16:18:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48470)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dsE6g-0003YX-Rq
	for grub-devel@gnu.org; Wed, 13 Sep 2017 16:17:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dsE6c-0003Hs-2Z
	for grub-devel@gnu.org; Wed, 13 Sep 2017 16:17:58 -0400
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:38147)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1dsE6b-0003Ft-S3
	for grub-devel@gnu.org; Wed, 13 Sep 2017 16:17:53 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1dsE6a-0004rN-9z
	for grub-devel@gnu.org; Wed, 13 Sep 2017 21:17:53 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1dsE6Q-0000Nh-DU
	for grub-devel@gnu.org; Wed, 13 Sep 2017 21:17:42 +0100
Date: Wed, 13 Sep 2017 21:17:42 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: ZFS boot environment patch
Message-ID: <20170913201742.dlvt7lag44x3wry3@riva.ucam.org>
References: <CALysVxs9WP0O17DVWKdPDdmDDyc3UhoyU9YFQgevE96XT2Lkbw@mail.gmail.com>
	<20170913150248.GB10319@char.us.oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170913150248.GB10319@char.us.oracle.com>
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
X-List-Received-Date: Wed, 13 Sep 2017 20:18:00 -0000

On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rzeszutek Wilk wrote:
> On Fri, Sep 01, 2017 at 01:31:28PM +0200, Paul Lagerweij wrote:
> > +zfs_be="0"
> 
> Why not just
> 
> zfs_be=
> 
> And then you can just check for zfs_be having an value instead of for 1 or 0?
> 
> Or alternatively,
> 
> zfs_be=0
> 
> and then you can do if [ $zfs_be -ne 0 ]; .. or such?

If you're going to do the latter, it doesn't matter whether you assign
it as "0" or 0.  Shell variables are untyped.

I think this is excessively nitpicky though.  There's no single way to
do boolean shell variables that everyone agrees with, and [ "$foo" = 1 ]
is a perfectly reasonable idiomatic choice.  There's very little to
choose between that and the other options you suggest, making it a
purely stylistic question.  (I've been known to do 'foo=false' or
'foo=:' and then 'if "$foo"; then ...', but a lot of people have an
allergic reaction to that one.)

> > @@ -62,9 +63,15 @@ case x"$GRUB_FS" in
> >  	fi;;
> >      xzfs)
> >  	rpool=`${grub_probe} --device ${GRUB_DEVICE} --target=fs_label 2>/dev/null || true`
> > -	bootfs="`make_system_path_relative_to_its_root / | sed -e "s,@$,,"`"
> > -	LINUX_ROOT_DEVICE="ZFS=${rpool}${bootfs}"
> > -	;;
> > +	zfs_active_bootfs="`zpool list -H -o bootfs ${rpool} || true`"
> 
> Is zpool usually in /sbin or such? Perhaps a full path?

Full paths are brittle when they refer to something installed by a
different package.  If you need to do that kind of thing then it's
usually better to temporarily extend $PATH instead.

(I'm slightly surprised that the whole edifice of grub-mkconfig doesn't
currently appear to touch anything in /sbin or /usr/sbin, or if it does
it doesn't seem to have any particular handling for it.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

