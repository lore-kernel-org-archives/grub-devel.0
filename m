Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jL0rb-0007rV-H0
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2020 04:42:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59608)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jL0rY-0007rI-GG
 for grub-devel@gnu.org; Sun, 05 Apr 2020 04:42:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jL0rX-0002kr-74
 for grub-devel@gnu.org; Sun, 05 Apr 2020 04:42:40 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:51025 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jL0rW-0002iQ-LO
 for grub-devel@gnu.org; Sun, 05 Apr 2020 04:42:39 -0400
Received: from [192.168.0.4] (ip5f5af567.dynamic.kabel-deutschland.de
 [95.90.245.103])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 431F020643CC4;
 Sun,  5 Apr 2020 10:42:28 +0200 (CEST)
Subject: Re: Patch to add newer i386 modinfo types
To: Eric McCorkle <eric@metricspace.net>
References: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
 <4047acb6-6e51-be88-4eed-ecda4ab4aa25@metricspace.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <2cafc4ba-f983-b90e-04fb-6da6656d0c23@molgen.mpg.de>
Date: Sun, 5 Apr 2020 10:42:27 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <4047acb6-6e51-be88-4eed-ecda4ab4aa25@metricspace.net>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Sun, 05 Apr 2020 08:42:41 -0000

Dear Eric,


Am 05.04.20 um 03:54 schrieb Eric McCorkle:
> Here's a first attempt at a patch that adds the code necessary to pass
> the EFI framebuffer info into the FreeBSD kernel.  I have tested this
> successfully on real hardware.

Nice. Great work. What hardware (also firmware version) did you test with?

Could you please send the changes as git formatted patches. That way 
they can be easily applied, and there is a commit message. `git 
format-patch` and `git send-email` should do that for you.


Kind regards,

Paul

