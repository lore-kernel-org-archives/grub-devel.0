Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c3hj4-0001CA-EJ
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2016 06:04:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38763)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c3hj1-0001Ax-J8
	for grub-devel@gnu.org; Mon, 07 Nov 2016 06:04:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c3hj0-0001DH-7h
	for grub-devel@gnu.org; Mon, 07 Nov 2016 06:04:27 -0500
Received: from mail-qk0-x243.google.com ([2607:f8b0:400d:c09::243]:36346)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c3hj0-0001DC-3c
	for grub-devel@gnu.org; Mon, 07 Nov 2016 06:04:26 -0500
Received: by mail-qk0-x243.google.com with SMTP id h201so10577986qke.3
	for <grub-devel@gnu.org>; Mon, 07 Nov 2016 03:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=meoSdHqvCqKdm/whSFE5salY/rI4DQ9xRwnwGleimwU=;
	b=gQP+ztp9XZ/6utLoBKjgFlhrl5d8GbbioEUdPqcs+NxeIMQUV69rIYKF9aeDWPoVx0
	Uy5i9vPmyVYiMiw4kRQTnC8PpgXYEBvpgMNSYE3GwJCAgtgPuvVIP408z/OKmg6rs9H/
	4aeewVQ0WkTVAT1l9SpAU7Kiio8K55G0O5ucaV8gF6TXpe9aLEb3slRpxJXEGBLmXWpj
	iOO9cPf/KGNLELsBNmBy5Mp2NkJq+rjafdm6wMKpiYqa9mbDsgeEF4fOmnyyXTrAUl86
	lsyv596h0TH3XqacJsyEUSwMs2nNd5MWfHnlt84uNJK0Qsj9wPOyMeuqgcyddkKJwEu7
	//lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=meoSdHqvCqKdm/whSFE5salY/rI4DQ9xRwnwGleimwU=;
	b=KJ2DiJdZNlq6jTbjgA6lZqCTZYwJNGf7RdHtmjkoB2gwzG7YwNpqO4jMTTna9EhUnZ
	JvhJenDshZdJRO045Blj03IUa4LT+oDJg458dP1DotTt0++IPrMrmL+gMRQQDwmVS9Uu
	0Un1VNrJOt39EoGClM5UcHbcHBkmjfNxiMpk6KjRRSIIUajfdXM4a81HhwyJS+avxRyn
	1wQx//SHqU5wbd6UAL3+FID+2r7XvTf2I5/NJnYrnGoOKsNv6v7PUkyMWnuwhqazrIpB
	CkeWCH1Hc20dqC3Jm+veOxtNQXD51+M/LbV5gWcXGy03b65zHuoI8cCiltLTIJP0EAnE
	QoQQ==
X-Gm-Message-State: ABUngvcJXt/6w8wJhQ6E2HovDN8ggLPYq9a5Dn9PXGjvQPr5nH5ZyRACJ2LDDaKtOjyTJhYCQ1XyK0XG9z87AA==
X-Received: by 10.55.149.134 with SMTP id x128mr5431767qkd.263.1478516665077; 
	Mon, 07 Nov 2016 03:04:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.46.216 with HTTP; Mon, 7 Nov 2016 03:04:24 -0800 (PST)
In-Reply-To: <150130c6-5eb9-66cc-462c-5b253fb63700@fatooh.org>
References: <43313b6e-80c2-fafb-286b-47db8b180f6a@fatooh.org>
	<08fec14a-a356-04c9-b135-80da3005efc3@gmail.com>
	<3abef268-adaf-f324-94aa-6f97f7517ec0@fatooh.org>
	<603e109a-e60a-0d2c-c246-4adaa022caef@gmail.com>
	<150130c6-5eb9-66cc-462c-5b253fb63700@fatooh.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 7 Nov 2016 14:04:24 +0300
Message-ID: <CAA91j0UzZ+kHpxzgJ5viqBYo3b-t8J=SJQye2MN=GXMqrKG3sQ@mail.gmail.com>
Subject: Re: [PATCH] fix detection of non-LUKS CRYPT
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Nov 2016 11:04:28 -0000

On Mon, Nov 7, 2016 at 9:48 AM, Corey Hickey <bugfood-ml@fatooh.org> wrote:
> On 2016-11-06 02:01, Andrei Borzenkov wrote:
>>
>> 06.11.2016 10:09, Corey Hickey =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>
>>> On 2016-11-05 05:31, Andrei Borzenkov wrote:
>>>>>
>>>>> diff --git a/grub-core/osdep/devmapper/getroot.c
>>>>> b/grub-core/osdep/devmapper/getroot.c
>>>>> index 72e5582..a13a39c 100644
>>>>> --- a/grub-core/osdep/devmapper/getroot.c
>>>>> +++ b/grub-core/osdep/devmapper/getroot.c
>>>>> @@ -143,7 +143,7 @@ grub_util_get_dm_abstraction (const char *os_dev)
>>>>>        grub_free (uuid);
>>>>>        return GRUB_DEV_ABSTRACTION_LVM;
>>>>>      }
>>>>> -  if (strncmp (uuid, "CRYPT-LUKS1-", 4) =3D=3D 0)
>>>>> +  if (strncmp (uuid, "CRYPT-LUKS1-", 12) =3D=3D 0
>>>>
>>>>
>>>> Committed, thanks! We really need some wrapper around (strncmp (foo,
>>>> "bar", sizeof ("bar") - 1), but for now it is OK as bug fix.
>>>
>>>
>>> Excellent, you're welcome. That seemed like the most simple fix.
>>>
>>> I took a stab at adding such a wrapper, but there are a ton of files
>>> that could use it which I won't have a chance at being able to test. I
>>> can send in an untested patch if you want...
>>>
>>
>> Large scale replacement will have to wait until release, but we sure can
>> discuss (and add) macro itself. I'm leaning towards simple
>>
>> #define GRUB_IS_PREFIX(string,prefix) (strncmp((string), #prefix, sizeof
>> (#prefix) - 1) =3D=3D 0)
>>
>> Any other idea how to make it constant-safe?
>
>
> I have to admit at this point that I never really got good at C, and most=
 of
> that was years ago. If I understand correctly, though, the stringificatio=
n
> in your example macro makes "foo" into "\"foo\"", before sizeof() which
> would not be suitable.
>
> My initial idea matched your earlier example:
>
> #define STARTS_WITH(s1, s2) (strncmp((s1), (s2), sizeof(s2) - 1) =3D=3D 0=
)
>
> Am I failing to see a use case where that breaks?
>

char *prefix =3D "CRYPT-LUKS1-";
sizeof (prefix) =3D=3D 4 or 8 depending on platform. Not 13 in any case.

> The one bad thing I can see is that it can fail poorly if somebody revers=
es
> the arguments by mistake. In that case, sizeof(s2) returns the pointer si=
ze
> rather than the length of the string literal. I don't know how to enforce
> that a macro argument be a string literal. An alternate idea is:
>
> #define STARTS_WITH(s1, s2) (strncmp((s1), (s2), strlen(s2)) =3D=3D 0)
>

This adds additional overhead of function call instead of constant
expression; unless we are sure gcc/clang are smart enough to reduce it
for constant arguments.

> That should work with arguments in either order (though of course s2 is
> expected to be smaller). I don't know of a drawback other than strlen
> presumably being a bit slower, but I didn't get the impression any of the
> code in question was performance-sensitive.
>

For user space it probably does not matter much; but for boot time
code it also increases code size and better be avoided.

Even for user space it is called often so if we can reduce overhead,
let's do it.

> -Corey
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

