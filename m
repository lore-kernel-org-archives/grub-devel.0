Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GX7L1-0006Sz-Pi
	for mharc-grub-devel@gnu.org; Mon, 09 Oct 2006 22:27:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GX7L0-0006SU-34
	for grub-devel@gnu.org; Mon, 09 Oct 2006 22:27:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GX7Kz-0006S7-69
	for grub-devel@gnu.org; Mon, 09 Oct 2006 22:27:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GX7Kz-0006S3-2U
	for grub-devel@gnu.org; Mon, 09 Oct 2006 22:27:21 -0400
Received: from [207.69.195.61] (helo=pop-gadwall.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GX7Sf-0004Nl-7t
	for grub-devel@gnu.org; Mon, 09 Oct 2006 22:35:17 -0400
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-gadwall.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GX7Kx-0006Nk-00; Mon, 09 Oct 2006 22:27:20 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
Content-Type: text/plain
Date: Mon, 09 Oct 2006 21:27:18 -0500
Message-Id: <1160447238.29722.4.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Cc: Jeff Chua <jchua@fedex.com>
Subject: Re: how to increase commandline size (patch + changelog)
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
X-List-Received-Date: Tue, 10 Oct 2006 02:27:22 -0000

On Tue, 2006-10-10 at 09:03 +0800, Jeff Chua wrote:
> 
> +#include <asm/param.h>

I don't think this is a good idea because it requires we build on a
Linux host.

-Hollis



