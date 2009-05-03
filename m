Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0VWH-00057W-Ul
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 02:49:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0VWG-00057F-Ls
	for grub-devel@gnu.org; Sun, 03 May 2009 02:49:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0VWA-00056Y-Va
	for grub-devel@gnu.org; Sun, 03 May 2009 02:49:47 -0400
Received: from [199.232.76.173] (port=41146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0VWA-00056V-TI
	for grub-devel@gnu.org; Sun, 03 May 2009 02:49:42 -0400
Received: from mx20.gnu.org ([199.232.41.8]:6033)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1M0VWA-00029C-Bh
	for grub-devel@gnu.org; Sun, 03 May 2009 02:49:42 -0400
Received: from ti-out-0910.google.com ([209.85.142.191])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0VW9-000178-Jz
	for grub-devel@gnu.org; Sun, 03 May 2009 02:49:41 -0400
Received: by ti-out-0910.google.com with SMTP id b6so345187tic.10
	for <grub-devel@gnu.org>; Sat, 02 May 2009 23:49:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=iFDldBYTNMfmtS21YMRu4SlIF4JaT6lCskcmK4fAZh8=;
	b=mAwBxs6W4rcrJGofOF0crIgtUmN2BbmeR75O9WNCRBNIBVVb6aRegAs0L5F92x0SqB
	a+Xf54Ikj1Mp4NEIJgPk+DPEJ025nBae5YnJ69+Fb142LN6a0dq0ZHUCnqaQeLfCC+JH
	fLLLo0POIIwgd0XVjIKok5Mob9cGs8Ab/fXtU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=k2zIasBKwvk1zJAgQidC+ynZum5CSEinDcIHBo9rUfjINYXcmgjvVI+5/dGAo3U4tP
	WXESNyZ63/xyTfxGjdVVTAkAG1LfuBP7HVauS2N8PuGCOrc5kD++JSOcrgq8lApVCRq7
	d+Be/6Tz+7FK0GdWA24lhTCaHlmBuVzTyL+wI=
MIME-Version: 1.0
Received: by 10.110.42.17 with SMTP id p17mr327781tip.47.1241333378899; Sat, 
	02 May 2009 23:49:38 -0700 (PDT)
In-Reply-To: <20090427101003.182klb9t5w48wkko-cebfxv@webmail.spamcop.net>
References: <1240807939.4158.35.camel@ct>
	<ca0f59980904262315y7d443055tb5780ae8ede0998a@mail.gmail.com>
	<20090427101003.182klb9t5w48wkko-cebfxv@webmail.spamcop.net>
Date: Sun, 3 May 2009 14:49:38 +0800
Message-ID: <ca0f59980905022349g5a7c3128u8aa3eb6b212cab99@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Commands not executed in the else branch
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
X-List-Received-Date: Sun, 03 May 2009 06:49:48 -0000

Hi,

Committed.

On Mon, Apr 27, 2009 at 10:10 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> Hi,
>>
>> It's caused by the propagation of grub_errno value. This patch should fi=
x
>> it.
>>
>> diff --git a/normal/execute.c b/normal/execute.c
>> index 8bf6d17..aec4589 100644
>> --- a/normal/execute.c
>> +++ b/normal/execute.c
>> @@ -177,6 +177,7 @@ grub_script_execute_cmdif (struct grub_script_cmd
>> *cmd)
>> =A0 =A0 =A0read from the env variable `?'. =A0*/
>> =A0 grub_script_execute_cmd (cmdif->exec_to_evaluate);
>> =A0 result =3D grub_env_get ("?");
>> + =A0grub_errno =3D 0;
>>
>> =A0 /* Execute the `if' or the `else' part depending on the value of
>> =A0 =A0 =A0`?'. =A0*/
>
> Thanks, it's working fine!
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


