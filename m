Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCZ2E-0000ZS-N7
	for mharc-grub-devel@gnu.org; Sat, 28 Jun 2008 07:56:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCZ2C-0000Yo-8e
	for grub-devel@gnu.org; Sat, 28 Jun 2008 07:56:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCZ29-0000Yb-Rz
	for grub-devel@gnu.org; Sat, 28 Jun 2008 07:56:03 -0400
Received: from [199.232.76.173] (port=49276 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCZ29-0000YY-P7
	for grub-devel@gnu.org; Sat, 28 Jun 2008 07:56:01 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:59346)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KCZ29-0005qi-1S
	for grub-devel@gnu.org; Sat, 28 Jun 2008 07:56:01 -0400
Received: by ti-out-0910.google.com with SMTP id u5so447503tia.10
	for <grub-devel@gnu.org>; Sat, 28 Jun 2008 04:55:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=BlistJOxf85Gkwv+bfgvn52gD8525r35zNdO7yXxQBs=;
	b=xyaBHarZDY1OAavnfTYq4VPiLlFmaBdaKkWAbGunfTGWah3Zw6NMdcwPssCpGhFsbz
	eltYidsdbmPPlRUDcolFRqhmKOJBm+1b0KqOwtqkmElIvWMkKPBXOBdclzhCheSopqR0
	Bw5NvLxXMVFgOvPcqnKM1mAYuI1+P/KKltlGs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=S/fN0TtUHq4UdUz9n5nxXrdc15wBm6p3pT3naCkEzCWQhMiMcBdAPRgPrhhUYk5WkQ
	H+vBkEJLlZCtt2f7h45GiqzCYXn13zEd/h9E9psb8NtvBbtfpsWi/hpJIC3udd58yL/f
	GE3IA63XEwp48G4qlDgniFa8VrVuwjs3LBh/I=
Received: by 10.110.53.14 with SMTP id b14mr2470331tia.8.1214654159063;
	Sat, 28 Jun 2008 04:55:59 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 28 Jun 2008 04:55:59 -0700 (PDT)
Message-ID: <ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
Date: Sat, 28 Jun 2008 19:55:59 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <486617C1.3040705@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<4860EE1F.7000207@isaac.cedarswampstudios.org>
	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>
	<48612762.1090808@isaac.cedarswampstudios.org>
	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
	<48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
	<486617C1.3040705@isaac.cedarswampstudios.org>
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
X-List-Received-Date: Sat, 28 Jun 2008 11:56:04 -0000

On Sat, Jun 28, 2008 at 6:51 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> Perhaps command line is not passed to loader correctly, you can verify
>> it with the OSX loader:
>>
>> set root=(hd0,2)
>> chainloader /System/Library/CoreServices/boot.efi -- -v
>> boot
>>
>> Please try this out, if parameter -v is passed to the loader, you will
>> see console screen before switching to GUI.
>
> That 'chainloader' didn't work at all: It seems GRUB2 here isn't
> understanding the HFS+(journaled) filesystem at all.  Neither in EFI nor
> BIOS grub2 can I see anything on that partition, even though I have module
> hfsplus loaded (I think - but lsmod in grub takes up more than the whole
> screen, so I can't see them all - is there any way to get around that?).
>
> Also I decided to play around and try a few other commands in grub2.
> cpuid (efi or pc) -- finishes instantly without outputting anything
> lspci (efi) -- hangs (but it works properly in pc)
> reboot (efi) -- hangs (but it works properly in pc)
>

I wonder if there is bug in the hfsplus module. You can check it out
with grub-fstest command:

sudo ./grub-fstest /dev/sda3 ls /

This would list the content of root directory.

You can also create a small hfs+ image and test it with grub-fstest,
if it does have problem, you can upload the image for me to test.

cpuid would check if cpuid exists and set return code, there is no output.

The result is lspci is a little strange. Is there any output before
hanging ? When you use video=efifb or video=vesafb. It enum pci to get
the frame buffer address, if it doesn't hang there, it shouldn't hang
here as well.

reboot could be a firmware related issue, I can check it out.

Oh btw, do you compile from source or use the binary version ?

>>
>>> every time I've tried Ubuntu with a different kernel... it has problems.
>>>  Ubuntu has a fancy initrd, modules, lots of patches, Upstart as init, >and
>>> who knows what assumptions about the boot process... but maybe.  I could use
>>> the kernel from the Ubuntu development branch, if I >had any idea how to use
>>> APT to upgrade just a few specific things from an unstable package-source
>>> and not my whole system (the kernel >binary obviously doesn't depend on
>>> system libraries, so it should be uniquely easy to do this...).  Do you know
>>> about debians -- if that's >possible?
>>
>> In debian, all I have to do is to add the sid line to
>> /etc/apt/source.list, apt-get update, then apt-get install
>> linux-image-xxx. Ubuntu is based on debian, the process should be
>> similar.
>
> yes it is similar (and I'd probably try and use the Ubuntu development
> branch for the next release, "intrepid") : however, what bothers me is that
> this seems to make the whole apt repo, not just the part I want, be a
> first-class citizen; so that if it contains a newer version number of any
> package on my system, it will install that if I ask to install the package,
> or it will offer to upgrade to that version if it's already installed (so I
> can't even begin to pick out which are the Ubuntu-stable updates).  I hope
> I'm missing some option that lets me avoid this risky nuisance, while still
> keeping tabs on the unstable linux-image packages?

Perhaps the most simple way is to download the deb package from
intrpid, then install it with dpkg.

-- 
Bean


