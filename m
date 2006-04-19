Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWAZj-0005dO-3x
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 07:10:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWAZh-0005cl-7U
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:10:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWAZf-0005cE-It
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:10:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWAZf-0005cB-C7
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:10:19 -0400
Received: from [199.81.197.53] (helo=mx13.sac.fedex.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWAak-00040H-SX
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:11:27 -0400
Received: from inet03.prod.fedex.com (inet03.prod.fedex.com [199.81.10.43])
	by mx13.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3JBAFE4081129
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 06:10:15 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet03.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3JBAEMp009376
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 06:10:14 -0500 (CDT)
Received: from boston.corp.fedex.com ([155.161.156.88])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006041919101125:41185 ;
	Wed, 19 Apr 2006 19:10:11 +0800 
Received: from localhost (localhost.corp.fedex.com [127.0.0.1])
	by boston.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k3JBAIB3007066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:10:19 +0800
Date: Wed, 19 Apr 2006 19:10:18 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87vetsw6yi.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0604191909360.7064@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0604021349320.1262@indiana.corp.fedex.com>
	<87vetsw6yi.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 07:10:11 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 07:10:13 PM,
	Serialize complete at 04/19/2006 07:10:13 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Re: grub cvs ... configfile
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
X-List-Received-Date: Wed, 19 Apr 2006 11:10:21 -0000



On Sun, 2 Apr 2006, Marco Gerards wrote:

> Jeff Chua <jeff84@silk.corp.fedex.com> writes:
>
>> I just downloaded the lastest grub2 cvs (1.93) and can't seems to get
>> configfile to work... it keeps rebooting.
>
> The syntax of your configuration file is not correct.  It's a bug that
> GRUB reboots in this case.  It's a known bug an it will be fixed and
> some documentation for the wiki will be written.

Marco,

Any chance of fixing this ...

Thanks,
Jeff



