Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSWJb-0006NE-7D
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 09:20:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSWJY-0006Mh-MO
	for grub-devel@gnu.org; Sun, 19 Jul 2009 09:20:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSWJT-0006MA-4k
	for grub-devel@gnu.org; Sun, 19 Jul 2009 09:20:27 -0400
Received: from [199.232.76.173] (port=37055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSWJT-0006M7-0w
	for grub-devel@gnu.org; Sun, 19 Jul 2009 09:20:23 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:34557)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSWJS-0007w3-93
	for grub-devel@gnu.org; Sun, 19 Jul 2009 09:20:22 -0400
Received: by bwz19 with SMTP id 19so1892765bwz.42
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 06:20:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hebyEg+BcHZOIe/5+7/IucjaQ3EX+We+3IvmfNCSvrI=;
	b=nSZHwPIQlyCCi51Kuu0lbXs+xtkuR43Fie/oK0dhTXtBAU8IVnJ+kX+oUrQTVEtVbe
	O+I1PFHevJX13mT2PerUIUAWtpnhyl2K/K+KIpr79KXxTnRsUml+QQgNrqaFMszvasjC
	hrk+z2/goBTe9H+9xua5ulOb/tmjq/vAa+eDQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CI26DhTQevK0dTgMzi7pl7ln3MdzGp4WZ+fiBTBcD9MMolXPd89i2B29sXYIYcW5zr
	ZKXNnXxCfH1AHGWrnd7Vq1Q6pBLcacNgyNuz5xWSzzhszC+gv0n2bY7k7Z/ly6lLMaOX
	jaasz9lDCNhmSWZLy+8LJs1THBJRAfqk/flZw=
MIME-Version: 1.0
Received: by 10.204.123.136 with SMTP id p8mr3212036bkr.21.1248009619955; Sun, 
	19 Jul 2009 06:20:19 -0700 (PDT)
In-Reply-To: <20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
	<20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
Date: Sun, 19 Jul 2009 15:20:19 +0200
Message-ID: <d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] AFS fixes and improvements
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
X-List-Received-Date: Sun, 19 Jul 2009 13:20:29 -0000

On Sun, Jul 19, 2009 at 7:11 AM, Pavel Roskin<proski@gnu.org> wrote:
> Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>
>> Update: added symlink support
>>
>> On Fri, Jul 17, 2009 at 9:30 PM, Vladimir 'phcoder'
>> Serbinenko<phcoder@gmail.com> wrote:
>>>
>>> Hello. Currently I'm coding BFS (filesystem of BeOS and Haiku) which
>>> is similar to AFS. So I took the later as codebase. I found some bugs
>>> and incompletenesses in it. Here is the fix. Tested using grub-fstest
>>> on virtual machine image downloaded from Syllable website and then
>>> successfully booted from it using grub-mkrescue image
>
> Many changes have no value at all, e.g.:
>
> -#define =A0 =A0 =A0 =A0GRUB_AFS_SBLOCK_MAGIC1 =A00x41465331 =A0 =A0 =A0/=
* AFS1 */
> +/* AFS1 in hexadecimal. =A0*/
> +#define =A0 =A0 =A0 =A0GRUB_AFS_SBLOCK_MAGIC1 =A00x41465331
> =A0#define =A0 =A0 =A0 =A0GRUB_AFS_SBLOCK_MAGIC2 =A00xdd121031
> =A0#define =A0 =A0 =A0 =A0GRUB_AFS_SBLOCK_MAGIC3 =A00x15b6830e
>
> The original comment suggested that only the first value made it clear th=
at
> only the first value is AFS1. =A0Now it's unclear. =A0There is no need to=
 point
> out that AFS1 is in hexadecimal notation. =A0It's obvious to anyone compe=
tent
> to read C code. =A0Besides, there is no need to single out AFS1.
>
I thought GCS mandated against putting comments together with field
but I was wrong
> - =A0if ((! dir->inode.stream.size) ||
> + =A0if ((dir->inode.stream.size =3D=3D 0) ||
>
> The later is marginally better, but it would be easier to review your
> patches if you don't include such changes.
It's not a stylistic improvement. dir->inode.stream.size is 64-bit
quantity which will be truncated on 32-bit platform
>
> Double semicolons can be removed in all files, and it doesn't need a revi=
ew.
I'll remove all wrong double semicolons now
>
> It's better to split fixes from the new features.
On it
>
> I don't have afs images around. =A0It would be great if you test all new
> functionality with valgrind. =A0It's very good at finding mistakes in the
> code.
>
I will do. I use the publically-available image from
http://web.syllable.org/pages/get-Syllable.html#emulate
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
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


