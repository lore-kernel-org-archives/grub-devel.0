Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obWZB-00070e-Tk
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 20:29:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37498)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1obWZ8-0006zx-VG
 for grub-devel@gnu.org; Thu, 22 Sep 2022 20:29:14 -0400
Received: from gate.crashing.org ([63.228.1.57]:38829)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1obWZ6-0004QD-KB
 for grub-devel@gnu.org; Thu, 22 Sep 2022 20:29:14 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 28N0S8nn023847
 for <grub-devel@gnu.org>; Thu, 22 Sep 2022 19:28:09 -0500
Message-ID: <23c8cc917a2c0fd199481a4492cac1f861e5222e.camel@kernel.crashing.org>
Subject: Re: [PATCH] menu: Add ctrl-L to refresh the menu
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Fri, 23 Sep 2022 10:28:08 +1000
In-Reply-To: <20220922173614.ayneyvncbrjvo2o5@tomti.i.net-space.pl>
References: <226fd837f78c0cbafeb29bc2ce8147d5bf6a1d3f.camel@kernel.crashing.org>
 <20220922173614.ayneyvncbrjvo2o5@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.1-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Sep 2022 00:29:15 -0000

On Thu, 2022-09-22 at 19:36 +0200, Daniel Kiper wrote:
> On Wed, Aug 31, 2022 at 06:24:28PM +1000, Benjamin Herrenschmidt
> wrote:
> > This is useful on cloud instances with remote serial ports as it
> > can be
> > difficult to connect "fast enough" to get the initial menu display
> >=20
> > Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
>=20
> I am OK with this patch but it does not seem to apply on master.
> Please
> rebase and repost.

Hrm... what am I missing ?

My clone of master is at d9b4638c50b16d4722e66d334e2c1a674b4a45cc (no
commit since Aug 20)=20

I've just run git am on the email I sent on Aug 31 (retreived from my
local grub-devel archive) and it applied fine on top of the above.

Cheers,
Ben.

