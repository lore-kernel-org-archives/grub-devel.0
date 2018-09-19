Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2ctE-0001WA-2s
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 09:51:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48259)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2ctB-0001Uj-GD
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:51:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2ct6-0007ws-1o
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:51:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43506)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g2ct4-0007st-92
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:51:27 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870400AbeISNvY (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 19 Sep 2018 15:51:24 +0200
Date: Wed, 19 Sep 2018 15:51:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Sherry Zhang(BJ-RD)" <SherryZhang@zhaoxin.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: How I configure to get Unicode.pf2 and the command of grub-mkfont
Message-ID: <20180919135124.GD7003@router-fw-old.i.net-space.pl>
References: <d0df1b8c8ddb46c7b015cb3fdacf1962@zhaoxin.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d0df1b8c8ddb46c7b015cb3fdacf1962@zhaoxin.com>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Wed, 19 Sep 2018 13:51:34 -0000

On Wed, Sep 19, 2018 at 11:59:35AM +0000, Sherry Zhang(BJ-RD) wrote:
> Hi all,
> When I compile grub2.02 source code, I  can not find that the Unicode.pf2 and the command of grub-mkfont.
> How I configure to get  Unicode.pf2 and the command of grub-mkfont?
> Build:
> ./configure

I have a feeling that you do not have some fonts and tools installed on
your build machine. Sadly I do not remember the details. Please take
a look at ./configure output and code and you will know.

Daniel

