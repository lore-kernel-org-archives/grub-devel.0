Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c3djt-0000tp-Qt
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2016 01:49:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bugfood-ml@fatooh.org>) id 1c3djr-0000sc-EY
	for grub-devel@gnu.org; Mon, 07 Nov 2016 01:49:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bugfood-ml@fatooh.org>) id 1c3djo-00042b-BF
	for grub-devel@gnu.org; Mon, 07 Nov 2016 01:49:03 -0500
Received: from juniper.fatooh.org ([173.255.221.30]:43346)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <bugfood-ml@fatooh.org>)
	id 1c3djn-00040Q-UC
	for grub-devel@gnu.org; Mon, 07 Nov 2016 01:49:00 -0500
Received: from juniper.fatooh.org (juniper.fatooh.org [127.0.0.1])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by juniper.fatooh.org (Postfix) with ESMTPS id 8122B414CE
	for <grub-devel@gnu.org>; Sun,  6 Nov 2016 22:48:57 -0800 (PST)
Received: from juniper.fatooh.org (juniper.fatooh.org [127.0.0.1])
	by juniper.fatooh.org (Postfix) with ESMTP id 6182D418E4
	for <grub-devel@gnu.org>; Sun,  6 Nov 2016 22:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=simple; d=fatooh.org; h=subject:to
	:references:from:message-id:date:mime-version:in-reply-to
	:content-type:content-transfer-encoding; s=dkim; bh=3YU5d9C8j1xU
	xVZjlaFuNpOLceA=; b=Rfo8REgFGxbkPIL8Ml3PIyKFCPRg2I8oeren5m2bWd8H
	urixNgaYXHTNDSpy424D03mjm0EFbQpDd1zrUaDX2YblF6k4czfMbvMVSzCldLKw
	AJQDtCxr4R+atHBfEDadXOMApX1eP0CqgCOpTf/RFYlqQLRsiEhewH3hxfzUO8w=
DomainKey-Signature: a=rsa-sha1; c=simple; d=fatooh.org; h=subject:to
	:references:from:message-id:date:mime-version:in-reply-to
	:content-type:content-transfer-encoding; q=dns; s=dkim; b=CEYoxg
	Vp7+z7ezBKn1TkVvP1eTt2SrLhfpAZ+H1u0OtQN3w8TWq7c9/LCjM3Yog3tlMAC6
	AEYtjxveXa8RbPxRn63EztqeWQxsDbAaPcFJUOb0Lp9UWcKwvRwRQl6XTdAqPQwk
	WIIDTzd5Vn3KAtJ+3xdumvP420w7Pz7OnxLlA=
Received: from [198.18.0.3] (173-164-227-83-SFBA.hfc.comcastbusiness.net
	[173.164.227.83])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by juniper.fatooh.org (Postfix) with ESMTPSA id 4A452414CE
	for <grub-devel@gnu.org>; Sun,  6 Nov 2016 22:48:57 -0800 (PST)
Subject: Re: [PATCH] fix detection of non-LUKS CRYPT
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <43313b6e-80c2-fafb-286b-47db8b180f6a@fatooh.org>
	<08fec14a-a356-04c9-b135-80da3005efc3@gmail.com>
	<3abef268-adaf-f324-94aa-6f97f7517ec0@fatooh.org>
	<603e109a-e60a-0d2c-c246-4adaa022caef@gmail.com>
From: Corey Hickey <bugfood-ml@fatooh.org>
Message-ID: <150130c6-5eb9-66cc-462c-5b253fb63700@fatooh.org>
Date: Sun, 6 Nov 2016 22:48:56 -0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Icedove/45.4.0
MIME-Version: 1.0
In-Reply-To: <603e109a-e60a-0d2c-c246-4adaa022caef@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 173.255.221.30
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
X-List-Received-Date: Mon, 07 Nov 2016 06:49:04 -0000

On 2016-11-06 02:01, Andrei Borzenkov wrote:
> 06.11.2016 10:09, Corey Hickey =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> On 2016-11-05 05:31, Andrei Borzenkov wrote:
>>>> diff --git a/grub-core/osdep/devmapper/getroot.c
>>>> b/grub-core/osdep/devmapper/getroot.c
>>>> index 72e5582..a13a39c 100644
>>>> --- a/grub-core/osdep/devmapper/getroot.c
>>>> +++ b/grub-core/osdep/devmapper/getroot.c
>>>> @@ -143,7 +143,7 @@ grub_util_get_dm_abstraction (const char *os_dev=
)
>>>>        grub_free (uuid);
>>>>        return GRUB_DEV_ABSTRACTION_LVM;
>>>>      }
>>>> -  if (strncmp (uuid, "CRYPT-LUKS1-", 4) =3D=3D 0)
>>>> +  if (strncmp (uuid, "CRYPT-LUKS1-", 12) =3D=3D 0
>>>
>>> Committed, thanks! We really need some wrapper around (strncmp (foo,
>>> "bar", sizeof ("bar") - 1), but for now it is OK as bug fix.
>>
>> Excellent, you're welcome. That seemed like the most simple fix.
>>
>> I took a stab at adding such a wrapper, but there are a ton of files
>> that could use it which I won't have a chance at being able to test. I
>> can send in an untested patch if you want...
>>
>
> Large scale replacement will have to wait until release, but we sure ca=
n
> discuss (and add) macro itself. I'm leaning towards simple
>
> #define GRUB_IS_PREFIX(string,prefix) (strncmp((string), #prefix, sizeo=
f
> (#prefix) - 1) =3D=3D 0)
>
> Any other idea how to make it constant-safe?

I have to admit at this point that I never really got good at C, and=20
most of that was years ago. If I understand correctly, though, the=20
stringification in your example macro makes "foo" into "\"foo\"", before=20
sizeof() which would not be suitable.

My initial idea matched your earlier example:

#define STARTS_WITH(s1, s2) (strncmp((s1), (s2), sizeof(s2) - 1) =3D=3D 0=
)

Am I failing to see a use case where that breaks?

The one bad thing I can see is that it can fail poorly if somebody=20
reverses the arguments by mistake. In that case, sizeof(s2) returns the=20
pointer size rather than the length of the string literal. I don't know=20
how to enforce that a macro argument be a string literal. An alternate=20
idea is:

#define STARTS_WITH(s1, s2) (strncmp((s1), (s2), strlen(s2)) =3D=3D 0)

That should work with arguments in either order (though of course s2 is=20
expected to be smaller). I don't know of a drawback other than strlen=20
presumably being a bit slower, but I didn't get the impression any of=20
the code in question was performance-sensitive.

-Corey

