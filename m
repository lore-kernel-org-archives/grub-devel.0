Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONOdR-0005cO-12
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 07:12:21 -0400
Received: from [140.186.70.92] (port=60388 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONOdP-0005bP-5D
	for grub-devel@gnu.org; Sat, 12 Jun 2010 07:12:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1ONOdO-00076P-Gl
	for grub-devel@gnu.org; Sat, 12 Jun 2010 07:12:19 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:46442)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1ONOdO-00076E-DY
	for grub-devel@gnu.org; Sat, 12 Jun 2010 07:12:18 -0400
Received: by vws8 with SMTP id 8so2654008vws.0
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 04:12:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9Mf8AbYrBKStKaht/38wCG4DZR7ZbKz8bgyzpqPe+6w=;
	b=G1eNLzykfldBpUr3HpKQGJ+V8TEYSMwWPd2Shmcf+iEnKvRymTGdQszEifDI2YF5Nx
	x6i9i139od4GMEsVX/9YnnA2T/RpCirGZgN96QVQ+vCo6yLu3Hmv/xS28V6xTnTsmqph
	oFh6+c2cylp6znTF/f7g1jtNfxF4yK419MDUQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wNwSqUKgVPljkZJNks572xFSODWIxnjkCYoOqvByLLXVZJJQDz5PbTzwG35cVkKUHI
	wNB2JIciuCSy99LwBgDaCXCTtnZSxddsd0xycBRwN4uyAAVEbYSOAVyLN/y38UsTaAA4
	V7ZDbknroLuOwL3BIzGjPtDLCOqpSGP1M1y1E=
MIME-Version: 1.0
Received: by 10.220.48.75 with SMTP id q11mr605253vcf.98.1276341137502; Sat, 
	12 Jun 2010 04:12:17 -0700 (PDT)
Received: by 10.220.6.67 with HTTP; Sat, 12 Jun 2010 04:12:17 -0700 (PDT)
In-Reply-To: <4C1364FA.40001@gmail.com>
References: <AANLkTinB16dev8xXl2YKtD3p0WEBuRdg667VB8l7uYIC@mail.gmail.com>
	<4C1364FA.40001@gmail.com>
Date: Sat, 12 Jun 2010 16:42:17 +0530
Message-ID: <AANLkTikcKlRfMomLx8_oO0NoQkhtwglk5bM8GrX-BMNq@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Add /boot/grub/custom.cfg file support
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
X-List-Received-Date: Sat, 12 Jun 2010 11:12:20 -0000

2010/6/12 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 06/12/2010 11:35 AM, BVK Chaitanya wrote:
>> Hi
>>
>>
>> Attached patch adds support for /boot/grub/custom.cfg (or
>> /grub/custom.cfg) file for user customizations.
>>
>>
> This patch is based on the file I provided on the ML some time ago. The
> only reason it's not comitted yet is my lack of time which is hopefully
> ended. In this particular case there is no problem because the base is
> my file but in general you have to aknowledge if you patch is based on
> someone else's submissin even if it's not copyright-significant.
> Failure to do so can lead to disastrous consequences for the project.


Sorry for not acknowledging.  It will not happen again.



thanks,
--=20
bvk.chaitanya

