Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWEbl-0003aQ-RB
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 11:28:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWEbk-0003YZ-HP
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:28:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWEbi-0003WO-U9
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:28:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWEbi-0003WI-Q3
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:28:42 -0400
Received: from [199.81.195.17] (helo=mx15.sac.fedex.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWEcq-0002EU-R8
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:29:53 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx15.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3JFSfqU048393
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 10:28:41 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3JFSeIo008529
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 10:28:41 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006041923283958:41986 ;
	Wed, 19 Apr 2006 23:28:39 +0800 
Received: from indiana.corp.fedex.com (indiana.corp.fedex.com [155.161.156.89])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k3JFUIfc002019
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 23:30:18 +0800
Date: Wed, 19 Apr 2006 23:30:18 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <871wvtemkk.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0604192328370.29606@indiana.corp.fedex.com>
References: <Pine.LNX.4.64.0604021349320.1262@indiana.corp.fedex.com>
	<87vetsw6yi.fsf@xs4all.nl>
	<Pine.LNX.4.64.0604191909360.7064@boston.corp.fedex.com>
	<87acaherxl.fsf@xs4all.nl>
	<Pine.LNX.4.64.0604191920190.7064@boston.corp.fedex.com>
	<871wvtemkk.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 11:28:39 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 11:28:41 PM,
	Serialize complete at 04/19/2006 11:28:41 PM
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
X-List-Received-Date: Wed, 19 Apr 2006 15:28:44 -0000


On Wed, 19 Apr 2006, Marco Gerards wrote:

> I think you have to quote the name:
> "Linux Test"

Ok, quoting works, but these two doesn't ...

 	default 2
 	timeout 10


works under grub-1.92.


Thanks,
Jeff.


