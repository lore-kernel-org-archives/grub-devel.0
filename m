Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GWbK9-0005fM-2c
	for mharc-grub-devel@gnu.org; Sun, 08 Oct 2006 12:16:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GWbK6-0005cS-S0
	for grub-devel@gnu.org; Sun, 08 Oct 2006 12:16:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GWbK4-0005Zs-Sh
	for grub-devel@gnu.org; Sun, 08 Oct 2006 12:16:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GWbK4-0005ZX-Gf
	for grub-devel@gnu.org; Sun, 08 Oct 2006 12:16:16 -0400
Received: from [199.81.218.126] (helo=mx21.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GWbRQ-0002dm-Tk
	for grub-devel@gnu.org; Sun, 08 Oct 2006 12:23:53 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx21.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k98GGCuv063428
	for <grub-devel@gnu.org>; Sun, 8 Oct 2006 11:16:12 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k98GGACe017065; Sun, 8 Oct 2006 11:16:11 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006100900160946:605 ; Mon, 9 Oct 2006 00:16:09 +0800 
Received: from localhost (localhost.corp.fedex.com [127.0.0.1])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k98GDrKt028931
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Mon, 9 Oct 2006 00:13:53 +0800
Date: Mon, 9 Oct 2006 00:13:53 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0610090011150.27319@indiana.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/09/2006 12:16:09 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/09/2006 12:16:11 AM,
	Serialize complete at 10/09/2006 12:16:11 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Cc: 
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
X-List-Received-Date: Sun, 08 Oct 2006 16:16:19 -0000


On Wed, 20 Sep 2006, Marco Gerards wrote:

>> I need to pass parameters such as network IP, mask, hostname in
>> grub.cfg, but currently grub2 can only handle up to 100 bytes???
>
> Right, this is a bug.  I will have a look at this really soon.  We
> need to change the code to do dynamic allocation.

Marco,

I may have missed your reply, but this still does not work ... how can
help debug this ...

Here's the section that I'm loading ...

@ "Linux Test" {
linux (hd0,1)/linux/bzc1 root=/dev/ram0 ro hostname=junior master=hda \
         netaddr=192.168.243.118 network=fixed gateway=192.168.243.1 \
         netmask=255.255.255.0 broadcast=192.168.243.255 \
 	modules=\"pcnet32\" \
         testing_only=\"this is got to be good. Now I can send in a \
 			very long line!\"
initrd (hd0,1)/linux/ramc1.gz
}
__EOF__


I noticed you've changed to dynamic allocation in normal/main.c


'cat /proc/cmdline' returns ...

BOOT_IMAGE=(hd0,1)/linux/bzc1 root=/dev/ram0 ro hostname=junior master=hda
netaddr=192.168.243.118 network=fixed gateway=192.168.243.1
netmask=255.255.255.0 broadcast=192.168.243.255 modules="pcnet32"
testing_only="this is got to be good. Now I can send

Stops without finishing the last sentence (in a very long line!")

It seems to stop at 256 characters counting the input length

         "linux (hd0,1)/..." _until_ "... Now I can send"


I've tried "loadlin" and it passes the whole command line.


Thanks,
Jeff.




