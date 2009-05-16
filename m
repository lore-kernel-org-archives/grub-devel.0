Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5Ilb-000885-Pm
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 08:13:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5IlZ-00085O-DA
	for grub-devel@gnu.org; Sat, 16 May 2009 08:13:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5IlU-00081W-2k
	for grub-devel@gnu.org; Sat, 16 May 2009 08:13:24 -0400
Received: from [199.232.76.173] (port=47399 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5IlT-00081T-Tn
	for grub-devel@gnu.org; Sat, 16 May 2009 08:13:19 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:55007)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M5IlT-00052w-GX
	for grub-devel@gnu.org; Sat, 16 May 2009 08:13:19 -0400
Received: by ti-out-0910.google.com with SMTP id b6so240398tic.10
	for <grub-devel@gnu.org>; Sat, 16 May 2009 05:13:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hwS/4i1YIAy+tOIpTeMePt6kATPh4RZ6ZkJnUdOF7WE=;
	b=vdkTJ4+tTMZNQK2Z5i5fWFMYjN2j4SVgLR4tSMaUFSrRjFe9YZ9H5FLlachSt7xLf/
	JWnXGK9FbL9g4xF+XRSw3OsWXf+6UK/nUarF6HHixqcO1e1q0LSnx58ePHgohbzFU1V7
	xfK3bVzM8dBm3/AF0C6FiqlNQMPk5vDZfZQaU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BQMCxpTbWx+5JxyuJst8FW1VfIP8iW6I0OliDwQbLenoZkdSTq/eYSsbElxkocIWYM
	WLi8C4FoBVpHtqaZlYOgZR0DIOBmafcdmJaCwiRba0IWgftb/MuTTkZkgvX2j3Jktvbv
	oNFc6HkleNPj1BYcrOIEd3Y2MbeCgAXXO8Pw0=
MIME-Version: 1.0
Received: by 10.110.69.5 with SMTP id r5mr306860tia.19.1242475997503; Sat, 16 
	May 2009 05:13:17 -0700 (PDT)
In-Reply-To: <ca0f59980905022135p533698bfke8e641c78ace08e0@mail.gmail.com>
References: <ca0f59980904110950j463dca0cjce0211910bb14c0a@mail.gmail.com>
	<49E8667F.3010200@gmail.com>
	<ca0f59980905022135p533698bfke8e641c78ace08e0@mail.gmail.com>
Date: Sat, 16 May 2009 20:13:17 +0800
Message-ID: <ca0f59980905160513u5b4f28a4r786bd9cc9da91029@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split 3: boot script support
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
X-List-Received-Date: Sat, 16 May 2009 12:13:25 -0000

Hi,

Committed.

On Sun, May 3, 2009 at 12:35 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> Since the script split patch has been committed, this one should be
> quite trivial. I'd commit it in a few days if there is no objection.
>
> On Fri, Apr 17, 2009 at 7:22 PM, phcoder <phcoder@gmail.com> wrote:
>> Hello, I find this useful. It permits e.g. to have root by uuid.
>>
>>>/* Not an ELF module, skip. =A0*/
>> This comment is out of sync
>>
>> Bean wrote:
>>>
>>> Hi,
>>>
>>> This patch allows grub-mkimage to embed a boot script in core.img,
>>> which would be executed by the rescue parser before switching to
>>> normal mode.
>>>
>>>
>>>
>>> -----------------------------------------------------------------------=
-
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> --
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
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
> Bean
>



--=20
Bean


