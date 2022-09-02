Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTxs3-0004x4-QM
	for mharc-grub-devel@gnu.org; Fri, 02 Sep 2022 00:01:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59676)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1oTxry-0004vG-BL
 for grub-devel@gnu.org; Fri, 02 Sep 2022 00:01:28 -0400
Received: from gate.crashing.org ([63.228.1.57]:32793)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1oTxrf-0003dV-4t
 for grub-devel@gnu.org; Fri, 02 Sep 2022 00:01:09 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 2823wp1X019476;
 Thu, 1 Sep 2022 22:58:54 -0500
Message-ID: <2c28b07cdfe7b33fef3d2bb50b7fef47f12bb509.camel@kernel.crashing.org>
Subject: Re: [PATCH 3/5] ns8250: Add base support for MMIO UARTs
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Sven Anderson <sven@anderson.de>
Cc: Matthias Lange <matthias.lange@kernkonzept.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Date: Fri, 02 Sep 2022 13:58:25 +1000
In-Reply-To: <d43be3663ca0777b3afe8bf3dd802819c24b2a3c.camel@kernel.crashing.org>
References: <20210318220728.495970-1-benh@kernel.crashing.org>
 <20210318220728.495970-4-benh@kernel.crashing.org>
 <CAAQhRycnu8WyieWZ8uGT7T+in_s9rASQndRtCMhkMnOibPqKOQ@mail.gmail.com>
 <d3678aae43df7d0e4e7393dbb4e7c25d0adb7cfa.camel@kernel.crashing.org>
 <d43be3663ca0777b3afe8bf3dd802819c24b2a3c.camel@kernel.crashing.org>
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
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 02 Sep 2022 04:01:28 -0000

On Wed, 2022-08-31 at 18:26 +1000, Benjamin Herrenschmidt wrote:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_addr_t mmio_base;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Access size uses ACPI defi=
nition */
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int access_size;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 };
> =C2=A0=C2=A0=C2=A0=C2=A0 };
> =C2=A0

This is buggy, access_size needs to be out of the union. I'll resend
the whole series with that patch fixed up once I'm done testing,
probably later today.

Cheers,
Ben.

