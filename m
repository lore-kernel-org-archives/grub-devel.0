Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW51G-0000HV-Ux
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 12:36:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1cW51E-0000E7-Om
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:36:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1cW51A-0006ys-Ra
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:36:32 -0500
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:38350)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1cW51A-0006xr-MJ
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:36:28 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.84_2)
	(envelope-from <cjwatson@ubuntu.com>) id 1cW519-0002Qg-6t
	for grub-devel@gnu.org; Tue, 24 Jan 2017 17:36:27 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.84_2)
	(envelope-from <cjwatson@ubuntu.com>) id 1cW518-0001Vt-3l
	for grub-devel@gnu.org; Tue, 24 Jan 2017 17:36:26 +0000
Date: Tue, 24 Jan 2017 17:36:26 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Add fwconfig command
Message-ID: <20170124173626.GB973@riva.ucam.org>
References: <20170123234332.22379-1-mjg59@coreos.com>
	<20170124145235.GE17957@char.us.oracle.com>
	<20170124163603.GA973@riva.ucam.org>
	<20170124164057.GK19379@char.us.oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170124164057.GK19379@char.us.oracle.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.51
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
X-List-Received-Date: Tue, 24 Jan 2017 17:36:33 -0000

On Tue, Jan 24, 2017 at 11:40:57AM -0500, Konrad Rzeszutek Wilk wrote:
> On Tue, Jan 24, 2017 at 04:36:03PM +0000, Colin Watson wrote:
> > This language indicates that it's at the option of the person
> > redistributing or modifying it whether they do so under the terms of
> > version 3 or of some later version.  Matthew is not required to pick
> > one.
> 
> I mean I am reading this and it sounds like that
> too but then this is an legal aggreement and those seem to
> operate on some weird rules.
> 
> Does FSF have an unqualified answer to this?

The text Matthew uses is straight from
https://www.gnu.org/licenses/gpl.html#howto, which seems pretty
unqualified to me.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

