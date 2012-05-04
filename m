Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SQCZE-0004La-MX
	for mharc-grub-devel@gnu.org; Fri, 04 May 2012 03:04:40 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40299)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SQCZ9-0004Hz-Na
	for grub-devel@gnu.org; Fri, 04 May 2012 03:04:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SQCZ7-0004I1-TL
	for grub-devel@gnu.org; Fri, 04 May 2012 03:04:35 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:54391)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SQCZ7-0004Fx-Lr
	for grub-devel@gnu.org; Fri, 04 May 2012 03:04:33 -0400
Received: by qcsd16 with SMTP id d16so1988112qcs.0
	for <grub-devel@gnu.org>; Fri, 04 May 2012 00:04:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=5CDOda5RgWvd34MiGaxj7QqBfunBRUs1VJ2YoniTbm4=;
	b=mkMMK1VlCUe2SzuAad5Yrg9+ZKWKVgLyWJodewH1r7wCFagmKSxpavOcseB78VSAml
	9iFE90KD8ayhoS7CoYKlzpIRT8Re7prB1MUfzXh5tbsB0KGCORVgG92QlWyoKO++OYs+
	vOpp2hnNvC8+f7vGbEKISHnhnYAeEQaNBP8NNOf56JeJ0QUShZJTuQul2vx/Svonum7R
	Nh46ePbmvR4jRPDZukrchUA89QlJgqUhTpLB1vyzuxJgJwIKhGjw1Uxxt+Dhn2w4Fpqm
	+om5odmgVU9HgKsugDjtvp7cq7Pu1dyFB3curDJgm0SgnTAcHx34J00vUkWvjIYSze/x
	P02A==
MIME-Version: 1.0
Received: by 10.224.26.199 with SMTP id f7mr2084964qac.32.1336115071997; Fri,
	04 May 2012 00:04:31 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Fri, 4 May 2012 00:04:31 -0700 (PDT)
In-Reply-To: <4FA37235.8030608@gmail.com>
References: <CAF-6-Q2zqwK2LsNwm6CQJAHVTRh1ELRbcAfeXQy9BgKv1jN1zA@mail.gmail.com>
	<4FA2DC5E.4050708@gmail.com>
	<CAF-6-Q23FGovqgnPDp7tnwZq+nX_X8MkVbndzOo0yA1UJ7wFmQ@mail.gmail.com>
	<4FA2E198.6060900@gmail.com>
	<CAF-6-Q3Xa9B-rXxi0H-FeSE80toDHWOw8n6oRh0v3L2_mXEwmw@mail.gmail.com>
	<4FA37235.8030608@gmail.com>
Date: Fri, 4 May 2012 15:04:31 +0800
Message-ID: <CAF-6-Q0CEcZTsdfYNP2kHWNLDvh+NoYKV129BAh1Qf_G365=Bg@mail.gmail.com>
Subject: Re: [PATCH] network mega patch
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
X-List-Received-Date: Fri, 04 May 2012 07:04:37 -0000

On Fri, May 4, 2012 at 2:07 PM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 04.05.2012 05:43, Bean wrote:
>> On Fri, May 4, 2012 at 3:50 AM, Vladimir '=F6-coder/phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>> On 03.05.2012 21:40, Bean wrote:
>>>> + =A0if (rsm->asm_netbuff)
>>>> + =A0 =A0grub_netbuff_free (rsm->asm_netbuff);
>>> =A0Could you make grub_netbuff_free skip on NULL and so simplify it her=
e?
>> Hi,
>>
>> I think this is one of the few place where netbuff can be NULL (it
>> usually return error when grub_netbuff_alloc return NULL), since
>> grub_netbuff_free is called a lot, it might have a little performance
>> impact when we do the check in grub_netbuff_free.
> It's not called that much that this additional check would be a
> performance hit. But it decreases the probability of similar bugs to
> essentially zero.

Hi,

Ok, no problem, pls make the change and commit it for me.

>>> When you've done this you can commit bug.diff.
>>> Thank you
>>>
>>> --
>>> Regards
>>> Vladimir '=F6-coder/phcoder' Serbinenko
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Best wishes
Bean

