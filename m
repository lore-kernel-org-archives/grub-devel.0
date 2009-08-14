Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbvVI-0005aa-Po
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 08:03:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbvVH-0005Zk-5O
	for grub-devel@gnu.org; Fri, 14 Aug 2009 08:03:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbvVC-0005X4-DO
	for grub-devel@gnu.org; Fri, 14 Aug 2009 08:03:26 -0400
Received: from [199.232.76.173] (port=50294 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbvVC-0005Wh-38
	for grub-devel@gnu.org; Fri, 14 Aug 2009 08:03:22 -0400
Received: from mail-fx0-f219.google.com ([209.85.220.219]:42398)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbvVA-0003Mp-T3
	for grub-devel@gnu.org; Fri, 14 Aug 2009 08:03:21 -0400
Received: by fxm19 with SMTP id 19so1090306fxm.2
	for <grub-devel@gnu.org>; Fri, 14 Aug 2009 05:03:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zkoSYsE1VMNRrOYwRCEb+L8aA8ZLtPNBoNLOHqMDNO4=;
	b=W7EFnethVh2Vh0yI0npqsi0iqv6FsnZwCmpiLA0J5OneKXB8Ez0cKaYg7Bh7xJUImu
	2C1Y+YoQN8ZexxY9l2btk3YN72SDdWWhOn5DCHxCcL9VC35JzVScaMvU6NnQVwo8udrs
	TBt5lUKZCslQyyGOEbkbrnIRTGiafOfo7hHr4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=clruudPjKOogeVc8knjabkGYy4AnQfr+omaUeRJ2lamxdfq100JTf9wXLCjqnBfLKf
	nRJbmDN4kJVPhcSNiOE1+HCSpbEL7za8NNm1efiP6L8K1k8ofKvBPDjqtCBahytGRjKb
	8oZJJBvq9e0dKP/lnY5xtwb9m1f+jOxAqoZfo=
MIME-Version: 1.0
Received: by 10.204.52.136 with SMTP id i8mr1156514bkg.160.1250251398511; Fri, 
	14 Aug 2009 05:03:18 -0700 (PDT)
In-Reply-To: <5277f7fa0908132148m33c1f826ka89dcfb69e2e2eae@mail.gmail.com>
References: <20090812231214.2f6ecac3@shiva.selfip.org>
	<d7ead6de0908121312u602c1e13i95551ed63054667d@mail.gmail.com>
	<5277f7fa0908130230w3e307b85q7f4c4d1605a60af5@mail.gmail.com>
	<20090813205407.GN22130@thorin>
	<5277f7fa0908132148m33c1f826ka89dcfb69e2e2eae@mail.gmail.com>
Date: Fri, 14 Aug 2009 14:03:18 +0200
Message-ID: <d7ead6de0908140503r4f622137uc763cfd7ec5008fd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Is it possible to boot Syslinux com32 module from grub2 ?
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
X-List-Received-Date: Fri, 14 Aug 2009 12:03:27 -0000

>
> Hello Robert,
>
> Today I got a response from hdt developers. They mentioned that hdt
> needs some syslinux internal hence it will not function without
> syslinux.
Probably grub exposes to its modules a similar functionality as
syslinux to com32. Of course function names differ but prbably by
writing few include files it's possible to create source-level
compatibility. The resulting module can then be put to grub-extras
> If multiboot approach can solve this I'll look into it
> definately.
If you want to do it with multiboot have a look at libpayload and
libOSDK. Probably they can provide an environment you need.
>
> Thanks
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


