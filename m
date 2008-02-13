Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPKfo-0003us-10
	for mharc-grub-devel@gnu.org; Wed, 13 Feb 2008 11:41:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPKfm-0003sv-EU
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:41:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPKfj-0003nO-W1
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:41:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPKfj-0003nL-PM
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:41:23 -0500
Received: from rv-out-0910.google.com ([209.85.198.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ardoric@gmail.com>) id 1JPKfj-0005Q5-3b
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:41:23 -0500
Received: by rv-out-0910.google.com with SMTP id c27so63325rvf.6
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 08:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Etn4eoIKoaUqcQWp+kWa3TAbe8c0+/elro5+JLFa41c=;
	b=QSBGo6a9exTP2QRJEsNRCaM0D6X1upqeHPcAc3JinXy3z7ck9M4tene05ebUkMM9wGPb2bxoOuXFDNtCe1St5St0R2qHPjv4gKEze29aVeENS3mYKAPJ5lUGZ3nLz9y4qcq+bHs5IuVIixisUC5yARK39pgxXxb7OnQDgxxp30s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=JV2qtd+uE1RRDqSIRSlgd4/Fnz/+yPWith/1dD1Fim1xDE5/B9ZLf7eXLpA3efkxSJG+zC/+bF3u96/T+ddxAh6RaXXwaouIxwXYmVO0idQgjf8tWnjduIbVlatv/juJIljxudvthCJt0NSYkUeB0iUwt8D5++i0TKFcF3+A/sM=
Received: by 10.141.178.5 with SMTP id f5mr67036rvp.191.1202920880997;
	Wed, 13 Feb 2008 08:41:20 -0800 (PST)
Received: by 10.140.248.15 with HTTP; Wed, 13 Feb 2008 08:41:20 -0800 (PST)
Message-ID: <b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
Date: Wed, 13 Feb 2008 16:41:20 +0000
From: ardoRic <ardoric@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Wed, 13 Feb 2008 16:41:26 -0000

Hello there,

running 'dpkg-reconfigure grub-pc' doesnt get you that option back ?

Ricardo Silva

On Feb 13, 2008 4:19 PM, Arthur Marsh <arthur.marsh@internode.on.net> wrote:
>   Hi, I am running Debian unstable on i386 (Pentium II) and have:
>
> grub-pc 1.96+20080210-1 installed, although the grub menu I am presented
> with is from grub-legacy.
>
> It used to be possible to boot grub 2 from a menu entry in
> /boot/grub/menu.lst of grub-legacy but that entry was removed by a
> recent upgrade and I didn't save a copy )-:.
>
> What entry should be put in grub-legacy's menu.lst to present the option
> to run grub 2?
>
> Regards,
>
> Arthur.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


