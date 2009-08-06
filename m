Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYzyM-0004tP-N2
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 06:13:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYzyJ-0004qu-Ce
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:13:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYzyE-0004ls-4D
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:13:18 -0400
Received: from [199.232.76.173] (port=40749 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYzyD-0004ld-Sm
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:13:13 -0400
Received: from wa-out-1112.google.com ([209.85.146.178]:15059)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MYzyD-0002X6-IN
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:13:13 -0400
Received: by wa-out-1112.google.com with SMTP id n7so168494wag.26
	for <grub-devel@gnu.org>; Thu, 06 Aug 2009 03:13:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=O8L1NiDmDSh6u0uI1et3yv2GkDSg3oqxtj2VPddlGtU=;
	b=BxunKIRDFQvpt8rltxQ54OAaz67hNLhdQRMHlncfNgIL8SwJ2kbg9hPca88jOV2OVA
	ocC95Wu+u4k5f9Nafe1gR1imL5j9+jZwC1Lr2Q9ONHJH6WQlVGVN9C5M+fv5DNPn5DLS
	/CDt1mTYpZG6CvDHiXGT+nnygPiBLKHkdfO0I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fC3aOitu0dYy5PiQaOsGKAxmQBZZFc0GmZKu41mBeHMaZR7KKCY6bGYCxUGKmPKtMW
	uWOo13K9GTLFogNwgSirAnMuPATl0xV+cKr8iNlkDKjR57xkDUz7PhLDLUSjf0TlXXTh
	PxPDhfWnXyiDTPPsN+S30glBv4Zl03zfEzHY0=
MIME-Version: 1.0
Received: by 10.114.79.5 with SMTP id c5mr13202478wab.69.1249553592481; Thu, 
	06 Aug 2009 03:13:12 -0700 (PDT)
In-Reply-To: <d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
Date: Thu, 6 Aug 2009 15:43:12 +0530
Message-ID: <5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 10:13:19 -0000

On Thu, Aug 6, 2009 at 2:49 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Thu, Aug 6, 2009 at 10:42 AM, J.Bakshi<bakshi12@gmail.com> wrote:
>> Hello list,
>>
>> GRUB2 has a cool feature to boot .iso image. =A0It is really a cool
>> option as we can simply put the .iso and test it without making a cd.
>> Some of the .iso has syslinux inbuilt. Like live .iso of gparted and
>> dban. How can we manage those .iso ? We need to call the syslinux.cfg
>> in those distros to get the boot option ( ex- dban ). Could any one
>> kindly focus on this issue ?
>>
> It's not an issue. Just bypass the syslinux and boot the kernel you
> want with options you want and initrd you want using linux and initrd
> commands
>> Thanks
>>

I have done that and here is the menu entry

```````````````````
menuentry "gparted"
{
loopback loop (hd0,2)/gparted-live-0.4.5-2.iso
linux (loop)/live/vmlinuz1 union=3Daufs boot=3Dlive noswap noprompt
vga=3D791 toram ip=3Dfrommedia nolocales isofrom=3D/gparted-live-0.4.5-2.is=
o
initrd (loop)/live/initrd1.img
}
`````````````````````````

and grub reports "invalid magic number "  Obviously the
gparted-live-0.4.5-2.iso is located at the second partition of my usb
stick and the file system is reiserfs.  The options with kernel is
collected from the syslinux.cfg file


