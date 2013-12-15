Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsHIY-0004B4-Qm
	for mharc-grub-devel@gnu.org; Sun, 15 Dec 2013 14:24:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50025)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VsHIV-0004Al-UZ
	for grub-devel@gnu.org; Sun, 15 Dec 2013 14:24:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VsHIV-0006P4-4D
	for grub-devel@gnu.org; Sun, 15 Dec 2013 14:24:15 -0500
Received: from mail-vb0-x231.google.com ([2607:f8b0:400c:c02::231]:38430)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VsHIU-0006Oy-Vq
	for grub-devel@gnu.org; Sun, 15 Dec 2013 14:24:15 -0500
Received: by mail-vb0-f49.google.com with SMTP id x11so2557936vbb.22
	for <grub-devel@gnu.org>; Sun, 15 Dec 2013 11:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=pRtEncyOMfC+8mWXxDose38RIjLpsc15Z4jlwzCfozY=;
	b=VqYgBHs5DLx4kP5esDheSqEcMNqsGqho/eQu9BFCvOOi8rBiXsyYFJsSJc2+vY2JXa
	qA/OuE/4Mxd6F+Usw7epew/mlIYf8Ehpxpcuxx5e+wdXrTnLE6RurgH6bF9aDQwLlZcV
	0ezDhVAHTjgC/pdeVCgvn65mcW3THtkhoOALCF/jjwFK9dfNydvE1w3Q+Gpxeq/HWGAh
	HZOe3iwi9Ezldzx0wYf7cEjlgwl+EFqCrJnUgwItjwv/+zmjSqaOlEj2fLb3Zz686Azg
	9q438BqfCgburU+1KGMnzdq3u5dez3RR+yoeBkVHruVLFljZFWKMG2qazNOgMbu/utdS
	ZVOQ==
MIME-Version: 1.0
X-Received: by 10.220.53.135 with SMTP id m7mr4351606vcg.12.1387135454292;
	Sun, 15 Dec 2013 11:24:14 -0800 (PST)
Received: by 10.220.159.140 with HTTP; Sun, 15 Dec 2013 11:24:14 -0800 (PST)
Date: Sun, 15 Dec 2013 13:24:14 -0600
Message-ID: <CALUrRGcSvwThPsg3Vr=of-qetPmx_69=AoY0+YGteJbk6fC8Ag@mail.gmail.com>
Subject: [grub-devel] fatal error message on grub-install for i386-pc (x86-64)
	with latest repo
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::231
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
X-List-Received-Date: Sun, 15 Dec 2013 19:24:17 -0000

Hi,

With latest git repo, after compiling/installing:

% sudo grub-install --boot-directory=/boot --recheck /dev/sdb
FATAL: Error inserting efivars
(/lib/modules/3.12.5/kernel/drivers/firmware/efi/efivars.ko): No such
device
Installation finished. No error reported.

The installation seems to have succeeded, however that fatal error
message sounds scary.

Notice the efivars.ko does exist:

% ls /lib/modules/3.12.5/kernel/drivers/firmware/efi/efivars.ko
/lib/modules/3.12.5/kernel/drivers/firmware/efi/efivars.ko

Is that OK?

-- 
Javier.

