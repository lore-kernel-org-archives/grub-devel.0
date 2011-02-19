Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PqiQ6-0004QN-Mh
	for mharc-grub-devel@gnu.org; Sat, 19 Feb 2011 03:44:02 -0500
Received: from [140.186.70.92] (port=40405 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PqiQ4-0004Q3-KY
	for grub-devel@gnu.org; Sat, 19 Feb 2011 03:44:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1PqiQ3-0000XC-EZ
	for grub-devel@gnu.org; Sat, 19 Feb 2011 03:44:00 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:58469)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1PqiQ3-0000X1-Ay
	for grub-devel@gnu.org; Sat, 19 Feb 2011 03:43:59 -0500
Received: by iwl42 with SMTP id 42so1129417iwl.0
	for <grub-devel@gnu.org>; Sat, 19 Feb 2011 00:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type:content-transfer-encoding;
	bh=4WJyk3Mthn+AvlytIeVng2miqdNaKIc5DYjlkAF70Z4=;
	b=kL59Yp1WNY3ps+uzFVlpIyYN7dFP4QQ5dTlEPzZNxl0BizwKCwCYDNhMWUgRcHE4w5
	85LLfh2+3g1Rx4JSodGOLaJ/UyrCTjtAfZwriiKc+ZU+ndGBypuAOqKJuGlFH0yvl4TY
	RUqoAwfo6x1uC0DfCoXVvb4o/mh5guYnjqMh4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	b=h4kPPAo6QqErBde4zLClBQoyHp6jHylqpm82wC6NqX8iOGYn/Gzxd16lyS4FDNv0ho
	EkLoQkvzLZPCfUwcPJVriNZ/DAA7pPF0T4ZniySPllAiWRT0MGIzv6HmIpz561vApH5D
	PlDtzo1EM91tbOT+RmOo8JbFBMPKSduAO6tzw=
Received: by 10.42.213.201 with SMTP id gx9mr2095674icb.163.1298105038041;
	Sat, 19 Feb 2011 00:43:58 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.167.5 with HTTP; Sat, 19 Feb 2011 00:43:38 -0800 (PST)
In-Reply-To: <4C87AB1A.9060208@gmail.com>
References: <AANLkTik2U7FRO=+Wy9R9PFakOdeNG7Xftoor=gxXPGPe@mail.gmail.com>
	<4C87AB1A.9060208@gmail.com>
From: Fam Cook <famcool@gmail.com>
Date: Sat, 19 Feb 2011 16:43:38 +0800
Message-ID: <AANLkTik3KwOhCsJxvbmtO822-giyR5bnXxamiBZHQBEJ@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Cc: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>, Arun Thomas <arun@minix3.org>,
	Erik van der Kouwe <vdkouwe@cs.vu.nl>
Subject: Re: [PATCH] MINIX file system version 3 support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 19 Feb 2011 08:44:01 -0000

As I've done the assignment of contributor copyright with FSF, I'd
like to send this patch here once more, as introduced in quoting, it's
for MINIX3 FS support. Already updated based on the latest trunk code,
please check and notify me if more adjust needed.

2010/9/8 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 07/28/2010 05:25 AM, Fam Zheng wrote:
>> Hi,
>>
>> To support MINIX file system version 3, this patch adds a new module
>> named 'minix3'. It reuses most of the code in minix.mod, and handles
>> the latest MINIX file system version 3.
>>
>> The requested assignment information has also been sent to
>> assign@gnu.org <mailto:assign@gnu.org>.
>>
> Please, ensure that patches have correct mime type. It's annoying to
> have to save them separately just to view.
> =C2=A0 struct grub_minix_inode inode;
> =C2=A0 struct grub_minix2_inode inode2;
> +#ifdef GRUB_MOD_MINIX3
> inode and inode2 shouldn't be present in minix3 structure.
>
> +static unsigned int blocksize;
> +
> All FS info must be in _data structure. Otherwise 2 simultaneously
> mounted filesystems will conflict.
> +#ifdef GRUB_MOD_MINIX3
> + =C2=A0first_dbl_indir=3Dindir_capacity+7;
> + =C2=A0if (blk < first_dbl_indir)
> + =C2=A0 =C2=A0{
> + =C2=A0 =C2=A0 =C2=A0blk -=3D 7;
> + =C2=A0 =C2=A0 =C2=A0indir =3D grub_get_indir (GRUB_MINIX_INODE_INDIR_ZO=
NE (data), blk);
> + =C2=A0 =C2=A0 =C2=A0return indir;
> + =C2=A0 =C2=A0}
> +#else
> Where does 7 come from? It must be macroified.
>
> + =C2=A0if(ino=3D=3D0) return GRUB_ERR_BAD_ARGUMENT;
> must be 2 lines and return should be return grub_error (GRUB_ERR_BAD_FS,
> "incorrect inode");
> +#define GRUB_MOD_MINIX3
> +#include "minix.c"
> It should be MODE_MINIX3
> I'm now splitting minix.mod into minix.mod nd minix2.mod, once I'm
> finished please adjust your patch
> --
>> Best Regards!
>> Fam Zheng
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--
Best regards!
Fam Zheng

