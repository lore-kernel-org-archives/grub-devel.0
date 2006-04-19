Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWAfo-0008LZ-4L
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 07:16:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWAfm-0008LB-2b
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:16:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWAfj-0008Kf-Bn
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:16:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWAfj-0008Kc-0b
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:16:35 -0400
Received: from [199.81.195.17] (helo=mx15.sac.fedex.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWAgo-0004QU-K8
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:17:42 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx15.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3JBGXAo041831
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 06:16:34 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3JBGWZu027196
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 06:16:32 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006041919163063:41216 ;
	Wed, 19 Apr 2006 19:16:30 +0800 
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id
	k3JBI8XK026077
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:18:09 +0800
Date: Wed, 19 Apr 2006 19:16:37 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0604191910210.7064@boston.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 07:16:30 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 07:16:33 PM,
	Serialize complete at 04/19/2006 07:16:33 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: 1) too big kernel on 1.92. 2) unrecognized: %lex-param.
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
X-List-Received-Date: Wed, 19 Apr 2006 11:16:38 -0000


I got this message trying to boot linux using grub2 on a Dell Optiplex 
GX620 which has 4GB RAM. The same kernel booted fine on a IBM notebook 
using the same grub2 with 2GB RAM.

version is Grub2 1.92.

"Too big kernel"

Why?


I tried to use the latest CVS, but got the following errors when compiling 
...


include/grub/script.h:27:29: grub_script.tab.h: No such file or directory

bison -d -p grub_script_yy -b grub_script ./normal/parser.y
./normal/parser.y:54: unrecognized: %lex-param
./normal/parser.y:54:    Skipping to next %
./normal/parser.y:55: unrecognized: %parse-param
./normal/parser.y:55:    Skipping to next %



Thanks,
Jeff


