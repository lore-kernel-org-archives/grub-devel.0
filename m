Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X6bQW-0005vH-In
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2014 04:16:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56812)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tuomasjjrasanen@opinsys.fi>) id 1X6bQN-0005lH-QO
	for grub-devel@gnu.org; Mon, 14 Jul 2014 04:15:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tuomasjjrasanen@opinsys.fi>) id 1X6bQF-00086F-W0
	for grub-devel@gnu.org; Mon, 14 Jul 2014 04:15:51 -0400
Received: from api.opinsys.fi ([217.112.254.4]:51016 helo=mail.opinsys.fi)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tuomasjjrasanen@opinsys.fi>) id 1X6bQF-00085O-PL
	for grub-devel@gnu.org; Mon, 14 Jul 2014 04:15:43 -0400
Received: from localhost (localhost [127.0.0.1])
	by mail.opinsys.fi (Postfix) with ESMTP id 00A3F2E2853
	for <grub-devel@gnu.org>; Mon, 14 Jul 2014 08:18:56 +0000 (UTC)
Received: from mail.opinsys.fi ([127.0.0.1])
	by localhost (mail.opinsys.fi [127.0.0.1]) (amavisd-new, port 10032)
	with ESMTP id lJX2Vp-k58Un for <grub-devel@gnu.org>;
	Mon, 14 Jul 2014 08:18:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
	by mail.opinsys.fi (Postfix) with ESMTP id 9267E2E2850
	for <grub-devel@gnu.org>; Mon, 14 Jul 2014 08:18:56 +0000 (UTC)
X-Virus-Scanned: amavisd-new at opinsys.fi
Received: from mail.opinsys.fi ([127.0.0.1])
	by localhost (mail.opinsys.fi [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id VfhCSK8_DabX for <grub-devel@gnu.org>;
	Mon, 14 Jul 2014 08:18:56 +0000 (UTC)
Received: from mail.opinsys.fi (mail.opinsys.fi [10.246.133.21])
	by mail.opinsys.fi (Postfix) with ESMTP id 727C82E2851
	for <grub-devel@gnu.org>; Mon, 14 Jul 2014 08:18:56 +0000 (UTC)
Date: Mon, 14 Jul 2014 08:18:56 +0000 (UTC)
From: Tuomas =?utf-8?B?UsOkc8OkbmVu?= <tuomasjjrasanen@opinsys.fi>
To: grub-devel@gnu.org
Message-ID: <616962202.117314.1405325936382.JavaMail.zimbra@opinsys.fi>
In-Reply-To: <1144594563.117221.1405322508517.JavaMail.zimbra@opinsys.fi>
Subject: Environment block and LVM
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [89.236.108.25]
X-Mailer: Zimbra 8.0.6_GA_5922 (ZimbraWebClient - FF29 (Linux)/8.0.6_GA_5922)
Thread-Topic: Environment block and LVM
Thread-Index: UHVm2E2nwGhl1YqhciL8DO0N8mJNEw==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 217.112.254.4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Jul 2014 08:15:59 -0000

Hi

The GRUB manual says:

> For safety reasons, this storage is only available when installed on a
> plain disk (no LVM or RAID), using a non-checksumming filesystem (no
> ZFS), and using BIOS or EFI functions (no ATA, USB or IEEE1275).

However, in our systems, load_env seems to load the environment block
from LVM without any problems. On the other hand, save_env fails.

Is load_env + LVM now supported or is there something weird going on and
it works by accident?

We are running GRUB 2.02~beta2 packaged by Debian (2.02~beta2-9 is the
complete package version number).

--
Tuomas

