Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYe2B-000463-5V
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2009 06:47:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYe28-00044B-O0
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:47:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYe24-00041E-B0
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:47:48 -0400
Received: from [199.232.76.173] (port=59575 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYe24-00040v-1h
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:47:44 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:52942)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MYe23-00071J-JZ
	for grub-devel@gnu.org; Wed, 05 Aug 2009 06:47:43 -0400
Received: by bwz22 with SMTP id 22so4591736bwz.42
	for <grub-devel@gnu.org>; Wed, 05 Aug 2009 03:47:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zxaVTK+Uy12JwZWJmcgWlq1ip36+UIaRHXht/x648gg=;
	b=Q86yeu7phRFNls6D2oVk5qoJDcGLfdlsN2SCN1/zu7KYnFlJ8LhDNOuoioiFeJifKb
	BzhDE6MmgErR5oRZ+3OhaPu/NmxjfHJiJFdpfqwJf0GoppY0ViGJvdD7oO3f38GIfYVj
	qo378Jnn3pm4q8zqzLGwaIJz9TcEbTVthxp3I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=nJ8FU6Zqlb0Bbx4GGqOV7ZvWAz16RU4eqnQisgTF8z0dpFskLZejnUr7IOOQgN1kcv
	CXy78ZGbTjbeIG1ymkmmhQtm/etHb84RqTcWmTgheS+BIxMt/w4exB1aQcPQGXWzHy4j
	9pnc/aH+Eu+oP06kZhYNlrqCrFPStHtMwTrVw=
MIME-Version: 1.0
Received: by 10.204.58.9 with SMTP id e9mr785020bkh.23.1249469262370; Wed, 05 
	Aug 2009 03:47:42 -0700 (PDT)
In-Reply-To: <4A78C925.3010506@sun.com>
References: <4A78C925.3010506@sun.com>
Date: Wed, 5 Aug 2009 12:47:42 +0200
Message-ID: <d7ead6de0908050347y27c6912co2a64e75fb4bb91fb@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: VBE info request bit per Multiboot Specification 1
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
X-List-Received-Date: Wed, 05 Aug 2009 10:47:49 -0000

On Wed, Aug 5, 2009 at 1:49 AM, Jan Setje-Eilers<setje@sun.com> wrote:
> =A0<re-send after fixing subscription>
>
>> On Tue, Aug 04, 2009 at 01:37:19PM -0400, Francis Shim wrote:
>>>
>>> Hi,
>>>
>>> In the Multiboot specifications (version 1), there is a flag that
>>> the OS Image can set to request that the boot loader provide VBE
>>> information to the OS kernel upon boot up via the Multiboot
>>> Information structure. Legacy GRUB (GRUB1) deos not support this
>>> feature without a patch that is circulating around in OS
>>> development websites;
>>
>> Hi,
>>
>> It's not implemented. =A0But since you mention that a patched GRUB Legac=
y
>> supports it, I assume there are a number of OSes that
>> implement it.
>
> =A0FWIW, we've got a prototype VESA console for Solaris that uses that
> structure to avoid additional mode switches. In fact, was just looking
> into what this looked like in GRUB 2 when someone pointed this thread
> out to me.
>
This is nice. This has an additional benefit of working on EFI since
grub will fill the video info it's able to retrieve through EFI or its
own drivers. This implies that some non-essential field will stay
unset but I hope that OSes won't use it. I already have a bit of
experimental code for it but what I need is a small payload which will
draw something based on this info and more free time
> =A0If the structure is built up compatibly, things should just work.
>
>> Can you provide us with a test case? =A0This would make an
>> implementation of the GRUB side much easier.
>>
>> Btw, would you like to work on this? =A0It's not difficult, as we
>> already support something analogous in the Linux loader.
>
> =A0Unless there's another preferred interface (or someone beats us to it)=
.
> we'll likely end up filling in. Considering the VBE code that's already
> there this is fairly trivial.
>
> -jan
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


