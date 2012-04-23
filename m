Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMM9v-00060F-1k
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 12:30:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMM9F-0005Az-4P
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:30:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMM98-0006QT-Us
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:29:56 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:35502)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMM98-0006Ny-OX
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:29:50 -0400
Received: by qcsd16 with SMTP id d16so8143141qcs.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 09:29:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=e5DoRHQuNCewTskB0j7c3+DOEoBlxh+Y5G9apx0PsVc=;
	b=olODMVdDuqbaQfj5LaHTFilGRFXNcS2ZUrcUnawJ5iQ7JUeGDFT7XjBxjiN3S/x8GG
	Va7aB6UZlTHps+AAUS/XBJYRFiRWUXjvrzuYkaQxQGaawr4muGmleh089nF1pi6RTPT1
	IpC2Ju+lIAOUbDNujsDp3BQgaoluBATmqWmjYGK1AB23NwKzOnA7x46c4FIGTMW1WAKV
	59q3DPZmHx8XWDIlk06Zn/CqE8XUm+Qdlyvh895QLYp2bxMwUlvFEDtwbLRLThi57AVU
	PraBFFsooFyZWxFJkoWOKSI6Wh4XbgCWvrK81HkGcEIa2a8Bn19CkP0EqrV5blBSif0Y
	1pSw==
MIME-Version: 1.0
Received: by 10.224.182.75 with SMTP id cb11mr10903613qab.26.1335198589140;
	Mon, 23 Apr 2012 09:29:49 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 23 Apr 2012 09:29:49 -0700 (PDT)
In-Reply-To: <CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
Date: Tue, 24 Apr 2012 00:29:49 +0800
Message-ID: <CAF-6-Q3_DP6KK1CpUQG1YTfFAc==wrWYfid2KHbC=7SObQOz0g@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Apr 2012 16:30:01 -0000

Hi,

2012/4/24 Bean <bean123ch@gmail.com>:
> Hi,
>
> 2012/4/23 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> Have you tried with ntfs-3g?
>> Also if the problem is with only one directory, it's better if it stays
>> the way it is. The only quirk associated with false assumption about
>> case-sensitivity is the need to reference the name in correct case which
>> should be done anyway. If you wrongly assume case insensitivity some
>> files may become inaccessible with is more serious.
>> OS may forbid some file names without it being FS limitation (conversely
>> OS may fail to enforce FS limitation like an old trick with ".." in the
>> root directory)
>>
>
> I did some testing and found more serious issue, it seems directories
> like Windows, Users has disappeared. I need more testing to find the
> problem.

Oh sorry, i forgot that windows 7 stores boot files in a separate
partition. It seems almost all files windows 7 created during
installation uses this settings (all files and directories in
/Windows, /Users, etc)

--=20
Best wishes
Bean

