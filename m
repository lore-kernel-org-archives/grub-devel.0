Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3sww-0006Zw-VW
	for mharc-grub-devel@gnu.org; Tue, 12 May 2009 10:27:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3swu-0006Zq-MU
	for grub-devel@gnu.org; Tue, 12 May 2009 10:27:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3swp-0006Zd-2P
	for grub-devel@gnu.org; Tue, 12 May 2009 10:27:15 -0400
Received: from [199.232.76.173] (port=50647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3swo-0006Za-Vg
	for grub-devel@gnu.org; Tue, 12 May 2009 10:27:10 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:36631)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M3swo-0002H6-GD
	for grub-devel@gnu.org; Tue, 12 May 2009 10:27:10 -0400
Received: by ti-out-0910.google.com with SMTP id b6so716tic.10
	for <grub-devel@gnu.org>; Tue, 12 May 2009 07:27:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=TuvSZsX6bVdR/oxFqFKUSGV7heogWOFrhvDCssy808E=;
	b=kbsFobR6HHfD6dpwzj2g2Ev2z5aYB2tEsN7AKqOK9lfmsHvFvXjpKJyK64zyNOdTrC
	P/kw31+FVpAUE3yITY2Y4RNrRfZt3JyTC1ueN7OQDX4cp8HtrDIbs2SWq9CoxwByaBwc
	tIwc0WWZZaZpGFmyCAEPenC6EAtwgK582zzOs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lz0ZR16OPtD/nuWoajA1RM6LgtHy2+zTp4SSlS13L/WMzZ+ENmq5EgdNIENkyxgsh3
	3nS+nu+v4uNHx+BpXSX4Pczx+y7eskNjKl4aazAuh7Anva3yve7hdtX7faJx9Vv4cN29
	m/jkbzwLXMrcHSHSZd3AANOqmS9E9iRKP03WQ=
MIME-Version: 1.0
Received: by 10.110.52.1 with SMTP id z1mr565451tiz.54.1242138427452; Tue, 12 
	May 2009 07:27:07 -0700 (PDT)
In-Reply-To: <acc911d90905120448x1ff67deft94e0c0101c77c27a@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
	<d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
	<48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
	<48f46e890905112218yf926cbexa2b4b89ef9d44fc1@mail.gmail.com>
	<acc911d90905120448x1ff67deft94e0c0101c77c27a@mail.gmail.com>
Date: Tue, 12 May 2009 22:27:07 +0800
Message-ID: <ca0f59980905120727m3d03690ci635aa11cbb9a7c6@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Tue, 12 May 2009 14:27:16 -0000

Hi,

Have you tried sh.mod and normal.mod ?

On Tue, May 12, 2009 at 7:48 PM, step21 <flo@terrorpop.de> wrote:
> it gets started now, but then goes to rescue mode. Possibly I just
> forgot to pass some module to grub-mkimage, but don't know which,
> cause in addition to configfile I also tried with almost all modules,
> but still only rescue mode. any ideas?
>
> On Tue, May 12, 2009 at 7:18 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
>> Also good for cross compile=A0 --target=3Di386, running grub32.efi on
>> MacBook2,1.
>>
>> On Tue, May 12, 2009 at 1:23 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>>
>>> All good now, with the addition of grub-mkimage.c prefix workaround and
>>> apple2.diff. (grub2 rev2202)
>>> (x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).
>>>
>>>
>> --
>> Cros (pxw)
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


