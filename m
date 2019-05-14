Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQYJq-00070J-U3
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 10:22:14 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36908)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQYJo-0006yb-32
	for grub-devel@gnu.org; Tue, 14 May 2019 10:22:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQYJm-0001Gx-W5
	for grub-devel@gnu.org; Tue, 14 May 2019 10:22:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47228)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hQYJi-0000hM-UW
	for grub-devel@gnu.org; Tue, 14 May 2019 10:22:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40936 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000625AbfENOV7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 14 May 2019 16:21:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 14 May 2019 16:21:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ovidiu Panait <ovidiu.panait@windriver.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-mkconfig: Use -c instead of --printf for stat
Message-ID: <20190514142157.uhgb3unb7d45kaxd@tomti.i.net-space.pl>
References: <20190514084055.12123-1-ovidiu.panait@windriver.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190514084055.12123-1-ovidiu.panait@windriver.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 14 May 2019 14:22:13 -0000

On Tue, May 14, 2019 at 11:40:55AM +0300, Ovidiu Panait wrote:
> "--printf" only works with the stat variant provided by coreutils.
>
> With busybox, stat will fail with the following error:
> stat: unrecognized option '--printf=%T'
>
> Usage: stat [OPTIONS] FILE...
>
> Signed-off-by: Ovidiu Panait <ovidiu.panait@windriver.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

