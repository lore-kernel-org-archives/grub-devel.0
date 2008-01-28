Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJXmr-0001Od-RT
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 12:28:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJXmq-0001OM-6W
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:28:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJXmo-0001NY-Un
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:28:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJXmo-0001NP-NB
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:28:46 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJXmo-0004jv-RD
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:28:47 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJXml-00086V-KZ
	for grub-devel@gnu.org; Mon, 28 Jan 2008 18:28:45 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJXlA-0004bD-HP
	for grub-devel@gnu.org; Mon, 28 Jan 2008 18:27:04 +0100
Date: Mon, 28 Jan 2008 18:27:04 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128172704.GB17624@thorin>
References: <ca0f59980801020911q1d361171n935bc9352a77c6cb@mail.gmail.com>
	<20080104115318.GC3020@thorin>
	<ca0f59980801040408l55d88017kf0ef8ea336216b8b@mail.gmail.com>
	<ca0f59980801042337o6467b38dnab2df564e1afba89@mail.gmail.com>
	<20080105115220.GF19370@thorin>
	<ca0f59980801050411k15fcb7cye5c83d9d7bc534b2@mail.gmail.com>
	<20080128104516.GA323@thorin>
	<ca0f59980801280648o20e0a9b3n2789c33488d03752@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801280648o20e0a9b3n2789c33488d03752@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-fstest: debug tool for filesystem driver
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Jan 2008 17:28:48 -0000

On Mon, Jan 28, 2008 at 10:48:13PM +0800, Bean wrote:
> +#include <stdio.h>
> +#include <unistd.h>
> +#include <string.h>
> +#include <stdlib.h>
> +
> +#define _GNU_SOURCE	1
> +#include <getopt.h>

I suspect this wouldn't work in practice, because any system header can
drag <features.h> in.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


