Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQhdQ-0007rx-TB
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 14:28:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42133)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQhdN-0007oM-UK
	for grub-devel@gnu.org; Wed, 25 Feb 2015 14:28:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQhdM-0007wR-NJ
	for grub-devel@gnu.org; Wed, 25 Feb 2015 14:28:37 -0500
Received: from mail-wg0-x22a.google.com ([2a00:1450:400c:c00::22a]:44751)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQhdM-0007vt-Gd
	for grub-devel@gnu.org; Wed, 25 Feb 2015 14:28:36 -0500
Received: by wggx12 with SMTP id x12so5724229wgg.11
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 11:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=D0L3cgmZdXqRMdIbCYw9pYv7Jjc5nxhCAIrcDe0/nmM=;
	b=Fv6vpYepOdwdX0AZUsHzRWGvrQWhIFmiDeYvmyefqoTYswIUFRJHYSr+GxAA+X7DXH
	adyJWFlxJhbxBY4F2iMDzg9IAufEJZbkvTQHZAQwRIrk/ML5ol2tfaqTTPJrWFq+bPqr
	AO718esfvInk1vOfK1A3qkk2wZmBKGDDDee8J01F2KRXyhDKb+EWf6dBuf8OGUax1gWr
	uFlW+4oQkfLjpoOr/wjY9Or4omZT2SlEoxjUzB4luwkXAky7hQKO6+LS8dgiSXIcity/
	1zeSppkyUibBK4+7F0KMDvJUcxNJ15VAzck6wxod3wva8TlhSIV0hvCE7k2ZdKbZBKoF
	PAuw==
MIME-Version: 1.0
X-Received: by 10.194.234.40 with SMTP id ub8mr9595752wjc.100.1424892515760;
	Wed, 25 Feb 2015 11:28:35 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Wed, 25 Feb 2015 11:28:35 -0800 (PST)
In-Reply-To: <54EE1AF7.50305@gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
	<CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
	<CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
	<CAN9vWDJxY5qgvBrtHXkT5jdYNGO9nsjp7Ud2axku=1yndWUOpA@mail.gmail.com>
	<54EE1AF7.50305@gmail.com>
Date: Wed, 25 Feb 2015 20:28:35 +0100
Message-ID: <CAN9vWDJ=zVD9nTcqa7Ce+G+kHXm0bcAEchaCOLT9Sx40WzwcHQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22a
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
X-List-Received-Date: Wed, 25 Feb 2015 19:28:39 -0000

your patch still has graphical glitches: http://puu.sh/gcpco/da369f26c7.png
btw it should be legal because modified GPL code still is GPL code.

On Wed, Feb 25, 2015 at 7:56 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 25.02.2015 19:46, Michael Zimmermann wrote:
>>
>> oh ok so linux's div/mod/... assembler is as slow/fast as grub's code?
>> Linux uses armv5>=3D ifdefs. Maybe we could optimized things a little :)
>> About scale_nn,
>> amarullz(https://plus.google.com/u/0/+AhmadAmarullah/about) wrote a
>> optimized version without divs:
>> loops: http://pastebin.com/MaZqWSA9
>> memcpy: http://pastebin.com/iNq0V5Tw
>>
> Please try my patch (reattached here after minor fixes). The patch by
> anonymous source, sent by third-party through pastebin isn't acceptable f=
rom
> legal perspective
>
>> this code works a little faster. I'm still questioning the efficiency
>> math operations because on slow devices there are other bottlenecks of
>> the same kind(like de/compression).
>>
>> On Wed, Feb 25, 2015 at 7:41 PM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>>
>>> ARMv7 doesn't mandate div instructions. It's a separate flag in feature=
s.
>>> GRUB supports earlier CPUs as well and we use them for testing. My only
>>> test
>>> machine is armv6
>>>
>>> Le 2015-02-25 19:38, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a
>>> =C3=A9crit
>>> :
>>>
>>>> Why u think the native div code would crash on most devices? I support
>>>> ARMv7+ only anyway.
>>>>
>>>> On Wed, Feb 25, 2015 at 5:23 PM, Leif Lindholm
>>>> <leif.lindholm@linaro.org>
>>>> wrote:
>>>>>
>>>>> On Wed, Feb 25, 2015 at 03:45:40PM +0000, Leif Lindholm wrote:
>>>>>>>>>
>>>>>>>>> Some technical info:
>>>>>>>>> ARMv7
>>>>>>>>> Linaro GCC 4.9
>>>>>>
>>>>>>
>>>>>> I don't see any calls to any of the __aeabi helpers generated for th=
is
>>>>>> file with current head. Which specific Linaro toolchain are you usin=
g?
>>>>>> (mine is"Linaro GCC 4.9-2014.09").
>>>>>
>>>>>
>>>>> Scratch that, I do see them. Just failing to drive the tools properly=
.
>>>>>
>>>>> /
>>>>>      Leif
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

