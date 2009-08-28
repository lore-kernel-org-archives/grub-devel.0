Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh1ub-0004G2-SP
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 09:54:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh1ua-0004FL-Ce
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:54:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh1uV-0004Ct-Fx
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:54:39 -0400
Received: from [199.232.76.173] (port=60456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh1uV-0004Cm-7h
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:54:35 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:48558)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh1uU-0001Ia-N1
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:54:35 -0400
Received: by bwz22 with SMTP id 22so1907500bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 06:54:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=W6xl6IVVUSLyxxuoINAOtXDsJAc47CaJ6HwEdXxvv9w=;
	b=WptKhPyhHsYzVcWIdWWL0mjJW5fFwmunrxbvsVCfw1jAA58kmRTZ1k26WdzwOviysx
	c+ifAq0i6GBBtP28ZZ6Dazn5FikX91Huzn9gi3okAuZRd45e3y5KVYiFoXw03dJOXk5H
	mbE9K+wSFYCl9Mdt0OYslo93XAk0IJywyRNiI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qkIv1+2ng0ULYCI13cjzQAsR+o9CwUPXdBM2LZevb5GYsGhRnsYzyK2RpqUi+KWqeB
	10CMDP1z//XFzfpclxhanDcFPRFroWX30kGX4Ma/O5XJUkuZ0MUS/ikL9nId+0uS1uEY
	6Bwrg/CFJA8Z1CJBmztDBAC7OFoNDScqe5/po=
MIME-Version: 1.0
Received: by 10.204.26.150 with SMTP id e22mr974493bkc.68.1251467672437; Fri, 
	28 Aug 2009 06:54:32 -0700 (PDT)
In-Reply-To: <d7ead6de0908250741v22ab205bm74aee6834d76243@mail.gmail.com>
References: <d7ead6de0908210833p5dc96a48s95e96e4a5c9ba439@mail.gmail.com>
	<20090823104812.GG4130@thorin>
	<a5d587fb0908250706v5b59a147v5f13e8a17821b423@mail.gmail.com>
	<d7ead6de0908250741v22ab205bm74aee6834d76243@mail.gmail.com>
Date: Fri, 28 Aug 2009 15:54:32 +0200
Message-ID: <d7ead6de0908280654s4220225eyf7030067c049b59c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Optimised 1bit blitters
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
X-List-Received-Date: Fri, 28 Aug 2009 13:54:40 -0000

comitted

On Tue, Aug 25, 2009 at 4:41 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Tue, Aug 25, 2009 at 4:06 PM, Michal Suchanek<hramrach@centrum.cz> wro=
te:
>> 2009/8/23 Robert Millan <rmh@aybabtu.com>:
>>> On Fri, Aug 21, 2009 at 05:33:30PM +0200, Vladimir 'phcoder' Serbinenko=
 wrote:
>>>> + =A0for (j =3D 0; j < height; j++)
>>>> + =A0 =A0{
>>>> + =A0 =A0 =A0for (i =3D 0; i < width; i++)
>>>> + =A0 =A0 =A0 =A0{
>>>
>>> It's a bit odd, but GCC doesn't seem to optimize those in a single loop=
. =A0Could
>>> you use "i =3D 0; i < height * width; i++" instead? =A0(for this and th=
e other
>>> similar instances)
>>>
>>> I can't comment much on the rest of this patch, as my understanding of
>>> graphics is limited. =A0But please wait a few days before commit, hopef=
ully
>>> someone else will review.
>>
>> Well, this is not rocket science. You cache a function call which
>> would be done on every iteration otherwise. This is not feasible with
>> other bitmap types (except perhaps 8bit index->8bit index) because
>> they use many more colours.
> It's possible with RGB(A) because color transformation is formula-based.
>>
>> How well tested is this? There are quite a few blitters and some may
>> not be ever used in current code.
> I modified videotest to test every blitting function. This part isn't
> included in the patch because it's dirty.
>>
>> The comment above the blend functions should probably not say they are
>> replace blitters.
>>
> Thanks.
>> Thanks
>>
>> Michal
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


