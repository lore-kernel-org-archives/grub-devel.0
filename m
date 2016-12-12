Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cGPUQ-0000gi-QZ
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2016 07:13:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43564)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cGPSL-0000T2-Qp
	for grub-devel@gnu.org; Mon, 12 Dec 2016 07:11:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cGPSH-0006dv-Nv
	for grub-devel@gnu.org; Mon, 12 Dec 2016 07:11:45 -0500
Received: from mail-qt0-f196.google.com ([209.85.216.196]:35527)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cGPSH-0006db-Jn
	for grub-devel@gnu.org; Mon, 12 Dec 2016 07:11:41 -0500
Received: by mail-qt0-f196.google.com with SMTP id m48so9445312qta.2
	for <grub-devel@gnu.org>; Mon, 12 Dec 2016 04:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=zmyOcbaRQsEDe5bBKNu+ZiwnP1AWWvw27lqAA6IlhV0=;
	b=Eg+Ba/zJWNi46a3bUlyocwV0BQ/b9T309Y7eqPqci+dItjZ7B8vLBkmPsFf11cz2uf
	T/hQJmq7iaTIohzW5gE7LLTfIjxB1EuRszwG1extunox4J3TeHfS76IPUvSfvvud0oBa
	MNSMejr9jyo8f1ARZr9C/dSb1LsRW7yolZFSzVzO7plzp3NLrYl8C9LSvF9z43YGhpUA
	3v4VN5LDiAYOuQlrhuXCCXyiuT35DD43ZaV+ims3q1hlAoPD7YOuZIE4UdhkaYG/WkXv
	hpULy27imvC17TMbNyE1KmD9JWNBPo/+ncnfTk0vDDyLjkh8qDzAj5ggtTfgfUp93rk1
	94VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=zmyOcbaRQsEDe5bBKNu+ZiwnP1AWWvw27lqAA6IlhV0=;
	b=PuAmvTp9/SylH5qmrn7uM9LcbiV6g78DJ5iEZceuj3pVs/OoH28kMGX4bBMB3yfv16
	VlTGOU+bAsLi0Wx6BOixHg1AJFSrF8QSJfOsrh0pgk7vVo3Eq2G/jY2Aq5dLWM92EZFa
	iijCfdM5wjU85FPWcaO4GgOEHR6V/La4l9gFYnjB3AboGB29YVNb6t9Gm1VH96VR7cz4
	8Wcw4l/AKx+ajHTheAkuoo7mlxbDS84/MrkjMDMYpGEeIR8mr/231mrxdu4d0C1ZzOYv
	/eV5HFM43d+NsqpzlkIphtevH0+dBRHOdHm+KQqJqlhW9+2C6H0lrX5A9QYrbdwq4Oa8
	cNBg==
X-Gm-Message-State: AKaTC01oiJiw4BDIdnFqpFuilRvBE932dkr4LTV+Is5Rgc6ZVHF+h7ExzsMUapJExSwlEg2yyWEmhZA450E/Mw==
X-Received: by 10.200.46.129 with SMTP id h1mr78564359qta.277.1481544641119;
	Mon, 12 Dec 2016 04:10:41 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Mon, 12 Dec 2016 04:10:40 -0800 (PST)
In-Reply-To: <584E7D26.7070002@oracle.com>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1480691405-15118-2-git-send-email-stanislav.kholmanskikh@oracle.com>
	<4bb922fb-7876-3cee-a6f9-a3410955f073@gmail.com>
	<584E7D26.7070002@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 12 Dec 2016 15:10:40 +0300
Message-ID: <CAA91j0UYBjHQkgf=m=c3hZL7Tg-uAAbzPyzNMUsyNx=YLxNHAw@mail.gmail.com>
Subject: Re: [PATCH V2 1/4] ofnet: add error check for grub_netbuff_reserve
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: vasily.isaenko@oracle.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.196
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
X-List-Received-Date: Mon, 12 Dec 2016 12:11:47 -0000

On Mon, Dec 12, 2016 at 1:34 PM, Stanislav Kholmanskikh
<stanislav.kholmanskikh@oracle.com> wrote:
>
>
> On 12/10/2016 09:08 PM, Andrei Borzenkov wrote:
>> 02.12.2016 18:10, Stanislav Kholmanskikh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.co=
m>
>>> ---
>>>  grub-core/net/drivers/ieee1275/ofnet.c |    6 +++++-
>>>  1 files changed, 5 insertions(+), 1 deletions(-)
>>>
>>> diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/dri=
vers/ieee1275/ofnet.c
>>> index 6bd3b92..8332d34 100644
>>> --- a/grub-core/net/drivers/ieee1275/ofnet.c
>>> +++ b/grub-core/net/drivers/ieee1275/ofnet.c
>>> @@ -90,7 +90,11 @@ get_card_packet (struct grub_net_card *dev)
>>>      return NULL;
>>>    /* Reserve 2 bytes so that 2 + 14/18 bytes of ethernet header is div=
isible
>>>       by 4. So that IP header is aligned on 4 bytes. */
>>> -  grub_netbuff_reserve (nb, 2);
>>> +  if (grub_netbuff_reserve (nb, 2))
>>> +    {
>>> +      grub_netbuff_free (nb);
>>> +      return NULL;
>>> +    }
>>>
>>>    start_time =3D grub_get_time_ms ();
>>>    do
>>>
>>
>> We already account for this reserve when we allocate netbuf. So this is
>> redundant. May be short comment before grub_netbuf_alloc to explain how
>> we get at final size.
>
> So your message is that since nb =3D grub_netbuff_alloc(some_len + 2)
> succeeds (i.e. returns a valid buffer), then following
> grub_netbuff_reserve(nb, 2) will never fail and needs no check for
> error. Right?
>

In this place - yes.

> Personally I don't like skipping such checks, but if you insist on
> removing the check, then, I think, all other drivers should be updated
> as well, because they all have the check.
>

The code is rather inconsistent, I agree, but this is not bug fix that
is required as part of your patch series, so any cleanup belongs
elsewhere.

