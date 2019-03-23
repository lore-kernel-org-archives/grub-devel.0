Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7fLy-0005Zw-T7
	for mharc-grub-devel@gnu.org; Sat, 23 Mar 2019 08:02:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42285)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1h7fLw-0005V7-MQ
	for grub-devel@gnu.org; Sat, 23 Mar 2019 08:02:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1h7fHq-0006ik-AE
	for grub-devel@gnu.org; Sat, 23 Mar 2019 07:58:07 -0400
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:57945)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@debian.org>) id 1h7fHq-0006ic-3t
	for grub-devel@gnu.org; Sat, 23 Mar 2019 07:58:06 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@debian.org>)
	id 1h7fHo-0003cv-3q; Sat, 23 Mar 2019 11:58:04 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@debian.org>)
	id 1h7fHZ-0007yo-IT; Sat, 23 Mar 2019 11:57:49 +0000
Date: Sat, 23 Mar 2019 11:57:49 +0000
From: Colin Watson <cjwatson@debian.org>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>, Steve McIntyre <93sam@debian.org>,
	Matthew Garrett <matthewgarrett@google.com>
Subject: Re: [PATCH v2 2/2] Minimise writes to EFI variable storage
Message-ID: <20190323115749.vqnxt3uz6nj47p7w@riva.ucam.org>
References: <20190322232950.x5wx2yfe5p4v6lto@riva.ucam.org>
	<20190322233118.hspegdwcvsgg6jxo@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190322233118.hspegdwcvsgg6jxo@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Sat, 23 Mar 2019 12:02:21 -0000

On Fri, Mar 22, 2019 at 11:31:18PM +0000, Colin Watson wrote:
> grub-install now reuses existing boot entries where possible, and avoids
> writing to variables when the new contents are the same as the old
> contents.  In the common upgrade case where nothing needs to change, it
> no longer writes to NVRAM at all.  It's also now slightly faster, since
> using libefivar is faster than forking efibootmgr.

After uploading this to Debian I found that it fails to build on ARM due
to -Wcast-align.  Sorry about that.  I'll post a v3 ASAP ...

-- 
Colin Watson                                       [cjwatson@debian.org]

