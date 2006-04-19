Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWEa5-0002cL-53
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 11:27:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWEa3-0002c7-ST
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:26:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWEa2-0002bn-AE
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:26:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWEa2-0002bk-5e
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:26:58 -0400
Received: from [199.81.218.126] (helo=mx21.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FWEbA-00020n-79
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:28:08 -0400
Received: from inet05.prod.fedex.com (inet05.prod.fedex.com [199.81.10.63])
	by mx21.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3JFQspb022167
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 10:26:54 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet05.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3JFQoFD006846
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 10:26:52 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006041923264913:41974 ;
	Wed, 19 Apr 2006 23:26:49 +0800 
Received: from indiana.corp.fedex.com (indiana.corp.fedex.com [155.161.156.89])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k3JFSSWR001083
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 23:28:28 +0800
Date: Wed, 19 Apr 2006 23:28:28 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <8764l5emtq.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0604192327080.29606@indiana.corp.fedex.com>
References: <Pine.LNX.4.64.0604191910210.7064@boston.corp.fedex.com>
	<8764l5emtq.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 11:26:49 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 11:26:52 PM,
	Serialize complete at 04/19/2006 11:26:52 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Re: 1) too big kernel on 1.92. 2) unrecognized: %lex-param.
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
X-List-Received-Date: Wed, 19 Apr 2006 15:27:00 -0000

> Jeff Chua <jeff84@silk.corp.fedex.com> writes:
>
>> ./normal/parser.y:54: unrecognized: %lex-param
> I have bison version 2.0.

Bison was bison-1.35, so updated to bison-2.1 and problem went away.

Thank you.


Jeff.


