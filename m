Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEqsZ-0006xr-TB
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 16:28:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEqsY-0006xk-3N
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:28:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEqsT-0006xE-IM
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:28:05 -0400
Received: from [199.232.76.173] (port=38820 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEqsT-0006xB-CB
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:28:01 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:57608)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MEqsT-0006AX-1f
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:28:01 -0400
Received: by bwz7 with SMTP id 7so123692bwz.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 13:27:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=+ICeLv748fF2V9C/HVVQoCnrUymGBpG+91LxPc8N6gc=;
	b=mNWf6r/DtqiTawpkfgBhjtmyitzjKKzsq+WAl+SdsM86ZxOIT1r4x3DscRUSMHdYAS
	bhbrXuIVX8gbBHcdD0sk5L/QpiX6pdz15haFCL190qxA9QVRXtQiFoyMJI7YFw/Yz7H+
	Aen2aCu+Eju6APBecG55z5Zw6fmpgFb2ayGDs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BXsxeat0cDUdIQpCHCvZwYxCIzpcEONC6qc59Tm+khsoJkXoZ051/3gg4w4nA8MO/H
	PRm0mDT53d/bsl2+KbWIB27g1r7qG96zMcC1dwZ8/e6df4qJ5v89j/idynyhAngSs9kl
	4tnKDu1NIRBTLuGgPUeiHijG8S7jOu5O9T1+s=
MIME-Version: 1.0
Received: by 10.204.114.140 with SMTP id e12mr2876065bkq.68.1244752077171; 
	Thu, 11 Jun 2009 13:27:57 -0700 (PDT)
In-Reply-To: <1244751636.9926.6.camel@mj>
References: <E1MESar-000663-Ax@cvs.savannah.gnu.org>
	<4A315D61.8060705@t-online.de>
	<d7ead6de0906111245l94e612gb7d5182f99db10a7@mail.gmail.com>
	<4A3161C6.3040405@t-online.de>
	<d7ead6de0906111305o60d443e5ha81496e9091e5847@mail.gmail.com>
	<1244751636.9926.6.camel@mj>
Date: Thu, 11 Jun 2009 22:27:57 +0200
Message-ID: <d7ead6de0906111327k9e52c78g6237792c8b85fda5@mail.gmail.com>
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
X-List-Received-Date: Thu, 11 Jun 2009 20:28:06 -0000

On Thu, Jun 11, 2009 at 10:20 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-06-11 at 22:05 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
>> > I would suggest to undo commit 2290 for now.
>> I think we should commit Pavel's patch on using same ld everywhere.
>
> You mean the ld script? =A0I'll try to resurrect it, but now I'll need to
> have a special case for the Apple build system.
Just let the Apple's build system as it is. Unfortunately it doesn't
support ld scripts
> =A0That should take care
> of the BSS clearing. =A0As for grub_PROG_LD_BUILD_ID_NONE, perhaps we nee=
d
> to look for another approach.
Possibilities
1) to test both with and without -nostdlib and check that at least one
works. I don't like this one
2) rename main to main,start,_start,__start,_main or __main. Just find
one that works by bruteforce in script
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


