Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWApr-0002tU-8b
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 07:27:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWApo-0002sA-Hi
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:27:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWApl-0002qe-Rv
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:26:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWApl-0002qV-Mg
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:26:57 -0400
Received: from [199.81.195.17] (helo=mx15.sac.fedex.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWAqr-0005Jn-Bu
	for grub-devel@gnu.org; Wed, 19 Apr 2006 07:28:05 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx15.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3JBQu4u050548
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 06:26:56 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3JBQttY009330
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 06:26:55 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006041919265362:41239 ;
	Wed, 19 Apr 2006 19:26:53 +0800 
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id
	k3JBSWbL028714
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:28:32 +0800
Date: Wed, 19 Apr 2006 19:27:01 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87acaherxl.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0604191920190.7064@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0604021349320.1262@indiana.corp.fedex.com>
	<87vetsw6yi.fsf@xs4all.nl>
	<Pine.LNX.4.64.0604191909360.7064@boston.corp.fedex.com>
	<87acaherxl.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 07:26:53 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 07:26:55 PM,
	Serialize complete at 04/19/2006 07:26:55 PM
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
X-List-Received-Date: Wed, 19 Apr 2006 11:27:01 -0000

On Wed, 19 Apr 2006, Marco Gerards wrote:

> Oh sorry, I forgot to reply on this one.  It should all be fixed in
> CVS.  Your menu entries should look like this:
>
> @ foo {
>  linux ...
>  initrd ...
> }


got "parse error" with ...

@ Linux Test {
         linux /linux/bzc1 root=/dev/ram0 ro \
         network=fixed \
         gateway=192.168.243.1 \
         netaddr=192.168.243.118 \
         broadcast=192.168.243.255 \
         netmask=255.255.255.0 \
         dns=192.168.243.1 \
         nssdns=1 \
         hostname=junior.corp.fedex.com master=hda \
         modules=\"pcnet32\" \
         testing=very_long_line second_line=maybe
         initrd /linux/ramc1.gz
}



Is this the problem or something else ...


Here's my complete grub.cfg ...


default 1

timeout 10

@ Linux Test {
 	linux /linux/bzc1 root=/dev/ram0 ro \
 	network=fixed \
 	gateway=192.168.243.1 \
 	netaddr=192.168.243.118 \
 	broadcast=192.168.243.255 \
 	netmask=255.255.255.0 \
 	dns=192.168.243.1 \
 	nssdns=1 \
 	hostname=junior.corp.fedex.com master=hda \
 	modules=\"pcnet32\" \
 	testing=very_long_line second_line=maybe
 	initrd /linux/ramc1.gz
}

@ Linux Init {
 	linux /linux/bzc1 root=/dev/hda2 ro \
 	testing=very_long_line second_line=maybe
}

#title Xen 3.0 / XenLinux 2.6
#	multiboot /linux/xen-3.0.gz console=vga
#	module /linux/vmlinuz-2.6-xen root=/dev/hda2 ro console=tty0

@ Linux Test 2 {
 	linux /linux/bzc1 root=/dev/ram0 ro \
 	testing=very_long_line second_line=maybe
 	initrd /linux/ramc1.gz
}




