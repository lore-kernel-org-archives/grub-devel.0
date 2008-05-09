Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JuSak-000473-Ly
	for mharc-grub-devel@gnu.org; Fri, 09 May 2008 09:24:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JuSah-00046w-6G
	for grub-devel@gnu.org; Fri, 09 May 2008 09:24:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JuSaf-00045z-0n
	for grub-devel@gnu.org; Fri, 09 May 2008 09:24:50 -0400
Received: from [199.232.76.173] (port=55238 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JuSae-00045l-Ti
	for grub-devel@gnu.org; Fri, 09 May 2008 09:24:48 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:24181)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JuSac-0002hk-HQ
	for grub-devel@gnu.org; Fri, 09 May 2008 09:24:47 -0400
Received: by ti-out-0910.google.com with SMTP id u5so465814tia.10
	for <grub-devel@gnu.org>; Fri, 09 May 2008 06:24:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=fpMYE2WiNGq8MN21Bxm9UVFELIaUZK10ZLj0gNwE6T4=;
	b=gdyETa8YIV8IRcgGlRsYG9Qiam70GmM432jRnB7fL/XJb3IiHXLFPOnqdFvlxbUcou0Db8PzW/PKpSHmYrp2fLTzkkvnmsTfRkaNYHBIAIKgXYszhe3nfHHiFTeA1Rvo4nJPLYzAsmS6aeBR8EVv9SfSI0lthp1z0AlG1t8DX8k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=PMZty8lmdJ0sHZnogAS36r+rYSXZfdjMRsA0Xh67fnjC0YACXzyqMoEXsRoF5cg2IwHDzEVC2264TWiYUttD58478UVplY74zhYpcGZogeHEMuCxxNrjJZ24K1OvEtGXS3hl7NbnC8jH63F5vpho/Mp0gwc12y2jzQEI+Ik/JE4=
Received: by 10.110.40.8 with SMTP id n8mr441878tin.7.1210339480089;
	Fri, 09 May 2008 06:24:40 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 9 May 2008 06:24:40 -0700 (PDT)
Message-ID: <ca0f59980805090624w563d03fbke7e849b41bdc96f6@mail.gmail.com>
Date: Fri, 9 May 2008 21:24:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080509125624.GD3705@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1210114813.1721.3.camel@thinkpad.homenetwork>
	<ca0f59980805070331k253e4654la3e85d7c888852c1@mail.gmail.com>
	<1210189669.2210.0.camel@thinkpad.homenetwork>
	<ca0f59980805071335s4e15dbd3k3936c5dbfed72deb@mail.gmail.com>
	<20080509125624.GD3705@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 and efi-1.x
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
X-List-Received-Date: Fri, 09 May 2008 13:24:51 -0000

On Fri, May 9, 2008 at 8:56 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, May 08, 2008 at 04:35:35AM +0800, Bean wrote:
>> On Thu, May 8, 2008 at 3:47 AM, Peter Weber <peterle@hottemptation.org> wrote:
>> > refit is just an interface and not an "bootloader", it need always
>> >  grub/lilo (legcay-bios) or elilo (efi) as far as i know
>>
>> I mean you should use refit + grub/lilo (legcay-bios) to load your
>> system.
>
> So refit is actually an equivalent of bootcamp?

No, but refit is capable of booting legacy system (perhaps using efi
service), and have a pretty nice interface.Refit is quite smart in
finding efi image as well, you can just put them in the root or
/efi/xxx/ directory and they will show up in the boot menu
automatically.

However, since refit 0.10, it uses multi arch efi image containing
i386 and x86_64. I have tried the efi image created by grub and they
don't boot at all (neither does refit 0.9 and previous), it seems
apple have changed the firmware to support this structure only.

-- 
Bean


