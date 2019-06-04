Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY84c-00081Q-AJ
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY84W-0007yq-1r
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY7wv-0002Ye-5a
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:49:54 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35870
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY7wu-0002XK-VN
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:49:53 -0400
Received: from macbook-2.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 1192E3900148;
	Tue,  4 Jun 2019 13:49:52 +0200 (CEST)
Subject: Re: [PATCH] configure: disable arm movw/movt relocations for GCC
To: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
References: <20190604113916.31758-1-leif.lindholm@linaro.org>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <26352eb5-7884-563b-4eb0-fb0aa3617446@csgraf.de>
Date: Tue, 4 Jun 2019 13:49:51 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <20190604113916.31758-1-leif.lindholm@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Tue, 04 Jun 2019 11:57:45 -0000


On 04.06.19 13:39, Leif Lindholm wrote:
> When building for arm, we already disable movw/movt relocations for clang,
> since they are incompatible with PE.
>
> When building with bare metal GCC toolchains (like the one used in the
> travis ci scripts), we end up with these relocations again. So add an
> additional test for the '-mword-relocations' flag used by GCC.
>
> Reported-by: Alexander Graf <agraf@csgraf.de>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>


Reviewed-by: Alexander Graf <agraf@csgraf.de>


Alex



