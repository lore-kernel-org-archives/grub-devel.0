Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0LEC-0004p2-Hq
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 15:50:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0LE9-0004mg-50
	for grub-devel@gnu.org; Sat, 02 May 2009 15:50:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0LE4-0004mG-J0
	for grub-devel@gnu.org; Sat, 02 May 2009 15:50:24 -0400
Received: from [199.232.76.173] (port=42954 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0LE4-0004mD-CN
	for grub-devel@gnu.org; Sat, 02 May 2009 15:50:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:65356)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0LE3-0003ZP-Gn
	for grub-devel@gnu.org; Sat, 02 May 2009 15:50:20 -0400
Received: by ti-out-0910.google.com with SMTP id b6so318449tic.10
	for <grub-devel@gnu.org>; Sat, 02 May 2009 12:50:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JiyZmTnvlnZtDa9BAJpBx6L4AeQWHt033P4GAxw6f54=;
	b=NNZYkGSrfqqOI1eSAGRDqF3CZosFdGgrfy/OHFBbtrb9OLXDDmM3oUlza0EbanHs4l
	2jyfovSa998YZOL9s+Yz9cEBQOZEhfTbbPklSGWJEo7+3g9Z6XJh8J/Djf/Y9mxxLWSo
	cloBPUDsDf38dc37XQiagASvhohNCLNwrgsB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xgCP6xFxj7yND9ZsXJPRIeAAKywS5I+s/hGjul+dNpNhZbHk3vIKS0jWAC7F+abH7N
	LRFZb9Kj6MAtfeRKyQ5ez/r9Qw2jBx7qCWuhOkQiJZD9KDHM6HKU9SNb7DxYoeID8oEl
	dD6hbcxRpuJl4YB1YhcqUj3U5JI3X7NmeApLM=
MIME-Version: 1.0
Received: by 10.110.39.20 with SMTP id m20mr313103tim.42.1241293814923; Sat, 
	02 May 2009 12:50:14 -0700 (PDT)
In-Reply-To: <d7ead6de0905011515y2aa5759y673a7bd79f7400b@mail.gmail.com>
References: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
	<d7ead6de0904260850k35090c26j611537be65c6bbf0@mail.gmail.com>
	<ca0f59980904262251h2927f314ydc9f323668146a13@mail.gmail.com>
	<d7ead6de0904271117v64170cb7va9a1ef71b18cb43e@mail.gmail.com>
	<d7ead6de0905011515y2aa5759y673a7bd79f7400b@mail.gmail.com>
Date: Sun, 3 May 2009 03:50:14 +0800
Message-ID: <ca0f59980905021250led0b0d8hf14583a9ec51cf1e@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #2: parser/reader separation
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
X-List-Received-Date: Sat, 02 May 2009 19:50:25 -0000

Hi,

Thanks for the review, commit it now.

On Sat, May 2, 2009 at 6:15 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Patch looks fine for me. I think you can commit it
> As for lua put the origin clearly and put the original copyright notice
> below grub's one. Tomorrow I'll do the same for freebsd64 patch and will
> merge it
>>>
>>> Oh, I think it is quite compact already, have you got any suggestion
>>> to reduce its size ?
>
> The only possibility I've seen is to move grub_parser_execute out of kern=
el.
> However I don't=A0 think it's practicable.
>>
>>>
>>> > Also it would be good to write the current parser in "grub>" prompt
>>> > (not
>>> > necessary for rescue prompt)
>>>
>>> Good point.
>>>
>>> --
>>> Bean
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean


