Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNvcE-0003ft-IG
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2021 07:19:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54824)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mNvc3-0003eP-TL
 for grub-devel@gnu.org; Wed, 08 Sep 2021 07:19:33 -0400
Received: from mout.gmx.net ([212.227.15.19]:43465)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mNvbt-0004VG-Dr
 for grub-devel@gnu.org; Wed, 08 Sep 2021 07:19:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1631099952;
 bh=qMWs3bz4QbSOhPjAAoNH3n2BaakfZSPcDh+1lf+ZQqs=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=P4uiMsBQ/fcFiPKc6kP4Bm59lis4A5ALshgnq8TjnySURcjRyKzTwP2r1UyH0cVmJ
 m1XQNeiXCwYnZqtiNCX0Jap9DRrV6kfk+na23mfBY3XMF81Tt50nGrtrGf0LU1MH9s
 an74n1QM31lY8rp22cFGuRskMR9HXYQ6UhsCvnBg=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([79.222.32.79]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MdvqW-1mydXS15Us-00b5EN; Wed, 08 Sep 2021 13:19:12 +0200
Date: Wed, 08 Sep 2021 13:18:30 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH] [PATCH] tests: Keep grub-fs-tester ziso9660 from failing
 for wrong reasons
Content-Type: text/plain; charset="utf-8"
Cc: daniel.kiper@oracle.com
References: <20210908111055.28915-1-scdbackup@gmx.net>
In-Reply-To: <20210908111055.28915-1-scdbackup@gmx.net>
Message-Id: <17468362657594783099@scdbackup.webframe.org>
X-Provags-ID: V03:K1:6ddp8Z6s/hccxzFqO1G+1AcQFfaoWzcxqV4mj7mnmXb3YIiPCdC
 Plxe4NAZYOsUIb5GO1bvyBdTSaEkDV8Vpa58YeWy7l34EPQ/GDceyF60ce2YssrlURC/F+u
 MCnGmN61oRQXddlaQumhVMDdOi+uti6fGn4nElRlR2n+vztaxcBoJO52+/4Aq4eIB/GVL4u
 JyX7uDJscMOozdvX0jjYA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:1BfYgczzovo=:jrn4SZQGo7Q+IbyLVxF2LS
 A0Vq5lMFQAp0RP+oAFjDoeRt/SEPilRooy04m8Eb02khq65VZ33Ekjggusp6PiPW2n5H2ay7t
 ULUkbX6BfiezLDTsu7swfbowgd552GSx+bO4dk7OL6FyBofnfBrL8E7topz7dbgCvkcbhotmj
 iKv3EUsSn/ucxRfWQB7WwSRIUZ3WNQhd3e9NgNannzYv/I4wNtcpmoCLDOCwcsgagdAXrQ+VA
 E6l45r//4FpmFvk4qK5UUD6GQGk44fhpmb0hTk1MbyVy7txIAjLVy2Rm/U7FlEQwgLtGlzzeU
 DAP5QtqyW3hX71cLEc8wmsX9oI5rraGWRbrF1QFGc2ErX0a1dVFt3h+2axX0+ks6FRvcYMUyZ
 s/nlcbuJUCK3zOfpAIRs2L3hmu4DtVENoWOtyDUvIJd8pvVNwWvNQZeLEk844UXagSfAXfeJJ
 XTRvcQmIVpkCCA5u4Nh+3tk+DAkqSjXa2TKj89ArRzdAjJz2KnCEBQxIq51KuW0oZD4tYhtJO
 7cprBEsqQXN0+drgFizBhOdwkfvlQlT0Zc6prGSrjNF3s29JeXd4t9AugMgvSpxcHKjQbux3W
 sQOm1lxSlQ2m++tH9ASQqgjh/mnBU+3gUqtVvOxksbOr/pTTmJKmsEXTuGhuRI5SL6JD7LO7r
 nJA/OopLi/B75UQ/tLWTgT6rRciA24NNNeRHwiDUqpddEi1k2GggN6KRx4ZXWiBoAAchgTA2s
 HKF4wCWxmhfe6+UNecu2rpAoe6X6ez80TpSGKlrkYWPMt2yA+9VuR0nFccGmRmJtUUfEpOnVy
 6ojHgMhZ3RQvGR/z327HEPAg0/aRdk5m+LYxFginAfrzcZbXeZSq8q3ZbPQvwCQPfBIycNSgH
 nYRWcrpXKB3mPeneVzvBsSQ66xZpDfnaPpcsK79tDh6rg+20Fv5uy2TiHuf9GtRWnYtO/45Wq
 Ng36wWqKH9UHa2GcxYVf0vjgfA78GQhLxVXVzYJEXn8tptbimU/BFTAFMfpsSvt1P0U0hUHnG
 KaN4DYlK1f2fh7Rzdcf+C3NRhKml8FaBy1lEwXqzWdcNnKvISqTpVyLa1NfbBARRtKc82X3tS
 ayW7eW8Fu6bZgWDzcNGGKBgS0Sarc8QaRyXyntxgKAefIr37D+x3zheNQ==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 08 Sep 2021 11:19:34 -0000

Hi,

sorry for messing up the mail subject by "[PATCH] [PATCH]". (I added one
of them already to the local commit message.)

Shall i send new mail with better subject ?


Have a nice day :)

Thomas


