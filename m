Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRMNS-0002yK-A5
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 09:58:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56846)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRGUT-0004qS-8b
	for grub-devel@gnu.org; Fri, 27 Feb 2015 03:41:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRGUO-00079K-Ad
	for grub-devel@gnu.org; Fri, 27 Feb 2015 03:41:45 -0500
Received: from mail-ie0-f173.google.com ([209.85.223.173]:40027)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRGUO-00079G-65
	for grub-devel@gnu.org; Fri, 27 Feb 2015 03:41:40 -0500
Received: by iebtr6 with SMTP id tr6so27750962ieb.7
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 00:41:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=ysODH9dHyedGSLc/BR+51v9FwCVDyxW6PPxDhrNbjBk=;
	b=kSvNQwU1pDRxjo4epO5tNGCmidwu8pzIcprp8NR36jukesLX2Mx5b/CWu6fcax5Hzb
	3s8aEnJ89dAw5dH9EMHNar5HcMPOPx2s8lQ6PvCNUsXKO2gUKrDB82gbSxgXfFSMxWSj
	ukM2ONYAJByPL/a3kEXUQ+R7WNIPTm6IU1upHbLFwn3oNcG3EEyNKlCGxJ/ny8gdj2dU
	v5+mZiW9iIARIcMia7EADL7uA1GTqK2j0svTEU/hXRYlbPueTLcrJaI23rfs4TJ63X4q
	yInT8bLyjLQGWrNC0aZQka4pPcMj0Q2KK+7rHNDv7tSSozMCJyW5tbv7EVAV5TE4HmfK
	glTA==
X-Gm-Message-State: ALoCoQlR93yz2+ZDl9jA9S3y8b5gFqb+3LwVvl0TILeev13hcuGfxyqA0QyVF6dNdUNf6KUhi6CC
MIME-Version: 1.0
X-Received: by 10.50.147.99 with SMTP id tj3mr2627715igb.41.1425026499052;
	Fri, 27 Feb 2015 00:41:39 -0800 (PST)
Received: by 10.36.106.8 with HTTP; Fri, 27 Feb 2015 00:41:38 -0800 (PST)
Date: Fri, 27 Feb 2015 15:41:38 +0700
Message-ID: <CAG1y0sd02ZRZ5ctgfyAtgqLDJqZiu5Fs6-01TTtmhJ9Y3vXHig@mail.gmail.com>
Subject: grub-extras/lua: fs->label in grub.enum_device
From: "Fajar A. Nugraha" <work@fajar.net>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.173
X-Mailman-Approved-At: Fri, 27 Feb 2015 09:58:52 -0500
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
X-List-Received-Date: Fri, 27 Feb 2015 08:41:46 -0000

Hi,

Is this the right place to ask about possible enhancement to grub-lua?

I'm looking to modify osdetect.lua with the ability to boot
ubuntu-on-zfs setup. Most of the needed capabilities are already
there. However I can't find how to get pool name from a device. Grub
is already able to detect the pool name as label, and it shows up
correctly when I use "probe -l". Would you be open to modifying
grub_lib.c so that grub.enum_device will also pass fs label to the
callback function (currently it pass device, fs, and uuid)?

Or alternatively, in case I missed something obvious, is there a way
capture the output of "probe -l" and use it on lua? grub.run only
returns error code and error message.

-- 
Fajar

