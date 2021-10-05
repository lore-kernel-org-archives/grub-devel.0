Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mXhK3-0004PU-33
	for mharc-grub-devel@gnu.org; Tue, 05 Oct 2021 06:05:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46778)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <whitebox@nefkom.net>)
 id 1mXhJz-0004LA-Es
 for grub-devel@gnu.org; Tue, 05 Oct 2021 06:05:15 -0400
Received: from mail-out.m-online.net ([212.18.0.9]:52382)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <whitebox@nefkom.net>)
 id 1mXhJx-0002tl-3y
 for grub-devel@gnu.org; Tue, 05 Oct 2021 06:05:15 -0400
Received: from frontend02.mail.m-online.net (unknown [192.168.8.183])
 by mail-out.m-online.net (Postfix) with ESMTP id 4HNtVq3ttcz1qwHK;
 Tue,  5 Oct 2021 12:05:07 +0200 (CEST)
Received: from localhost (dynscan2.mnet-online.de [192.168.6.68])
 by mail.m-online.net (Postfix) with ESMTP id 4HNtVq2gHqz1qqkK;
 Tue,  5 Oct 2021 12:05:07 +0200 (CEST)
X-Virus-Scanned: amavisd-new at mnet-online.de
Received: from mail.mnet-online.de ([192.168.8.182])
 by localhost (dynscan2.mail.m-online.net [192.168.6.68]) (amavisd-new,
 port 10024)
 with ESMTP id vQ9DWBpuCOQ9; Tue,  5 Oct 2021 12:05:06 +0200 (CEST)
X-Auth-Info: R8CmUDmBc3VW/gwOVESvjGwYTJY109x+orDNSbtoPqOYd3Rzm5rtaRism38RfOnU
Received: from igel.home (ppp-46-244-189-170.dynamic.mnet-online.de
 [46.244.189.170])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mail.mnet-online.de (Postfix) with ESMTPSA;
 Tue,  5 Oct 2021 12:05:06 +0200 (CEST)
Received: by igel.home (Postfix, from userid 1000)
 id CBA472C0EBF; Tue,  5 Oct 2021 12:05:05 +0200 (CEST)
From: Andreas Schwab <schwab@linux-m68k.org>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Nikita Ermakov <arei@altlinux.org>,  GRUB development mailing list
 <grub-devel@gnu.org>,  Ard Biesheuvel <ard.biesheuvel@arm.com>,  Atish
 Patra <Atish.Patra@wdc.com>,  Daniel Kiper <dkiper@net-space.pl>,  Leif
 Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH v2 3/7] efi: implemented LoadFile2 initrd loading
 protocol for Linux
References: <20210602211235.377366-1-arei@altlinux.org>
 <20210602211235.377366-4-arei@altlinux.org> <87zgs3h4de.fsf@igel.home>
 <2cd1f905-8b96-131d-ccbb-34e535a030c5@gmx.de>
X-Yow: Did you move a lot of KOREAN STEAK KNIVES this trip, Dingy?
Date: Tue, 05 Oct 2021 12:05:05 +0200
In-Reply-To: <2cd1f905-8b96-131d-ccbb-34e535a030c5@gmx.de> (Heinrich
 Schuchardt's message of "Tue, 5 Oct 2021 11:45:48 +0200")
Message-ID: <87ee8zkcry.fsf@igel.home>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/27.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=212.18.0.9; envelope-from=whitebox@nefkom.net;
 helo=mail-out.m-online.net
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 05 Oct 2021 10:05:15 -0000

On Okt 05 2021, Heinrich Schuchardt wrote:

> Do you think this problem is RISC-V specific

No, I don't think so.

> and related to the series?

Since network download of the kernel works, this seems to be related to
the use of the LoadFile2 protocol.

Andreas.

-- 
Andreas Schwab, schwab@linux-m68k.org
GPG Key fingerprint = 7578 EB47 D4E5 4D69 2510  2552 DF73 E780 A9DA AEC1
"And now for something completely different."

