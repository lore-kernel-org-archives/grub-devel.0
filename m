Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJyD4-0007MD-96
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 07:40:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51639)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jJyD2-0007KE-5n
 for grub-devel@gnu.org; Thu, 02 Apr 2020 07:40:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jJyD1-0007Zx-6y
 for grub-devel@gnu.org; Thu, 02 Apr 2020 07:40:32 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:52795 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jJyD1-0007SE-0Q
 for grub-devel@gnu.org; Thu, 02 Apr 2020 07:40:31 -0400
Received: from [192.168.0.4] (ip5f5af30c.dynamic.kabel-deutschland.de
 [95.90.243.12])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 94A2D20646DCA;
 Thu,  2 Apr 2020 13:40:19 +0200 (CEST)
Subject: Re: [PATCH] multiboot2: enable quirk-modules-after-kernel
To: Zide Chen <zide.chen@intel.com>
References: <1585262776-191-1-git-send-email-zide.chen@intel.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <2ca789bd-63d4-a231-6bd4-c95c3d790cf0@molgen.mpg.de>
Date: Thu, 2 Apr 2020 13:40:19 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <1585262776-191-1-git-send-email-zide.chen@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Apr 2020 11:40:33 -0000

Dear Zide,


Thank you very much for your patch.

Am 26.03.20 um 23:46 schrieb Zide Chen:
> In multiboot2, currently there is no way to control where to load the
> modules. In case of user wants to reserve low address for specific
> usage, this quirk is useful.

It=E2=80=99d be great if you elaborated, where the quirk comes from, and =
how the=20
the change can be tested to reproduce your issue.

Lastly, it=E2=80=99d be great to also describe your implementation in the=
 commit=20
message, so reviewers can verify that too.

[=E2=80=A6]


Kind regards,

Paul

