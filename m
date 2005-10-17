Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERVBm-0004hh-PV
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2005 09:38:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERVBl-0004hU-5a
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:38:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERVBj-0004hI-LB
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:38:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERVBj-0004hF-Hv
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:38:03 -0400
Received: from [64.233.162.201] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERVBj-0000U3-L0
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:38:03 -0400
Received: by zproxy.gmail.com with SMTP id k1so96576nzf
	for <grub-devel@gnu.org>; Mon, 17 Oct 2005 06:38:02 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=mP8Ht8+V1II4u/u4fnHvdqvnDwcdAUKqmfxxfAQelSBPR5eq/rb8sRaNzBWJ4lunDGtZYUGoUeFRO4lX36Ekn2Gq9skvaC9GQHxauUBh0vCn71DCPnkmqi9u1xnIn9WpwgndK5Lnzd+yMVmq0+I/BTjybxQDiAPPMsfutp62LsM=
Received: by 10.36.82.20 with SMTP id f20mr2833422nzb;
	Mon, 17 Oct 2005 06:38:02 -0700 (PDT)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id c1sm3194410nzd.2005.10.17.06.38.02;
	Mon, 17 Oct 2005 06:38:02 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v734)
In-Reply-To: <87br1oimg8.fsf@student.han.nl>
References: <200510152015.33096.okuji@enbug.org>
	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
	<873bn1heag.fsf@student.han.nl>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
	<87zmp99nfa.fsf@student.han.nl>
	<c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
	<87vezx9m5e.fsf@student.han.nl>
	<c7dddeaa0510161448m401a6187nc9a4f11a7a2749e2@mail.gmail.com>
	<87mzl99klb.fsf@student.han.nl> <43535305.3050002@bartgrantham.com>
	<87br1oimg8.fsf@student.han.nl>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <BCE2CF98-56A0-4ECB-A131-8707BC8FE956@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Mon, 17 Oct 2005 08:38:07 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.734)
Subject: Re: Sparc bootblock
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
X-List-Received-Date: Mon, 17 Oct 2005 13:38:05 -0000

IANA mac guru, but the OF in Old Worlds (OF 1.0.5) has support for  
reading from block devices, parsing *some* filesystems (this but is  
pretty crippled - for example, no fragmentation can occur on a FAT  
floppy, because it just loads data linearly). It can boot from a  
partition 0 boot block (example: first stage QUIK boot block for  
Linux), or from an XCOFF file (example: ofwboot.xcf from NetBSD/ 
OpenBSD). The NetBSD ofwboot page goes into a lot of gory details of  
what the problems are with Old World OF =) - apparently the biggest  
one are rather inconvenient load-base and real-base. It certainly  
understands iso9660 and FAT (somewhat).

On Oct 17, 2005, at 3:20 AM, Marco Gerards wrote:

> Bart Grantham <bart-grubdevel@bartgrantham.com> writes:
>
>
>> - verify that the code works on PPC, and if not, try to make it work
>> so that there's a unified bootblock [not sure if this is  
>> reasonable as
>> I'm not as familiar with how PPC OF boots... how similiar is it to
>> Sparc?]
>>
>
> On the Open Firmware implementations on the PPC machines I worked with
> you can load an ELF file directly.  Open Firmware has support for
> reading from block devices, parsing partition maps and it has support
> for some filesystems.
>
> So at least of the New World Mac, the Pegasos, etc. this is not
> required.  Perhaps we need such bootblock for the old world mac...
>
> --
> Marco
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



