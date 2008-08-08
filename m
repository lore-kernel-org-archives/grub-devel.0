Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRIsq-0008AU-3k
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 23:43:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRIsn-00087k-Rq
	for grub-devel@gnu.org; Thu, 07 Aug 2008 23:43:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRIsi-00084d-83
	for grub-devel@gnu.org; Thu, 07 Aug 2008 23:43:16 -0400
Received: from [199.232.76.173] (port=36499 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRIsi-00084a-20
	for grub-devel@gnu.org; Thu, 07 Aug 2008 23:43:12 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:51542)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KRIsh-0005vN-D9
	for grub-devel@gnu.org; Thu, 07 Aug 2008 23:43:11 -0400
Received: by ti-out-0910.google.com with SMTP id u5so354440tia.10
	for <grub-devel@gnu.org>; Thu, 07 Aug 2008 20:43:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=9SNDGOD9s9H861tNTAAtLoscgKQjcrYeZwnvkgJrU/A=;
	b=nXhm7mSJq+JKfWRNTA0la+slM38IRxMEKnLWfR3PXwdA8fVuHT6f/CcPKAYjZjua5e
	PrLU+o+bVlJ6SEjgpsjhTgTTpQNrFKPYQXGNF4dOuvXaWtthTNnYE7fvCqPMUiWJRfh7
	kfBXNp1FkePlE4YgrwexEHmtHfm7DRfhCeQ/U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=CXqCgIDA5QS4NVCpTisXzgScJbCL29xpFjOEkKMhd2XVsF7wuCAjfTiOSLY2y1PBel
	xy1SBvlqWFZPt4QR/sxlf++7gqWb9Nlh0DeilGl/P/L7CdDXbuNcSSOjS2Y6rTarEOJw
	jO1MQmQbV47ATPiaOOrJ1gDdLDsxg/pkDdxxQ=
Received: by 10.110.93.12 with SMTP id q12mr5085995tib.16.1218166989620;
	Thu, 07 Aug 2008 20:43:09 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 7 Aug 2008 20:43:09 -0700 (PDT)
Message-ID: <ca0f59980808072043y6bcfecf7meb7aa3a192ccd6e@mail.gmail.com>
Date: Fri, 8 Aug 2008 11:43:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2444.43725.qm@web31605.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <2444.43725.qm@web31605.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows boot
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
X-List-Received-Date: Fri, 08 Aug 2008 03:43:18 -0000

On Fri, Aug 8, 2008 at 9:58 AM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
>
>
> ----- Original Message ----
> From: Javier Mart=EDn <lordhabbit@gmail.com>
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Sent: Friday, 8 August, 2008 3:56:35 AM
> Subject: Re: Windows boot
>
> Hi again,
>
> 2008/8/7 Viswesh S <viswesh_vichu@yahoo.com>:
>> Hi,
>>
>> I installed ubuntu in the same harddisk(hda) as windows.
>>
>> After installing ubuntu, using grub legacy, I was able to log in to
>> windows,
>> using the entries, rootnoverify and chainloader +1.
>>
>> But when I install grub2 and then modify the grub.cfg with the following=
,
>> statements, it is not working, says ...A disk read error occurred ,Press
>> Ctrl+Alt+Del .
>>
>> This is my grub.cfg
>>
>> menuentry "Windows" {
>>    set root=3D(hd0,3)
>>    chainloader +1
>>
>> }
>>
>> My windows file sytem is in NTFS and not vfat
>>
>> One more thing to check with is, the need of ntfs mod present as part of
>> grub2.So where exactly that is getting used,though I have tried to load
>> the
>> module ntfs and ntfscomp in grub using insmod in grub menu,...but no
>> positive results.
> The FS only matters if you try to access files on the volume, but
> chainloader just reads raw sectors from disk, so the FS module does
> not matter: you could have an SFS partition for the sake of it and it
> would work if the superblock was executable.
>>
>> What might be in grub2, which prevents windows to boot.
> Hmm... you could try booting (hd1) instead of (hd1,1), i.e. Windows'
> MBR instead of its boot sector directly. I'll be back in town tomorrow
> night and then I'll be able to look at my own GRUB config file, but
> Windows has always been a wild beast to master. For the record, my
> tests were with Windows XP Home in an Athlon X2 and with Windows XP
> x64 on an Athlon 64. Thus, I don't know if Intel CPUs triple-fault on
> my code (improbable, because it runs on QEMU) or if Windows Vista
> (which has a changed boot process) works with it.
>
>
> Hi,
>
> Windows I am trying to boot is Windows Server 2003, but anyway that doesn=
t
> matter, as from legacy grub,I am able to boot.This makes it more
> interesting, as I feel we are missing some small intricacy in grub2 in th=
is
> case.
>
> Let me also have a look.

Hi,

What's the command you use in grub legacy ?

BTW, you should know that device number of grub2 is not the same as
grub legacy, the first partition is (hd0,1) instead of (hd0,0).
Anyway, you can use ls to list the current devices.

--=20
Bean


