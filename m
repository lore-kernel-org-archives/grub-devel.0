Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GX7zk-0000Je-Ne
	for mharc-grub-devel@gnu.org; Mon, 09 Oct 2006 23:09:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GX7zi-0000Iw-9W
	for grub-devel@gnu.org; Mon, 09 Oct 2006 23:09:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GX7zf-0000IY-I0
	for grub-devel@gnu.org; Mon, 09 Oct 2006 23:09:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GX7zf-0000IU-E8
	for grub-devel@gnu.org; Mon, 09 Oct 2006 23:09:23 -0400
Received: from [199.81.217.126] (helo=mx19.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GX87M-0001MP-1A
	for grub-devel@gnu.org; Mon, 09 Oct 2006 23:17:20 -0400
Received: from inet10.prod.fedex.com (inet10.prod.fedex.com [199.81.10.231])
	by mx19.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k9A39Jgq009009
	for <grub-devel@gnu.org>; Mon, 9 Oct 2006 22:09:20 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet10.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k9A39Gek023120; Mon, 9 Oct 2006 22:09:17 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006101011091509:2875 ;
	Tue, 10 Oct 2006 11:09:15 +0800 
Received: from [155.161.115.28] ([155.161.115.28])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k9A36rlc030796
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 10 Oct 2006 11:06:53 +0800
Date: Tue, 10 Oct 2006 11:08:56 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1160447238.29722.4.camel@diesel>
Message-ID: <Pine.LNX.4.64.0610101104160.598@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
	<1160447238.29722.4.camel@diesel>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/10/2006 11:09:15 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/10/2006 11:09:17 AM,
	Serialize complete at 10/10/2006 11:09:17 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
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
X-List-Received-Date: Tue, 10 Oct 2006 03:09:26 -0000


On Mon, 9 Oct 2006, Hollis Blanchard wrote:

>> +#include <asm/param.h>
>
> I don't think this is a good idea because it requires we build on a
> Linux host.

Shall I use '#ifdef __linux__' to include <asm/param.h> only on linux, and
'#define COMMAND_LINE_SIZE 255' for non-linux system?

Sorry, I only thought of using grub2 on linux.

Thanks,
Jeff.


