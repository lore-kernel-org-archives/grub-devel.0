Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YR52S-0003DT-6P
	for mharc-grub-devel@gnu.org; Thu, 26 Feb 2015 15:28:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57433)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YR52O-0003BF-JZ
	for grub-devel@gnu.org; Thu, 26 Feb 2015 15:28:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YR52J-0004ew-OM
	for grub-devel@gnu.org; Thu, 26 Feb 2015 15:28:00 -0500
Received: from mail-we0-x22c.google.com ([2a00:1450:400c:c03::22c]:33353)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YR52J-0004er-GS
	for grub-devel@gnu.org; Thu, 26 Feb 2015 15:27:55 -0500
Received: by wevk48 with SMTP id k48so14543058wev.0
	for <grub-devel@gnu.org>; Thu, 26 Feb 2015 12:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=mppYpkW7UVAezAwNp7ev8pzKvBM7vIiully6XjAGCuc=;
	b=sHaPhANheVINiljl0MGm/Z+UzsYYzeavkhYgZ95rpo4PscfNiIpocOI+SDlvHpgD0U
	k22f2nk2tpcz/lN+o22wlPUx5vUbSZt2HaCPjYXAAWda14XZ4CPHIke7PECI4cTJ8TCd
	FVc/yZIHAuNiHNbTqOAV6vr09gFO7wqpMFxemAfmsOueSRbbrDqxcaiRqRUqwi+pAr5g
	nsiFbRKZRpjBoXF2zc7cBEVKFP3mDDW9Jn7ic+k0U5EgQe3c/bLW9WEF4yNGsjKFxx/I
	M6T4gsxG3QUn8ZTR3NTrmyaReDKk31o2+2OYU9U/T4gXC8kIAQw66xXuYvViK5k3kYJA
	MgBA==
MIME-Version: 1.0
X-Received: by 10.180.104.34 with SMTP id gb2mr23220606wib.7.1424982474217;
	Thu, 26 Feb 2015 12:27:54 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Thu, 26 Feb 2015 12:27:54 -0800 (PST)
In-Reply-To: <54EF54E1.5050109@gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
	<CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
	<CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
	<CAN9vWDJxY5qgvBrtHXkT5jdYNGO9nsjp7Ud2axku=1yndWUOpA@mail.gmail.com>
	<54EF4D5B.6030305@gmail.com>
	<CAN9vWD+DVxgwVQpDx5bAgsrokpO6XKTMxUe4sEOUAN8W1oRKfQ@mail.gmail.com>
	<54EF54E1.5050109@gmail.com>
Date: Thu, 26 Feb 2015 21:27:54 +0100
Message-ID: <CAN9vWD+9fXgkECCf5GprFxyJcfPpybyJy84Y+kUVj3kPUmwLxA@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22c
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
X-List-Received-Date: Thu, 26 Feb 2015 20:28:02 -0000

well as u can see, boottime isn't detailed enough:
http://puu.sh/gdRXp/fc8fc176ce.png

Maybe I can hack printf to act a boottime.

On Thu, Feb 26, 2015 at 6:16 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 26.02.2015 18:10, Michael Zimmermann wrote:
>>
>> Is there a way to create a performance profile so I can see what
>> exactly needs so much time? I don't have JTAG but maybe UART+GDB could
>> help with that.
>>
> Have a look at boot_time.
>
>> adding prints is kind of annoying :D
>>
>> On Thu, Feb 26, 2015 at 5:44 PM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
>> <phcoder@gmail.com> wrote:
>>>
>>> On 25.02.2015 19:46, Michael Zimmermann wrote:
>>>>
>>>>
>>>> I'm still questioning the efficiency
>>>> math operations because on slow devices there are other bottlenecks of
>>>> the same kind(like de/compression).
>>>
>>>
>>> That's pure speculation at that point. GRUB has 3 compression algorithm=
s:
>>> - minilzo. Has some divisions in parts which GRUB doesn't use. Those
>>> parts
>>> are easily disablable and I'll just do so.
>>> - gzip. Uses division only in zlib header check. I'll optimise it a
>>> little
>>> but it's only one division in header check, not in compressed data body=
.
>>> - xz. No divisions
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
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

