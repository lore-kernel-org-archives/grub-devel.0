Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hs5dq-0002ka-Kl
	for mharc-grub-devel@gnu.org; Sat, 26 May 2007 19:25:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hs5dp-0002kV-Lu
	for grub-devel@gnu.org; Sat, 26 May 2007 19:25:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hs5do-0002k3-9c
	for grub-devel@gnu.org; Sat, 26 May 2007 19:25:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hs5do-0002jz-2F
	for grub-devel@gnu.org; Sat, 26 May 2007 19:25:44 -0400
Received: from an-out-0708.google.com ([209.85.132.245])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1Hs5dn-0007hy-E5
	for grub-devel@gnu.org; Sat, 26 May 2007 19:25:43 -0400
Received: by an-out-0708.google.com with SMTP id c25so307757ana
	for <grub-devel@gnu.org>; Sat, 26 May 2007 16:25:42 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UbiDxP2N9nWBC0wZc7BPRE/gruTDI6hXgHeT7qmaKkNYMjnKPR1ryGH4uibbiGHLOJQGOm9Yxl3FDXwgCsn1PZwcfmt6CksSgy9qu9iyvnfKJE1Sle4jo/WS+zV6eljA+SMLsq33hVhqRxe08k0/3IE+kCbyo++HFu0MHkG2w0w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=O513OSnNReE1T7HHDyfKEQA7wHfXaXXja8/USQPtjyNWxxhulbNmT+u7jn0a/glBy0A6R9muNeqlFlHLJRHxqkud7feXcmD/o7QokB/Blvyv5eup7/J55gjvBvw6FZOa4llA+9Mm8v7BkLDtVUp4ii+TP53MiC7X4YaEPaNImVQ=
Received: by 10.101.71.16 with SMTP id y16mr3665216ank.1180221942826;
	Sat, 26 May 2007 16:25:42 -0700 (PDT)
Received: by 10.100.137.9 with HTTP; Sat, 26 May 2007 16:25:42 -0700 (PDT)
Message-ID: <9f50a7a00705261625g718f8d8ah9ba32d248ad11358@mail.gmail.com>
Date: Sat, 26 May 2007 18:25:42 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <10779735.post@talk.nabble.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <10779735.post@talk.nabble.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: TPM chip and Grub bootloader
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
X-List-Received-Date: Sat, 26 May 2007 23:25:45 -0000

There are some patches floating around in the world for grub1 to use
TPM. Actually you can find it here:

http://sourceforge.net/projects/trustedgrub/

It is still being kept up as there was a release this month. This
would be a good project to look at, if you have not already.

On 5/24/07, karmo <myfreneticvisions-grub@yahoo.it> wrote:
>
> hi
> i want to program Grub to use the TPM chip to load certified Operating
> System (like windows or redhat, it doesn't matter....but perhaps i will use
> a redhat versione).
> can you give me documents about how to do this?
> thanks
>
> ps sorry for my scholastic english ;)
> --
> View this message in context: http://www.nabble.com/TPM-chip-and-Grub-bootloader-tf3808785.html#a10779735
> Sent from the Grub - Dev mailing list archive at Nabble.com.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


