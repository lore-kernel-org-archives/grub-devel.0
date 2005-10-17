Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERV2x-00024C-E4
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2005 09:28:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERV2v-00023G-07
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:28:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERV2q-00021K-9l
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:28:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERV2p-000214-S7
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:28:52 -0400
Received: from [64.233.162.192] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERV2p-00083M-Sn
	for grub-devel@gnu.org; Mon, 17 Oct 2005 09:28:52 -0400
Received: by zproxy.gmail.com with SMTP id x7so790659nzc
	for <grub-devel@gnu.org>; Mon, 17 Oct 2005 06:28:50 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=b2FgbVTDbdsrnsCg6lm9zNwJYrVR7m71xdVaXQ73f69LlXvhwzPX91WQeQBnRWd1zY2fN2+pNLBwK0z399k6YVdlL6VbXPaSw4Pk9BkYEPFxfbWTomfwJWCDhXh34v99ovnbdrA4EAghg4P9rJhd8RujfU8snwCEFaCVmbyZnUg=
Received: by 10.36.127.5 with SMTP id z5mr2659882nzc;
	Mon, 17 Oct 2005 06:28:50 -0700 (PDT)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id 34sm628493nza.2005.10.17.06.28.50;
	Mon, 17 Oct 2005 06:28:50 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v734)
In-Reply-To: <43535305.3050002@bartgrantham.com>
References: <200510152015.33096.okuji@enbug.org>	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>	<873bn1heag.fsf@student.han.nl>	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>	<87zmp99nfa.fsf@student.han.nl>	<c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>	<87vezx9m5e.fsf@student.han.nl>	<c7dddeaa0510161448m401a6187nc9a4f11a7a2749e2@mail.gmail.com>
	<87mzl99klb.fsf@student.han.nl> <43535305.3050002@bartgrantham.com>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <545C542B-43C2-4542-A431-4BA02A083FF0@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Mon, 17 Oct 2005 08:28:55 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.734)
Subject: Re: Sparc bootblock [Was: SFS breaks PPC build ]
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
X-List-Received-Date: Mon, 17 Oct 2005 13:28:57 -0000

Can OpenBoot directly boot ELF or COFF images? I looked at SILO and  
it seems it uses a 512-byte boot block to load second stage etc.

On Oct 17, 2005, at 2:30 AM, Bart Grantham wrote:

> Marco Gerards wrote:
>
> > As GRUB 2 is ported to the ultra sparc64 it might be wise for us  
> (GRUB
> > and solaris developers) to talk about multiboot.  Of course other
> > parties might be interested as well (the Hurd uses multiboot, for
> > example).
> >
> > Anyway, what is important for you is that we are thinking about a
> > portable multiboot and that there is also a sparc port in the  
> making.
>
> Speaking of which, after refreshing my forth skills, I've started  
> work on the sparc bootloader.  I have it reading data from disk  
> into mem, but I'm not sure if I want to share it quite yet.  Before  
> sharing it I'd like to:
>
> - have it verify that the file at the configured sector(s) is an  
> ELF file
> - follow through and make sure it properly boots an ELF image  
> (right now it only gets it into memory)
> - clean up the code a bunch
>
> I'll hand it over once I get those done.  After that, the features  
> I'd like to work on are:
>
> - support of a sector-sized lookup table indicating the layout of  
> the grub image on disk, allowing for more flexible configuration
> - support of a sector-sized lookup table indicating additional  
> forth bytecode, providing for extensibility just in case.
> - verify that the code works on PPC, and if not, try to make it  
> work so that there's a unified bootblock [not sure if this is  
> reasonable as I'm not as familiar with how PPC OF boots... how  
> similiar is it to Sparc?]
> - same for sparc32
>
> BG
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



