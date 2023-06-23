Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCfsu-0003Go-Ss
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 08:27:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.sewell@cantab.net>)
 id 1qCdDD-0001xb-F2
 for grub-devel@gnu.org; Fri, 23 Jun 2023 05:36:15 -0400
Received: from mta01.prd.rdg.aluminati.org ([94.76.243.214])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.sewell@cantab.net>)
 id 1qCdDA-0001b2-KI
 for grub-devel@gnu.org; Fri, 23 Jun 2023 05:36:14 -0400
Received: from mta01.prd.rdg.aluminati.org (localhost [127.0.0.1])
 by mta01.prd.rdg.aluminati.org (Postfix) with ESMTP id 3F760203E2
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:28:29 +0100 (BST)
Authentication-Results: mta01.prd.rdg.aluminati.org; dkim=pass (2048-bit key;
 unprotected) header.d=cantab.net header.i=@cantab.net header.a=rsa-sha256
 header.s=dkim header.b=LFTjSdey; dkim-atps=neutral
Received: from localhost (localhost [127.0.0.1])
 by mta01.prd.rdg.aluminati.org (Postfix) with ESMTP id 3C89C203AD
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:28:29 +0100 (BST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=cantab.net; h=
 user-agent:message-id:date:date:x-mailer:subject:subject:from
 :from:received:received:received; s=dkim; t=1687512508; bh=VJvXw
 fp+W+zxXfnvn9e2pEavkZ43lBlg5Dfu03WPW+s=; b=LFTjSdey2Sio7kxjjfDY+
 alSsm+vvoAjYU+Iszsm/KPL0JMD1eFDYtxeLi3K89mQvKLU9sO7Qp8MCP0GCMhRz
 MhatmmEAhJKMjzlo04hJVKg14UT9aBmUrdELwiAbJ2WkHqVAjL/KDlsrQH0oQDc2
 wAW3Ux7NvEpadAxRVOwneV4ti6IGHfH2fYZ1TBoApPGwsb4wCV/dFg5J0qoNtsk0
 qvKd59N6g16LxP4geP9D8lSeUOnN0N/ArvAzBGp0FgOYAVOs9UCqd9KK26E8wy8R
 isc5Rqxx8BprUd2eU5oX3UC8HeLYrkPE7NJRQququ9q7+XUMP3HSYEwu1PIn/Yk+
 A==
X-Quarantine-ID: <RYwYKMoTM7Q4>
X-Virus-Scanned: Debian amavisd-new at mta01.prd.rdg.aluminati.org
Received: from mta.aluminati.local ([127.0.0.1])
 by localhost (mta01.prd.rdg.aluminati.org [127.0.0.1]) (amavisd-new,
 port 10026) with ESMTP id RYwYKMoTM7Q4 for <grub-devel@gnu.org>;
 Fri, 23 Jun 2023 10:28:28 +0100 (BST)
Received: from revelation.localdomain (static-87-75-118-217.vodafonexdsl.co.uk
 [87.75.118.217])
 by svc01-1.prd.rdg.aluminati.org (Postfix) with ESMTPSA id 49BC61C0002
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:28:28 +0100 (BST)
Received: by revelation.localdomain (Postfix, from userid 1000)
 id 71714C0BC0; Fri, 23 Jun 2023 10:28:27 +0100 (BST)
From: Roger Sewell <roger.sewell@cantab.net>
To: <grub-devel@gnu.org>
Subject: Any chance you could explain why ... ?
X-Mailer: MH-E 8.6+git; GNU Mailutils 3.13; GNU Emacs 27.2
Date: Fri, 23 Jun 2023 10:28:27 +0100
Message-ID: <20230623102827.5514@revelation.broadband>
User-Agent: MH (GNU Mailutils 3.13)
Received-SPF: pass client-ip=94.76.243.214;
 envelope-from=roger.sewell@cantab.net; helo=mta01.prd.rdg.aluminati.org
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 23 Jun 2023 08:27:26 -0400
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
X-List-Received-Date: Fri, 23 Jun 2023 09:36:15 -0000


Hello,

I have observed some behaviour I don't understand using grub2
1:2.06-46.el9.rocky.0.1 and two different disk drives, and wonder
whether you are able to educate me as to why this might be happening.

One drive is a Western Digital Blue WD5000LPCX 500 GB SATA3 5400 rpm
6 GB/s laptop drive with 16 GB cache, which I will call the "slow" drive.

The other is a much older Savvio 10K5 ST9800605SS 300 GB SAS 10000 rpm
6 GB/s server drive with 64 GB cache, which I will call the "fast" drive.

When booting Rocky Linux 9.1 from the slow drive it takes about 70
seconds longer than from the fast drive.

On investigation, using separate grub commands from the grub shell,
almost the entire extra time is taken in the initrd command. However,
what I totally don't understand is that the time during which the drive
activity light is on (during the initrd command) is the same with the
fast drive and the slow drive - about one second in both cases.

Why should it then take a further 69 seconds if the initramfs file has
been loaded from the slow drive compared with if it has been loaded from
the fast drive ?

This has me totally mystified - any light you can shed would be
extremely welcome.

With thanks in advance,
Roger Sewell.

