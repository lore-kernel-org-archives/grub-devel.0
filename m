Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p89ob-0007vE-M8
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 19:52:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1p89oZ-0007v0-OH
 for grub-devel@gnu.org; Wed, 21 Dec 2022 19:52:03 -0500
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1p89oX-0007xD-SE
 for grub-devel@gnu.org; Wed, 21 Dec 2022 19:52:03 -0500
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 2BM0otI8011547;
 Wed, 21 Dec 2022 18:50:57 -0600
Message-ID: <43a641505be12b6843a9070d0847e81500361a9c.camel@kernel.crashing.org>
Subject: Re: [RESEND PATCH 0/7] serial: Add MMIO & SPCR support
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Date: Thu, 22 Dec 2022 11:50:55 +1100
In-Reply-To: <20221221141527.4cx65ksp6capzpxt@tomti.i.net-space.pl>
References: <20221201230526.881378-1-benh@kernel.crashing.org>
 <20221221141527.4cx65ksp6capzpxt@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu1 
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
X-List-Received-Date: Thu, 22 Dec 2022 00:52:04 -0000

On Wed, 2022-12-21 at 15:15 +0100, Daniel Kiper wrote:
>=20
> First of all sorry for very late reply. I sent you my comments. There
> are some important problems plus some nitpicks which have to be
> fixed.
> Though I like the patch set in general. Than you for doing this work.

Thanks ! I'll try to address all of them asap.

Cheers,
Ben.

