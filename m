Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWQG5-0000QE-EA
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2007 00:59:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWQG3-0000Ni-KS
	for grub-devel@gnu.org; Wed, 28 Mar 2007 00:59:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWQG2-0000Lw-2P
	for grub-devel@gnu.org; Wed, 28 Mar 2007 00:59:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWQG1-0000Lq-RU
	for grub-devel@gnu.org; Tue, 27 Mar 2007 23:59:37 -0500
Received: from wx-out-0506.google.com ([66.249.82.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <colyli@gmail.com>) id 1HWQDa-0002XK-7l
	for grub-devel@gnu.org; Wed, 28 Mar 2007 00:57:06 -0400
Received: by wx-out-0506.google.com with SMTP id s17so2641099wxc
	for <grub-devel@gnu.org>; Tue, 27 Mar 2007 21:57:02 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fhXdPWZn3MYWTv/jIMAhXXZMv9K+ZXgHOWq/KVvDq6tjOxme9QaZVW76AH11gSwzt0x34ZxWM2Qr5e7tPz5hqYINQ6b2kbUNVLEN96VgdCjUejucBEqVWHjVijLVq3sO6do59EnNo8NPQOZVBoRJqxwUNK9tz9ez25w6u4uEEIs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ZKJ+nq18ge6oOLJKlNVCQo3TWVRVgVeCFEpRe6stccJXiBoyXGFc6sAfD8GrNOk4jNK1BnQjaD4PadM6M+nf2KA0uidaAtHXJ7gtUzBYRhJBE2QIO/NhwlDauRz42dcx+YUdN9vmk+WF1YPTzzDgs6A3NzT2ndhOj5dB8esXDII=
Received: by 10.70.59.17 with SMTP id h17mr14364391wxa.1175057822073;
	Tue, 27 Mar 2007 21:57:02 -0700 (PDT)
Received: by 10.70.102.19 with HTTP; Tue, 27 Mar 2007 21:57:01 -0700 (PDT)
Message-ID: <4100c4a70703272157p3101eb9ua791ad9eec679809@mail.gmail.com>
Date: Wed, 28 Mar 2007 12:57:01 +0800
From: "coly " <colyli@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <e12e59640703271924l23de8ecew8af0cc3b5fd6491e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703271924l23de8ecew8af0cc3b5fd6491e@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Two SoC ideas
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
X-List-Received-Date: Wed, 28 Mar 2007 04:59:40 -0000

oh, Shen:

You hack for your self, not for others. If you enjoy it, just do it.
If you want your job to be used widely, try to find better ideas. Do
not give up anyway :-)

Coly

2007/3/28, Wei Shen <cquark@gmail.com>:
> Hi,
>
> Since it seems that few people like my ideas, I have not apply for them as
> SoC projects.
>
> If you think they are helpful. I will still try working on them.
>
> Regards,
>
> Wei
>
>
> On 3/23/07, Wei Shen <cquark@gmail.com> wrote:
> >
> >
> > Hi,
> > I have two ideas and wonder whether they are welcome as SoC projects.
> >
> > 1) Simple file editing
> >
> > I think it is useful to add file edit function to Grub. Thus, if an OS
> config file which is required to boot the OS successfully is mistakenly
> written, we can still correct it in Grub and need not to reboot from the
> floppy or cdrom just for the correcting.
> > I know it would greately increase the complexity of Grub to support a
> writable file system. However, if file writing does not change the block
> counts of a file, things are much simpler. Since most config files are small
> (occupying only one block), I think the solution will work.
> >
> > 2) addr option for module command
> >
> > Add nn option: "addr = value" to the module command. If the addr option is
> specified, Grub will load the module to address value instead of the default
> address.
> >
> > Regards,
> >
> > Wei Shen
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


