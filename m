Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f5zpj-0000Qo-3G
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2018 16:25:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48812)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f5zpg-0000Ph-TE
	for grub-devel@gnu.org; Tue, 10 Apr 2018 16:25:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f5zpd-0004qO-PH
	for grub-devel@gnu.org; Tue, 10 Apr 2018 16:25:36 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:37858)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f5zpd-0004mH-Bi
	for grub-devel@gnu.org; Tue, 10 Apr 2018 16:25:33 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835570AbeDJUZN (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 10 Apr 2018 22:25:13 +0200
Date: Tue, 10 Apr 2018 22:25:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: caoj.fnst@cn.fujitsu.com
Cc: grub-devel@gnu.org
Subject: Re: stale comment in diskboot.S ?
Message-ID: <20180410202513.GA25917@router-fw-old.local.net-space.pl>
References: <6c344dd6-426b-84f7-0e97-da6cc81d6d9c@cn.fujitsu.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6c344dd6-426b-84f7-0e97-da6cc81d6d9c@cn.fujitsu.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 10 Apr 2018 20:25:37 -0000

On Wed, Mar 28, 2018 at 04:09:00PM +0800, Cao jin wrote:
> Hi,
>
> I was reading the code, and I want to confirm is following comment is stale?
>
> 	/*
> 	 * _start is loaded at 0x2000 and is jumped to with
> 	 * CS:IP 0:0x2000 in kernel.
> 	 */
>
> As I understand, it is loaded at 0x8000 and is jumped to with 0:0x8000.

It looks that you are right. Could you fix that comment?
I am happy to take a patch for it.

Daniel

