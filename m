Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkS6P-0004dS-Jf
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 15:10:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkS6N-0004dH-Et
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:10:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkS6L-0004d4-SX
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:10:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkS6L-0004d1-PP
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:10:49 -0500
Received: from [64.233.162.192] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkS7Q-00078I-Ew
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:11:56 -0500
Received: by zproxy.gmail.com with SMTP id v1so763512nzb
	for <grub-devel@gnu.org>; Thu, 08 Dec 2005 12:10:29 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=pjh/kpkeTjSAA2azSUqADv/N3USiRLaPUMCO6+HN7gHcDI4UUZHOKS6Zrm8UvZwXqVuBOiGZHszxNZ1k6SlfZ4sgIujtCkGqlQ/PbbaRaxF6BR3lcJ1cqbHT66YUcGalOVtHVJGtVaIzw1vrp+43jr6I+rNECNNQ/Oj6A8piXlg=
Received: by 10.36.84.13 with SMTP id h13mr2864861nzb;
	Thu, 08 Dec 2005 12:10:29 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id 38sm2053855nza.2005.12.08.12.10.29;
	Thu, 08 Dec 2005 12:10:29 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <878xuvmka5.fsf@xs4all.nl>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
	<97E8A861-43DC-47CD-AE89-10BD586C9CFD@gmail.com>
	<878xuvmka5.fsf@xs4all.nl>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <EA08F0F9-EE7C-4B72-B386-ED7E0494C94E@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Thu, 8 Dec 2005 14:10:29 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 20:10:51 -0000

I understand (still had my mind on GRUB 1 :)) - then looks like two  
GCC installations will be
required to construct GRUB2 on OS X - one to generate OS X-hosted  
GRUB utilities (which will
be Mach-O files), and one to generate ELF files  that will be used in  
the booting process.

On Dec 8, 2005, at 2:00 PM, Marco Gerards wrote:

> Andrei Warkentin <andrey.warkentin@gmail.com> writes:
>
> Hi Andrei,
>
>> There is another issue with GRUB2 on OS X which I am not sure has
>> been brought up yet.
>> Right now, AFAIK (but I haven't tested it), GRUB2 (the part that runs
>> from OpenFrimware) can be built
>> with a bootstrap powerpc-elf-targetted GCC hosted on OS X. However,
>> the local GRUB2 binary (one that can run
>> from OS X and perform installation and some such) needs to be
>> compiled with the OS X compiler. Why? OS X doesn't use ELF -
>> it uses Mach-O. If you want to be able to build GRUB2 in OS X with
>> purely the OS X GCC, then the build procedure must take into account
>> the Mach-O
>> output format. AFAIK, new OpenFirmware versions (3.x) can boot Mach-O
>> binaries but I haven't had a chance to experiment with this yet.
>
> You mean the utilities like grub-setup, grub-mkimage, grub-emu, etc?
> They should be able to run on macos, right?  Of perhaps I am missing
> your point.
>
> If those utilities can be build in a better way so nothing breaks and
> it will work on macos, I am quite interested in hearing how to solve
> that.
>
> Mach-O binaries for booting is a different subject.  We rely on ELF
> files, grub-mkimage even creates ELF files and uses ELF load
> segments.  Without it GRUB just won't work, unless grub-mkimage is
> changed intensively.  So it seems easier just to use ELFs in any case.
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



