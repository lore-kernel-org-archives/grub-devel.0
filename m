Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ldrpi-0003Zo-7V
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 15:00:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ldrpg-0003Zc-Q8
	for grub-devel@gnu.org; Sun, 01 Mar 2009 15:00:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ldrpf-0003ZD-Bo
	for grub-devel@gnu.org; Sun, 01 Mar 2009 15:00:16 -0500
Received: from [199.232.76.173] (port=48771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ldrpf-0003ZA-6m
	for grub-devel@gnu.org; Sun, 01 Mar 2009 15:00:15 -0500
Received: from ti-out-0910.google.com ([209.85.142.184]:54725)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ldrpe-0004io-JC
	for grub-devel@gnu.org; Sun, 01 Mar 2009 15:00:14 -0500
Received: by ti-out-0910.google.com with SMTP id j3so2500046tid.10
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 12:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=dvaQEPDIfe8rXddRo95FLyDIlmMKStnWY6iRI6j4C+w=;
	b=vcrRlcj7ZtldoBdVvAMCikwMGTw/vNy98dfzjbjdAxmBK11n+wmEKSbSdsYRruakdd
	XbzLBvANu6+pXtppfQFdJdsbx7Rcp4zXhNdEoUquOfu+bhXOBU5/7eAD6L42k9er41tz
	tg7hMRfPw3GzKBj1/EqoNwiWRq6FUzddFlKMs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gB7LsG5/iCwxeBKLW7JlFtExFS9VoNTaLgHWXnwKUAm5kPQSlt6LdvnVugneg1eYpr
	Akltc9ES4T9gdwy4ZXIOYBGdFDjaVrS/v0GLqqxL5l21HKbLLDx86NxQ+E85SZfl2iQ9
	Ff72N4M9tmnagkWguFcot+lxGxxi39EbvV0nE=
MIME-Version: 1.0
Received: by 10.110.43.18 with SMTP id q18mr4505575tiq.56.1235937612526; Sun, 
	01 Mar 2009 12:00:12 -0800 (PST)
In-Reply-To: <49AA682D.4040602@gmail.com>
References: <49A96398.1070609@gmail.com> <49AA682D.4040602@gmail.com>
Date: Mon, 2 Mar 2009 04:00:12 +0800
Message-ID: <ca0f59980903011200t55589582iae817fc5e9c8f301@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Efiemu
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
X-List-Received-Date: Sun, 01 Mar 2009 20:00:17 -0000

On Sun, Mar 1, 2009 at 6:49 PM, phcoder <phcoder@gmail.com> wrote:
> Naming problem fixed
>>
>> Usage:
>> First compile grub2 with this patch and efiemu runtime (in archive)
>
> Now it's compiled by normal make

Hi,

Thanks a lot for your effort, this could be the next major feature of
grub2. The patch itself is quite large, I only skim over a bit. Here
are some suggestion.

First, I notice some novel use of macro. For example, use GRUB_EFI to
wrap around efi calls, which expands to different prefix in different
environment. I'm not a big fan of macro, and this seems a little
weird.

Also, perhaps you should just avoid linux_efiemu altogether. The efi
linux loader contains some tricks that mostly make sense in apple efi
firmware, and it might cause hazard in bios environment. Besides, if
it's just for testing purpose, linux is not a very good efi citizen,
it doesn't even have a efi loader of its own.

-- 
Bean


