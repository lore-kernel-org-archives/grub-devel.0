Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtCNG-0000rc-MB
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 22:58:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtCNE-0000rI-Uq
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:58:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtCN9-0000qu-FI
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:58:15 -0400
Received: from [199.232.76.173] (port=60947 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtCN9-0000qr-BU
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:58:11 -0400
Received: from wf-out-1314.google.com ([209.85.200.172]:8454)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtCN8-0005IM-Pd
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:58:11 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1799975wfg.24
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 19:58:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vmqSVQjkoC/NDfbKXbE/SHhvkof659PLTPrjj5Axv4Y=;
	b=nrzoz6S/3uNF0u5Z8TFQhfXuCuXbXClkPLI+Yjdx5O2ae2GH4/LjrqIwGwnrlPpku6
	szj7/g7qcJ8P3gPyAsgGQmd1GDzs7nvzE7jMdwbM4Z8UqvHogsmS6gLsa4VitaV02t78
	2htalxo8SudH/+LWZVMRjmppc7wdSoeIZIOmc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZXwBnFzJd1nJXST1jgJAAm99U+7Vm1WZRC6eJoKrmdqeac2sx3/NU4MAQl2aIba6Zp
	ASpE5xDaVKttjdNNjoA+dVqqLqax/dq3PQc306BR9vxZmuu0I0AXhLNPc53ACJWE+bkR
	wQ5h5IZkh+7p7zBN3pUPJ7nkGMr0ifggyGaqY=
MIME-Version: 1.0
Received: by 10.142.207.8 with SMTP id e8mr2408125wfg.338.1239591489287; Sun, 
	12 Apr 2009 19:58:09 -0700 (PDT)
In-Reply-To: <7abf96460904121926w20636510i4541c27b6630d075@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
	<7abf96460904121926w20636510i4541c27b6630d075@mail.gmail.com>
Date: Mon, 13 Apr 2009 12:58:09 +1000
Message-ID: <7abf96460904121958g4096dde2m5e396eb8e0a64a86@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Mon, 13 Apr 2009 02:58:17 -0000

Hello

Sorry, I forgot to thank PHcoder.

Thank you also PHcoder, with Bean's patch, and your
enchancements/patch-of-patch, I should be able to successfully install
FreeBSD 64-bit onto a Logical Partition
(http://forums.freebsd.org/showthread.php?t=3248), by using the GRUB2
bootloader, instead of the FreeBSD BootLoader.

So much thanks to both PHcoder and Bean!

You have greatly helped me (and others), this will help me so much!!!

Thanks once again,

Panarchy

On Mon, Apr 13, 2009 at 12:26 PM, Chip Panarchy <forumanarchy@gmail.com> wrote:
> +1
>
> Beautiful!
>
> Thanks a heap Bean...
>
> Haven't tried it yet, but will!
>
> Exactly what I've been requested, thanks once again!
>
> Panarchy
>
> On Mon, Apr 13, 2009 at 1:27 AM, phcoder <phcoder@gmail.com> wrote:
>> Bean kindly allowed me to mess with this patch. So here comes an improved
>> version. I moved helpers out of the kernels. Because of how FreeBSD expects
>> the initial virtual memory mapping only first GB of physical memory is
>> accessible so it was required to use of trampoline technique.
>> Bean wrote:
>>>
>>> Hi,
>>>
>>> This patch allows you to load amd64 freebsd kernel directly, here is an
>>> example:
>>>
>>> set root=(hd0,1,a)
>>> freebsd /boot/kernel/kernel
>>> freebsd_loadenv /boot/device.hints
>>> set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
>>> boot
>>>
>>> Test successfully on FreeBSD 7.1 amd64.
>>>
>>>
>>>
>>> ------------------------------------------------------------------------
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> --
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>


