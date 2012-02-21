Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rzshm-0000Rt-FL
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 11:36:42 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41619)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rzshe-00007A-Mh
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:36:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RzshY-0005jY-Tm
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:36:34 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:41235)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RzshY-0005jF-C6
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:36:28 -0500
Received: by obbta7 with SMTP id ta7so10608473obb.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 08:36:27 -0800 (PST)
Received-SPF: pass (google.com: domain of the.ridikulus.rat@gmail.com
	designates 10.182.11.6 as permitted sender)
	client-ip=10.182.11.6; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	the.ridikulus.rat@gmail.com designates 10.182.11.6 as permitted
	sender) smtp.mail=the.ridikulus.rat@gmail.com;
	dkim=pass header.i=the.ridikulus.rat@gmail.com
Received: from mr.google.com ([10.182.11.6])
	by 10.182.11.6 with SMTP id m6mr15913668obb.74.1329842187271 (num_hops
	= 1); Tue, 21 Feb 2012 08:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=1h3ONqpiudMDWOaTLmf32/aUXIRtK8vlua4w/uwkQjM=;
	b=exCrbPMPHGpItaGap15oln3tZJPZvghAvkqczlmBErh1vKaxA+6y3yW3bVv4NkmthU
	H+YYRgwpzC2lMJnz6Tcot82Ph6oeiMoKGAqyZ0rk7GspZkdJdDQ1aHRjExdcc065vhPG
	rQr5Z7uY1R0BnAx2/NL4f5P8T5f9Eo+5sK9Ak=
Received: by 10.182.11.6 with SMTP id m6mr13547103obb.74.1329842187226; Tue,
	21 Feb 2012 08:36:27 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Tue, 21 Feb 2012 08:36:07 -0800 (PST)
In-Reply-To: <4F42DDF4.5080204@gmail.com>
References: <CAMPnHXxYkjvTmRnuT7AdzCOT-Urh5jEfz98F92OE_BnK05pAyA@mail.gmail.com>
	<4F42DDF4.5080204@gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Tue, 21 Feb 2012 22:06:07 +0530
Message-ID: <CAMPnHXzD2fuYDcOAo3ahFFkOXQcBaigLxcjm9fU3LK0sR=KSgQ@mail.gmail.com>
Subject: Re: Fix for pkgdatadir grub-mkconfig_lib in all util scripts and
	grub.d scripts
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Tue, 21 Feb 2012 16:36:40 -0000

2012/2/21 Gr=C3=A9goire Sutre <gregoire.sutre@gmail.com>:
> On 02/20/2012 06:47 PM, Keshav P R wrote:
>>
>> Hi,
>> =C2=A0 =C2=A0 Attached patch fixes runtime error due to sed transform us=
ed in
>> pkgdatadir
>
>
> Maybe we should apply the sed transform to grub-mkconfig_lib's
> installation directory, i.e., install grub-mkconfig_lib alongside
> unicode.pf2 and friends?

That might make it difficult for third party scripts in /etc/grub.d
(like os-prober or memtest) to source grub-mkconfig_lib since they do
not know about the sed transform.

>
> Gr=C3=A9goire
>
>> # /_grub_/grub_uefi_x86_64/bin/grub_uefi_x86_64-mkstandalone -h
>> /_grub_/grub_uefi_x86_64/bin/grub_uefi_x86_64-mkstandalone: line 46:
>> /_grub_/grub_uefi_x86_64/share/grub_uefi_x86_64/grub-mkconfig_lib: No
>> such file or directory
>>
>> File is at /_grub_/grub_uefi_x86_64/share/grub/grub-mkconfig_lib (in my
>> case).
>>
>> Please apply this. Thanks in advance.
>>
>> Regards.
>>
>> Keshav
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

