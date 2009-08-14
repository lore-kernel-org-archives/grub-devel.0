Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MboiR-0004Nq-Bc
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 00:48:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MboiO-0004MG-Sp
	for grub-devel@gnu.org; Fri, 14 Aug 2009 00:48:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MboiJ-0004IV-Op
	for grub-devel@gnu.org; Fri, 14 Aug 2009 00:48:32 -0400
Received: from [199.232.76.173] (port=52954 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MboiJ-0004IG-Jm
	for grub-devel@gnu.org; Fri, 14 Aug 2009 00:48:27 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:34170)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MboiJ-0003k4-87
	for grub-devel@gnu.org; Fri, 14 Aug 2009 00:48:27 -0400
Received: by pzk35 with SMTP id 35so980633pzk.24
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 21:48:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Y45eUIEQvJxueOYQpDrJ1c4eIXi7jb5MalFzoQSKLBE=;
	b=fOegcrkKes+dz041wkuoyyTS7Ic+oxe9hN8qKgm/qUsLld+sWtKwaEtd9/MkZoq8Iv
	Mz544sWHcBDOgKKIxA22VlOiK3k4iFNJG4RU4a3J23/H2OeIBDzFGmjw70Mj58D2l1Ts
	ACDhY9FiGk+moNeW7mv15cMww63T9/BWorXyo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Q2HDCJH678lN/0bgoYzKk7sxZdawS+hYG5BdqtZ5AfSwr6GNT1Ta2gmLqneyi9mUGk
	et2FW+8FFNaVaTaaP1rjLgwd1pVF7oFq194HeBfOxoLuL8TgKGmEi5CnNk4LRWmyP1Dn
	uaXphca2lF93+Fd5b24qvnuygn7wzEmbaDCrw=
MIME-Version: 1.0
Received: by 10.114.164.17 with SMTP id m17mr1578084wae.3.1250225305544; Thu, 
	13 Aug 2009 21:48:25 -0700 (PDT)
In-Reply-To: <20090813205407.GN22130@thorin>
References: <20090812231214.2f6ecac3@shiva.selfip.org>
	<d7ead6de0908121312u602c1e13i95551ed63054667d@mail.gmail.com>
	<5277f7fa0908130230w3e307b85q7f4c4d1605a60af5@mail.gmail.com>
	<20090813205407.GN22130@thorin>
Date: Fri, 14 Aug 2009 10:18:25 +0530
Message-ID: <5277f7fa0908132148m33c1f826ka89dcfb69e2e2eae@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Is it possible to boot Syslinux com32 module from grub2 ?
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
X-List-Received-Date: Fri, 14 Aug 2009 04:48:33 -0000

On Fri, Aug 14, 2009 at 2:24 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Thu, Aug 13, 2009 at 03:00:51PM +0530, J.Bakshi wrote:
>>
>> Rather than porting, I like to boot it from grub but it is a syslinux
>> module and I don't know if it works at all. Can I use the chainloader
>> to boot syslinux and let it do the rest of the thing ?
>
> Why don't you port it to Multiboot instead? =A0Multiboot is very simple t=
o
> generate, since it doesn't impose any object format (generally, ELF is
> used).
>
> Check docs/kernel.c in GRUB Legacy for an example.
>

Hello Robert,

Today I got a response from hdt developers. They mentioned that hdt
needs some syslinux internal hence it will not function without
syslinux. If multiboot approach can solve this I'll look into it
definately.

Thanks


