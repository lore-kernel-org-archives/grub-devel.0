Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGeJ2-0006Gf-LU
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 02:44:28 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34765)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeJ0-0006G5-DJ
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:44:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeIz-0001mb-EC
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:44:26 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:35999)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>)
	id 1hGeIy-0001kT-GD; Wed, 17 Apr 2019 02:44:25 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1hGeIv-0008Lj-6Q; Wed, 17 Apr 2019 06:44:21 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1hGeIu-0005Em-Kv; Wed, 17 Apr 2019 07:44:20 +0100
Date: Wed, 17 Apr 2019 07:44:20 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Leif Lindholm <leif.lindholm@linaro.org>, Alexander Graf <agraf@csgraf.de>,
	Julien ROBIN <julien.robin28@free.fr>, bug-grub@gnu.org
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
Message-ID: <20190417064420.ozl7mpgncnq35ja2@riva.ucam.org>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190417055009.3449-1-xypron.glpk@gmx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Wed, 17 Apr 2019 06:44:27 -0000

On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
> Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
> boundary") grubarm.efi crashes. Let's revert it.
> 
> a51f953f4ee8 ("mkimage: Align efi sections on 4k boundary")
> Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
> ---
> As Alexander Graf pointed out in a private mail without his patch
> Qcom ARM notebooks did not work. So I am sending this as an RFC.

In that case it doesn't seem terribly productive to propose reverting
it, RFC or not.  If we can't figure out a better approach, making the
value architecture-specific using #ifdef or similar would be more
constructive.

(However, hopefully somebody with more domain expertise than me can
actually track down the problem properly.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

