Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMMWf-0003lp-7Y
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 12:54:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50351)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMMWc-0003l5-Tf
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:54:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMMWb-0006PU-7d
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:54:06 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:34307)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMMWb-0006PL-0c
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:54:05 -0400
Received: by qcsd16 with SMTP id d16so8162167qcs.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 09:54:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=EtdrgfewhBvcogP927k5jPWS85IKxe9qNPeiFTW4EFo=;
	b=OeIOQU6orxt+C43tR1RK9z5Umcyo0i+5FBKB+/u6dl49+T1WSkdqIvxqdmuHp2vCy+
	1JeFXmmiQYuevtrfHbBY2j5nW9AowuhevqUwz5ECoDsun6ywbOHBmmcqlh9hQUxsswhy
	MTYMgST1wLC/eA6h9dzgmnSIFhqP7Kh72rq4gPYdjo0ba2GJI3vcGPMssZqkZIEIajKk
	plbvb1YQsevH2Ae6wAgZrgyj6fN72rLgHExItZuPM+eFG+az4Yh6IgnuLYlVF2vzi5Da
	2l0TSWMVxAzkpLAwkYTH7Jc7D/sTMQiHNpiOcJFbfH548rLAul82/YntMH4ZH77GsBXW
	iTlg==
MIME-Version: 1.0
Received: by 10.224.185.201 with SMTP id cp9mr14468768qab.91.1335200043417;
	Mon, 23 Apr 2012 09:54:03 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 23 Apr 2012 09:54:03 -0700 (PDT)
In-Reply-To: <4F9583E7.8060500@gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
	<4F9583E7.8060500@gmail.com>
Date: Tue, 24 Apr 2012 00:54:03 +0800
Message-ID: <CAF-6-Q1nXp8e2aEuXBDxdLJ3V_fiSABP9k0LVfc4UQB5311=Sg@mail.gmail.com>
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
X-List-Received-Date: Mon, 23 Apr 2012 16:54:08 -0000

Hi,

2012/4/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 23.04.2012 18:03, Bean wrote:
>> Hi,
>>
>> 2012/4/23 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>>> Have you tried with ntfs-3g?
>>> Also if the problem is with only one directory, it's better if it stays
>>> the way it is. The only quirk associated with false assumption about
>>> case-sensitivity is the need to reference the name in correct case whic=
h
>>> should be done anyway. If you wrongly assume case insensitivity some
>>> files may become inaccessible with is more serious.
>>> OS may forbid some file names without it being FS limitation (conversel=
y
>>> OS may fail to enforce FS limitation like an old trick with ".." in the
>>> root directory)
>>>
>> I did some testing and found more serious issue, it seems directories
>> like Windows, Users has disappeared. I need more testing to find the
>> problem.
> "disappeared" as in "no longer visible in GRUB"? Do you have a way to
> recreate. If so we could add it to (unreleased) FS tests.

Actually there is no problem. Windows 7 stores boot files in one
partition and system files in another, so you won't find Windows
directory in the boot partition. I constantly forget about it.

BTW, I think i understand how this flag works. If the file is
installed by Windows and not writable, it has a TrustedInstaller
security descriptor and namespace is set  to 0, for example
C:\Windows\notepad.exe. If the file is modified, there is no
TrustedInstaller descriptor and namespace is set to 1, such as
C:\Windows\win.ini. It seems this flag is not used for unix namespace
anymore.

--=20
Best wishes
Bean

