Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KGG6l-0004qj-0S
	for mharc-grub-devel@gnu.org; Tue, 08 Jul 2008 12:32:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KGG6i-0004qc-Vv
	for grub-devel@gnu.org; Tue, 08 Jul 2008 12:32:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KGG6h-0004qQ-GE
	for grub-devel@gnu.org; Tue, 08 Jul 2008 12:31:59 -0400
Received: from [199.232.76.173] (port=54316 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KGG6h-0004qN-A5
	for grub-devel@gnu.org; Tue, 08 Jul 2008 12:31:59 -0400
Received: from ag-out-0708.google.com ([72.14.246.249]:64626)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KGG6g-0005Bd-SK
	for grub-devel@gnu.org; Tue, 08 Jul 2008 12:31:59 -0400
Received: by ag-out-0708.google.com with SMTP id 31so16581885agc.10
	for <grub-devel@gnu.org>; Tue, 08 Jul 2008 09:31:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=6l0SgFRhIvGZ4rffDCXnx1aCu+5TiJtydXG7sg/dXnk=;
	b=d/5IV6zdetQWynT9WSmDeIrvEZj3jL9W0kP5i2HqMdIrT0ZE6Ob03HqNhH49tcQVlz
	40/dVhI4wOJvddaiDwHFAkljGg0zfxPax4JsZ6TM2CfUu1KYYwMzHhQ5ry8Xgzhi4FJC
	CbCesWU+t0GTnrX/dyXWE/InXYBYXBxsDpoSk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ukG9/CJZjI/PXRpG658BNwq9mVmOQVgKW21yWsdYuSxiZVJDWu6DFrD9Xhu/f4bvd0
	jRf2REdFdZRJacLXoGL+rcEsfigo/oeETChg5A9GWe4pdOWHBgHpy61n9CAxTrPh1irI
	+N+CM82KUp70K0Y3amUsQ+tUSPnlvEnuRWJhc=
Received: by 10.110.68.4 with SMTP id q4mr3712551tia.41.1215534713220;
	Tue, 08 Jul 2008 09:31:53 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 8 Jul 2008 09:31:53 -0700 (PDT)
Message-ID: <ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
Date: Wed, 9 Jul 2008 00:31:53 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <487392C9.40208@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
	<486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486820D7.2030404@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Tue, 08 Jul 2008 16:32:01 -0000

On Wed, Jul 9, 2008 at 12:16 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> On Sun, Jul 6, 2008 at 7:02 AM, Isaac Dupree
>> <id@isaac.cedarswampstudios.org> wrote:
>>>
>>> Bean wrote:
>>>>
>>>> Hi,
>>>>
>>>> Perhaps you can also try the binary version at:
>>>>
>>>> http://grub4dos.sourceforge.net/grub2/grub.efi.1
>>>>
>>>> A friend of mine have tested in in 32-bit EFI firmware, there is no
>>>> problem for him.
>>>
>>> It confuses me!  I could boot it from refit as EFI.  Then it claimed to
>>> be
>>> GRUB 0.97.  The "help" looked slightly different that what I was familiar
>>> with (but I've never used grub1 so I don't know...); and `reboot` worked.
>>>  I
>>> didn't test more yet.. should I?
>>
>> Hi,
>>
>> That's the fedora efi loader, have you used the right file ?
>>
>> BTW, you need to rename it as grub.efi, refit can't find files with .1
>> suffix.
>
> oh, oops :-/  Now, actually using that file :-)
> -- reboot and lspci work, unlike in my version (I wonder why they're
> different??)

Oh nice. What about hfs+, can you read files from the osx partition ?

> -- appleloader works equally badly as with my compile.

This command is firmware related, some model may not work.

> -- I tried passing video=intelfb to linux; it worked under grub2-pc but
> didn't improve anything under efi.

intelfb doesn't work. The only way to see console in efi is to use
video=vesafb or video=efifb. grub2 will detect these options and setup
frame buffer for you. You also need to use agp=off to disable agp.

-- 
Bean


