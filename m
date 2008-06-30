Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDBZs-0007yR-Sh
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 01:05:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDBZr-0007ve-65
	for grub-devel@gnu.org; Mon, 30 Jun 2008 01:05:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDBZp-0007tp-Sh
	for grub-devel@gnu.org; Mon, 30 Jun 2008 01:05:22 -0400
Received: from [199.232.76.173] (port=58589 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDBZp-0007tg-Oz
	for grub-devel@gnu.org; Mon, 30 Jun 2008 01:05:21 -0400
Received: from ag-out-0708.google.com ([72.14.246.241]:2204)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDBZp-0003xn-QK
	for grub-devel@gnu.org; Mon, 30 Jun 2008 01:05:21 -0400
Received: by ag-out-0708.google.com with SMTP id 31so6019120agc.10
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 22:05:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ylfvTxmwtLyP9kx8SpnkET73fVL68/TvQLNzN3hGZRQ=;
	b=en/Zn3T9YHjIWzNO8i/pUeIUL5kU/VPYUfzumQFhxvclS+1qmKrs/ZeB3R7Mu/jrEW
	kxx8LKx5q2sMeOMZB8MjCmLfBhDL/XtgWsPnvD3SbKcZJiSZjytkrDDc392jgKILFcgM
	2va+IYE649lY9vP3rJynxRi/Eo1rTsk4aGzBY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=IFEU4cXtXxfKN0xSuUcVBCLNNjhHeG5/rNLVbSSWUg2e2elBsHtGN0zOKiyxljrRab
	BphwEgm+RPe5GN4WcRDgn47xL0L4X1vNjiALk4jl7BM9OwSiQ+oHZxRa8hHzVe/U+vIl
	e8uKR6pxDTbBiG4mrL4SsymyFsOHhsqsR8WAo=
Received: by 10.110.8.5 with SMTP id 5mr4176489tih.3.1214802319322;
	Sun, 29 Jun 2008 22:05:19 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 29 Jun 2008 22:05:19 -0700 (PDT)
Message-ID: <ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
Date: Mon, 30 Jun 2008 13:05:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <486820D7.2030404@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<48612762.1090808@isaac.cedarswampstudios.org>
	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
	<48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
	<486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486820D7.2030404@isaac.cedarswampstudios.org>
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
X-List-Received-Date: Mon, 30 Jun 2008 05:05:23 -0000

On Mon, Jun 30, 2008 at 7:55 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> I wonder if there is bug in the hfsplus module. You can check it out
>> with grub-fstest command:
>>
>> sudo ./grub-fstest /dev/sda3 ls /
>>
>> This would list the content of root directory.
>
> outputs nothing, just a blank line, for /dev/sda2 which is my hfsplus (it
> works fine for fat16, ext3 partitions).
>
>> You can also create a small hfs+ image and test it with grub-fstest,
>> if it does have problem, you can upload the image for me to test.
>
> not sure how to create a hfs+ image... the one I have is many gigabytes and
> came with the laptop (I just shrunk it to 30GB to fit my linuxes, is all).
>  Does Linux or MacOSX provide a way to create a small HFSJ image?  (also I
> could try going to MacOSX and turning off journalling and see if it affects
> grub2's ability to read it at all, perhaps - although for just reading, not
> writing, I doubt it makes a significant difference)
>
>> cpuid would check if cpuid exists and set return code, there is no output.
>
> oh, okay, then it's just the command's help description that was confusing
> me
>
>> The result is lspci is a little strange. Is there any output before
>> hanging ?
>
> no, I hit enter and never get back a prompt or any output
>
>> When you use video=efifb or video=vesafb. It enum pci to get
>> the frame buffer address, if it doesn't hang there, it shouldn't hang
>> here as well.
>
> odd, because that definitely didn't hang (when loading linux-2.6.25 that
> is).
>
>>
>> reboot could be a firmware related issue, I can check it out.
>
> okay, maybe it is
>
>> Oh btw, do you compile from source or use the binary version ?
>
> I compile grub2 from source

Hi,

Perhaps you can also try the binary version at:

http://grub4dos.sourceforge.net/grub2/grub.efi.1

A friend of mine have tested in in 32-bit EFI firmware, there is no
problem for him.

-- 
Bean


