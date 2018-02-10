Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ekXDq-0005SJ-4w
	for mharc-grub-devel@gnu.org; Sat, 10 Feb 2018 10:37:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35234)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ekXDm-0005Qb-7j
	for grub-devel@gnu.org; Sat, 10 Feb 2018 10:37:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ekXDh-0007nK-F1
	for grub-devel@gnu.org; Sat, 10 Feb 2018 10:37:46 -0500
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:42915)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1ekXDh-0007mZ-8v
	for grub-devel@gnu.org; Sat, 10 Feb 2018 10:37:41 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1ekXDg-0005q4-01
	for grub-devel@gnu.org; Sat, 10 Feb 2018 15:37:40 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1ekXDb-0008QC-5c
	for grub-devel@gnu.org; Sat, 10 Feb 2018 15:37:35 +0000
Date: Sat, 10 Feb 2018 15:37:35 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] build: Use pkg-config to find Freetype
Message-ID: <20180210153735.bi3bcy534vvibwln@riva.ucam.org>
References: <20180125122358.vw56kntowh4b37if@riva.ucam.org>
	<20180129173511.GF30244@router-fw-old.local.net-space.pl>
	<20180130215715.vfgtjlqr5ncj7gc4@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180130215715.vfgtjlqr5ncj7gc4@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Sat, 10 Feb 2018 15:37:49 -0000

On Tue, Jan 30, 2018 at 09:57:15PM +0000, Colin Watson wrote:
> Thanks for your other comments; I'll follow up in a moment with
> corrected patches.

Has anyone had a chance to review these?  I'd be happy to deal with
actually committing them if they look OK.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

