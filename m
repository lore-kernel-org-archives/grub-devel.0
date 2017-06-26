Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dPPyi-0007vY-1W
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2017 05:06:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48297)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dPPyf-0007ti-EW
	for grub-devel@gnu.org; Mon, 26 Jun 2017 05:06:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1dPPyb-00077P-GQ
	for grub-devel@gnu.org; Mon, 26 Jun 2017 05:06:37 -0400
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:57671)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1dPPyb-000779-9O
	for grub-devel@gnu.org; Mon, 26 Jun 2017 05:06:33 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <cjwatson@ubuntu.com>) id 1dPPyV-0004wW-L4
	for grub-devel@gnu.org; Mon, 26 Jun 2017 10:06:32 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1dPPyO-0001BZ-4e
	for grub-devel@gnu.org; Mon, 26 Jun 2017 10:06:20 +0100
Date: Mon, 26 Jun 2017 10:06:20 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Possible regression in e2fsprogs-1.43.4  [RESOLVED]
Message-ID: <20170626090620.3gkytlogoeuqpcs2@riva.ucam.org>
References: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
	<20170623195318.cfs4ftpmy5nhcccy@thunk.org>
	<20170623232935.13fa4688@leda>
	<048DD704-9937-4E2F-9BBD-2430CB734E2D@illumenos.com>
	<F43FD2C9-608B-4D5E-A61A-749993688E61@illumenos.com>
	<20170626024019.hni2k6uwfb7sknaw@thunk.org>
	<53DF6A08-AA60-4A9C-BD29-46475DAB528A@illumenos.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53DF6A08-AA60-4A9C-BD29-46475DAB528A@illumenos.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Painless-Spam-Score: 1.3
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
X-List-Received-Date: Mon, 26 Jun 2017 09:06:38 -0000

On Mon, Jun 26, 2017 at 08:46:48AM +0200, Felipe A Rodriguez wrote:
> On Jun 26, 2017, at 4:40 AM, Theodore Ts'o <tytso@mit.edu> wrote:
> > On Sun, Jun 25, 2017 at 08:16:39PM +0200, Felipe A Rodriguez wrote:
> >> Sysllinux chain-loading is not a factor (GRUB 2.00 still fails to
> >> boot w/o it).  GRUB 2.02 does resolve the issue.  The command line
> >> for 2.02 required a “-p” switch which 2.00 does not.  This probably
> >> caused an uncaught and unnoticed failure during installation in my
> >> previous testing.
[...]
> > So when you say that enabling the 64-bit file system feature causes a
> > regression by causing Grub to fail to be able to read the root file
> > system, I have to respectfully disagree.  I do it all the time when I
> > reboot my kernel, and it Works For Me...
> 
> Huh ???  I indicated GRUB 2.00 stopped working with the upgrade to 1.43.4, but GRUB 2.02 works fine.

Yes - I think this is to be expected since support for the 64-bit
feature was only added in 2.02.  (See the NEWS file, or commit
073b57bb8e2d688f33198f97076d01cea4455d7f.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

