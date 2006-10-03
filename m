Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GUZ5U-0006Na-4G
	for mharc-grub-devel@gnu.org; Mon, 02 Oct 2006 21:28:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GUZ5S-0006Me-QQ
	for grub-devel@gnu.org; Mon, 02 Oct 2006 21:28:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GUZ5P-0006JY-HO
	for grub-devel@gnu.org; Mon, 02 Oct 2006 21:28:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GUZ5P-0006JE-9p
	for grub-devel@gnu.org; Mon, 02 Oct 2006 21:28:43 -0400
Received: from [199.81.195.17] (helo=mx15.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GUZBV-0007dW-Fb
	for grub-devel@gnu.org; Mon, 02 Oct 2006 21:35:01 -0400
Received: from inet08.prod.fedex.com (inet08.prod.fedex.com [199.81.10.229])
	by mx15.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k931SeC7027520
	for <grub-devel@gnu.org>; Mon, 2 Oct 2006 20:28:40 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet08.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k931Sb7L028469
	for <grub-devel@gnu.org>; Mon, 2 Oct 2006 20:28:38 -0500 (CDT)
Received: from boston.corp.fedex.com ([155.161.156.88])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006100309283548:3072 ; Tue, 3 Oct 2006 09:28:35 +0800 
Received: from localhost (localhost.corp.fedex.com [127.0.0.1])
	by boston.corp.fedex.com (8.13.8/8.13.8) with ESMTP id k931SGIT010707
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 3 Oct 2006 09:28:16 +0800
Date: Tue, 3 Oct 2006 09:28:16 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <874pv249vv.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0610030926130.10700@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com>
	<874pv249vv.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/03/2006 09:28:35 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/03/2006 09:28:38 AM,
	Serialize complete at 10/03/2006 09:28:38 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Re: how to increase commandline size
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
X-List-Received-Date: Tue, 03 Oct 2006 01:28:47 -0000

On Wed, 20 Sep 2006, Marco Gerards wrote:

> Jeff Chua <jeff84@silk.corp.fedex.com> writes:
>
>> I need to pass parameters such as network IP, mask, hostname in
>> grub.cfg, but currently grub2 can only handle up to 100 bytes???
>
> Right, this is a bug.  I will have a look at this really soon.  We
> need to change the code to do dynamic allocation.
>

Marco,

I noticed that you've made changes to go dynamic allocation, but I still 
pass in very long lines (eg 300 characters). Are you still working on 
this?

Thanks,
Jeff.



