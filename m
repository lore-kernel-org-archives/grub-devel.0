Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MErGi-0005GU-9R
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 16:53:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MErGg-0005Eb-Fq
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:53:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MErGb-000573-8u
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:53:01 -0400
Received: from [199.232.76.173] (port=49450 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MErGb-000570-3c
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:52:57 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:35618)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MErGa-000152-LI
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:52:56 -0400
Received: by bwz7 with SMTP id 7so144084bwz.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 13:52:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=DUjbiVu+dJF0VunJzZIdZhO8EQ+pivC/k3cPHFz+Yko=;
	b=HmdebK7pULr+S0x7FvxzdIeqraMId5AQ7cwgqU1y/Q/E5iBuA9rmEYgn41pl3artVK
	gB41o+QOWg03CA7c2jdSBOcEGWYEyY81MSE8dbGzeoduIpnCbhnNfXZTQDZAuSAd0tlW
	tAUvLcF0INLAsKiHI7iZ6fWOeatFNso7KVNMQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fOMHbZDZRQBMzFGNWt8TUm4tjuT+D18ll80/o5KTZK6I9UZ4f4eU5EbtBaqMzCjdH+
	FhDKTyjpCJVll4SlTpt5d3rFNgTfeUQ1rjancUM9stBnS08TF02sldA69d8byCmShdez
	dXnUAIDsKFcWGcmVJ/TuChv1VrosmJr2aEBwo=
MIME-Version: 1.0
Received: by 10.204.71.15 with SMTP id f15mr2874655bkj.42.1244753575560; Thu, 
	11 Jun 2009 13:52:55 -0700 (PDT)
In-Reply-To: <1244752459.9926.10.camel@mj>
References: <E1MESar-000663-Ax@cvs.savannah.gnu.org>
	<4A315D61.8060705@t-online.de>
	<d7ead6de0906111245l94e612gb7d5182f99db10a7@mail.gmail.com>
	<4A3161C6.3040405@t-online.de>
	<d7ead6de0906111305o60d443e5ha81496e9091e5847@mail.gmail.com>
	<1244751636.9926.6.camel@mj>
	<d7ead6de0906111327k9e52c78g6237792c8b85fda5@mail.gmail.com>
	<1244752459.9926.10.camel@mj>
Date: Thu, 11 Jun 2009 22:52:55 +0200
Message-ID: <d7ead6de0906111352l11d155bbj4a4b9a9efa1795dd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [2290] 2009-06-10 Pavel Roskin <proski@gnu.org>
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
X-List-Received-Date: Thu, 11 Jun 2009 20:53:03 -0000

On Thu, Jun 11, 2009 at 10:34 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-06-11 at 22:27 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> 2) rename main to main,start,_start,__start,_main or __main. Just find
>> one that works by bruteforce in script
>
> We can use -Wl,--defsym,___main=3D0x8100 as it's done elsewhere in
> configure.ac. =A0Let me just check it doesn't break anything.
I'm ok with this one. I have no access to Apple's toolchain right now
but it was reported to me it has a similar problem. There
-Wl,--defsym,start=3D0x8100 -Wl,--defsym,_start=3D0x8100 should help. I'll
tell tomorrow exactly
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


