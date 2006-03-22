Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FMAdO-0008Lz-8X
	for mharc-grub-devel@gnu.org; Wed, 22 Mar 2006 16:12:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FMAdN-0008Lu-Qm
	for grub-devel@gnu.org; Wed, 22 Mar 2006 16:12:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FMAdL-0008Lf-Vo
	for grub-devel@gnu.org; Wed, 22 Mar 2006 16:12:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FMAdL-0008LY-Rr
	for grub-devel@gnu.org; Wed, 22 Mar 2006 16:12:47 -0500
Received: from [64.233.166.177] (helo=pproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FMAdn-0000DU-HT
	for grub-devel@gnu.org; Wed, 22 Mar 2006 16:13:15 -0500
Received: by pproxy.gmail.com with SMTP id f25so545567pyf
	for <grub-devel@gnu.org>; Wed, 22 Mar 2006 13:12:46 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=E5oDjp1kRKVIqG8fVSyO0LRyBCogZH5+IKFWXvos35gO6e2kAzStuv0y70banx1TbYH2yP2rA6JRP8AsHWXvGwJnDpPxqxpxzbTOeGI7eHY1N341+l8FEamr93Pz8K/2W1+QLoqIDiEd157RMlSl/ZWM+SmzqRBN+YYmzU/sQHA=
Received: by 10.35.100.19 with SMTP id c19mr221223pym;
	Wed, 22 Mar 2006 13:12:37 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id m68sm36043pye.2006.03.22.13.12.36;
	Wed, 22 Mar 2006 13:12:36 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <200603222050.AA00865@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
References: <200603222046.AA00864@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
	<200603222050.AA00865@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <412DF989-0FD9-4B77-B450-7985A01C8CB3@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Wed, 22 Mar 2006 15:12:34 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: El Torito Dual Boot.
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
X-List-Received-Date: Wed, 22 Mar 2006 21:12:50 -0000

Take anything I say with a grain of salt, but...

AFA I understand, if the disk is an HFS or hybrid HFS/ISO,  
OpenFirmware scans it for a "blessed" folder, and looks for a file  
with a resource type "tbxi", which it then runs. This is usually  
(always?) a bootinfo script that specifies further actions. I do not  
know if it is possible to boot off straight ISO9660 disks from  
OpenFirmware - maybe it just looks for a file called bootinfo or  
bootscript?
Mkisofs can be used to master hybrid HFS/ISO disks that can boot on  
Pmacs. On OS X, one would use the native "hdimage" and "bless"  
utilities.

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


On 22.03.2006, at 14:50, Jun OKAJIMA wrote:

>
>
> And, it is interesting if the CD can boot on Intel Mac also.
> I mean, if you put the CD to Intel Mac, it boots x86 *Mac* (=EFI)  
> loader up,
> and then runs x86 *Mac* binary, which I think it must be same as  
> x86 IBM-PC
> binary.
>
> ----
> Hello.
>
> With my understanding of El Torito ( CD boot ) specification,
> I guess that "dual boot" CD for both Mac(PowerPC) and IBM-PC seems  
> to be possible.
> I mean, a CD which acts like this ---.
>    - When you put a CD to Mac, boots PowerPC boot loader up, and  
> then runs on PowerPC.
>    - When you put a CD to IBM-PC, boots x86 boot loader up, and....
>
> I am not sure that here is right place to ask this question,
> but anyway, do somebody know
>      --- info about this kind of dual boot CD
>      --- or place (ML or BBS or.. ) to ask this question.
>
>
> TIA,   Okajima, Jun. Tokyo, Japan.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



