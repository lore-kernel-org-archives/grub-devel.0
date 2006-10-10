Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXCYo-0000Gl-BC
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 04:01:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXCYm-0000G3-Vg
	for grub-devel@gnu.org; Tue, 10 Oct 2006 04:01:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXCYj-0000FT-Vd
	for grub-devel@gnu.org; Tue, 10 Oct 2006 04:01:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXCYj-0000FI-Et
	for grub-devel@gnu.org; Tue, 10 Oct 2006 04:01:53 -0400
Received: from [199.81.216.126] (helo=mx17.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GXCgS-0003Qp-Ii
	for grub-devel@gnu.org; Tue, 10 Oct 2006 04:09:52 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx17.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k9A81njs076476
	for <grub-devel@gnu.org>; Tue, 10 Oct 2006 03:01:49 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k9A81l3g005804; Tue, 10 Oct 2006 03:01:48 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006101016014549:3279 ;
	Tue, 10 Oct 2006 16:01:45 +0800 
Received: from [155.161.115.28] ([155.161.115.28])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k9A7xM8w004819
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 10 Oct 2006 15:59:23 +0800
Date: Tue, 10 Oct 2006 16:01:24 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87ejtg1x3n.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0610101554340.28116@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
	<1160447238.29722.4.camel@diesel>
	<Pine.LNX.4.64.0610101104160.598@boston.corp.fedex.com>
	<1160454731.32244.6.camel@diesel> <87ejtg1x3n.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/10/2006 04:01:45 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/10/2006 04:01:47 PM,
	Serialize complete at 10/10/2006 04:01:47 PM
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
X-List-Received-Date: Tue, 10 Oct 2006 08:01:57 -0000

On Tue, 10 Oct 2006, Marco Gerards wrote:

> Isn't it possible to use the kernel binary to determine this?  For
> example, is the maximum commandline size stored somewhere?  Perhaps,
> we can determine it by looking at some version field?  According to
> the documentation it is has a maximum length of 255 bytes for every
> Linux version:

But, user can overwrite this to expand the commandline. It's documented, 
and tested. See http://www.x86-64.org/lists/discuss/msg06193.html

> I don't want the loader to rely on being compiled on GNU/Linux.  GRUB
> 2, when compiled on *BSD, should be capable of loading Linux just as
> GRUB 2 compiled on GNU/Linux would.

Agree. So, standard 255 is ok, but then it'll be nice to allow user to
compile "grub2" to expand the commandline. I don't know whether any 
distributions expand more than 255 characters.

Thanks,
Jeff.



