Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhVFJ-0002O1-Op
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 16:46:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhVFI-0002NT-Ow
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:46:16 -0500
Received: from [140.186.70.92] (port=42787 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhVFI-0002Mp-1L
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:46:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhVFG-00049F-Q5
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:46:15 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:40128)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhVFG-00049B-Kn
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:46:14 -0500
Received: by fxm7 with SMTP id 7so6894410fxm.8
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 13:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Ip1CzbwpZfJOJkCuWHE+DaXbYYRoN9Y5iYKq2cTP9Kc=;
	b=ag/SJVoJOl3VgxBiIi7YWyXrprqGPApdSkVbjMOB8s2lQ9G5MU1nVrb3GcUaDuwipl
	c5TBibzWySVKtn2B0QH7Rju0zglW5ldZp7UAxWo9nXtbBdXrshXnnBnPNVRqeCtx9B4b
	5YaErzVlEkR4yIMzpCWeixmiXQcd7sRGUaLNo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=m7KDIIvIPPUPEWAyW0eVf6l4xfi1+5zwPgmZKCyfwNjtdyK5Px9oxj7YHuVigBWQ3Z
	EzqwARXIOrmTFtJfOPewJQAUOWpwT37UM2vRUoN2ROUqaFgcswTNrIlucMTHSPjTQ/o7
	ZipZhzkBF6XutctMaLPPdmwY1isWY2WdOYXlo=
MIME-Version: 1.0
Received: by 10.239.137.211 with SMTP id m19mr807799hbm.34.1266356773383; Tue, 
	16 Feb 2010 13:46:13 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.1002161325590.16579@oretfbsg.Jrfg.Fha.PBZ>
References: <201002042201.17127.szymon@janc.net.pl>
	<835ef9791a743a0bc02df541c23d7ae6@webmail.rootnode.net>
	<4B7AA14D.507@gmail.com> <201002161958.09505.szymon@janc.net.pl>
	<2e59e6971002161311r2a9b1f6fn9b910f52d61f42c@mail.gmail.com>
	<alpine.GSO.2.00.1002161325590.16579@oretfbsg.Jrfg.Fha.PBZ>
Date: Tue, 16 Feb 2010 15:46:13 -0600
Message-ID: <2e59e6971002161346q5fd381b1qd1162167cb15a354@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH][UPDATED] support for xz compression format
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Feb 2010 21:46:16 -0000

On Tue, Feb 16, 2010 at 3:28 PM, Seth Goldberg <Seth.Goldberg@sun.com> wrot=
e:
> y
>
> Quoting richardvoigt@gmail.com, who wrote the following on Tue, 16 Feb 20=
10:
>
>> On Tue, Feb 16, 2010 at 12:58 PM, Szymon Janc <szymon@janc.net.pl> wrote=
:
>>>
>>> Dnia wtorek 16 luty 2010 o 14:44:45 Vladimir '=CF=86-coder/phcoder' Ser=
binenko
>>> napisa=C5=82(a):
>>>
>>>> + #define VLI_MAX_DIGITS 9
>>>> Are you sure it's 9? It gives only 63 and not 64 bits
>>>
>>> It is a limitation of xz format.
>>>
>>>> + =C2=A0 if (! test_header(file) || ! test_footer(file))
>>>> + =C2=A0 {
>>>> Seeking to the end of file is very expensive on pxe. Can it be skipped=
?
>>>
>>> xz stores uncompressed data size at the end of file, without it file si=
ze
>>> can't
>>> be set.
>>>
>>> gzio has same issue, it reads last 4 bytes of file to determine
>>> uncompressed
>>> data size.
>>
>> Then maybe use of a more sensible format should be strongly
>> encouraged. =C2=A0For sequentially accessed devices like tape, it may be
>> expensive to return to the header to add the size. =C2=A0For flash memor=
y,
>> it may require an overwrite (and flash memory has fast random access,
>> this is pretty much the only case to prefer a footer). =C2=A0And formats
>> which support pipelining of course can't rewind to update a header.
>> But in general the archive will be read many times for each time it is
>> created, so it's best to put the size in the place which is best for
>> the decompressor.
>>
>> Since gzip format allows decompression in pipeline mode, it's a
>> virtual certainty that nothing from the footer is required for
>> processing.
>
> =C2=A0I know I've said this before, but it bears repeating: Don't forget =
about
> network booting! =C2=A0This is precisely the problem for which we came up=
 with a
> different solution for loading large compressed archives via tftp when PX=
E
> booting. =C2=A0The assumption, of course, is that you can size a buffer m=
aximally
> (with some sane maximum) =C2=A0then shrink it once the archive has been
> decompressed. =C2=A0That's what we do and it's served us will with Legacy=
 GRUB
> for years now.

In the case of .xz, there appear to be block headers, where the
uncompressed size is stored up front.  So as long as separate blocks
can go into independent memory allocations, there'd be no need to
oversize the buffer.

>
> =C2=A0--S
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


