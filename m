Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0TQZ-0001ZJ-Py
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 00:35:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0TQW-0001Xp-Kl
	for grub-devel@gnu.org; Sun, 03 May 2009 00:35:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0TQR-0001Vi-Mq
	for grub-devel@gnu.org; Sun, 03 May 2009 00:35:44 -0400
Received: from [199.232.76.173] (port=35946 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0TQR-0001VZ-C6
	for grub-devel@gnu.org; Sun, 03 May 2009 00:35:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:23390)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0TQQ-00089l-Ro
	for grub-devel@gnu.org; Sun, 03 May 2009 00:35:39 -0400
Received: by ti-out-0910.google.com with SMTP id b6so337640tic.10
	for <grub-devel@gnu.org>; Sat, 02 May 2009 21:35:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hstDlkcwo0li/WjjwczOBYhbC+2xwhBMrpFvwp7ZdrA=;
	b=f3wpRX3N6IuYtAijyJ6hvQF+7SKT7lSwnnld4xHgKvWtS7dLf0JC37/3fEkTeu/iIB
	F/+LqX1yZCohzzFX9WOAxAqkgfdpkV+aAHrMdZS2EcDxGc1quVOGW/2FbcRdQWZ+8zY3
	1IyqsUR5IgAaR9hK6ci5XThmOSYM4Hulj4EzM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=POKc9Ak7dVrFIDWkbd7J8uFFEt+0X7yZckp0MB3LUga+buHVRruSqHHQK+g7flmCAv
	6Z2wVZuumhf68AZX7yH33b2gxz+E/2zAPcdbZtFE+zc3jR7Jw28kaiipGLcpNdslsHTt
	k33pFsXq073edJbbuM+yVSShkp3YbvFvGWGNs=
MIME-Version: 1.0
Received: by 10.110.16.9 with SMTP id 9mr336877tip.2.1241325337454; Sat, 02 
	May 2009 21:35:37 -0700 (PDT)
In-Reply-To: <49E8667F.3010200@gmail.com>
References: <ca0f59980904110950j463dca0cjce0211910bb14c0a@mail.gmail.com>
	<49E8667F.3010200@gmail.com>
Date: Sun, 3 May 2009 12:35:37 +0800
Message-ID: <ca0f59980905022135p533698bfke8e641c78ace08e0@mail.gmail.com>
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
X-List-Received-Date: Sun, 03 May 2009 04:35:45 -0000

Hi,

Since the script split patch has been committed, this one should be
quite trivial. I'd commit it in a few days if there is no objection.

On Fri, Apr 17, 2009 at 7:22 PM, phcoder <phcoder@gmail.com> wrote:
> Hello, I find this useful. It permits e.g. to have root by uuid.
>
>>/* Not an ELF module, skip. =A0*/
> This comment is out of sync
>
> Bean wrote:
>>
>> Hi,
>>
>> This patch allows grub-mkimage to embed a boot script in core.img,
>> which would be executed by the rescue parser before switching to
>> normal mode.
>>
>>
>>
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


