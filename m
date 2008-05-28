Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1N1e-0006zn-Nc
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:53:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1N1d-0006ze-2L
	for grub-devel@gnu.org; Wed, 28 May 2008 10:53:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1N1b-0006yo-JR
	for grub-devel@gnu.org; Wed, 28 May 2008 10:53:12 -0400
Received: from [199.232.76.173] (port=42009 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1N1b-0006ye-Fx
	for grub-devel@gnu.org; Wed, 28 May 2008 10:53:11 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:48797)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K1N1b-0004iT-8L
	for grub-devel@gnu.org; Wed, 28 May 2008 10:53:11 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3196252tia.10
	for <grub-devel@gnu.org>; Wed, 28 May 2008 07:53:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=sV3GN/4yc7tOoGwKrsc5q2Vn1IZFrC9jE8KQVBtIx9M=;
	b=Sv0kZae5iyY0zrrX6rOqbCgR/XhIMAapg8q8OOCYR9RCwW4PKELoVZF9gUd6PwsWhaCznbd6uzuHWgE1CrWK8T79xJgAmKjnOHySL0qExwc8YmM70iR9BY1JAlCkfQauD2tnkBVr7lqrRrE1A6+ycB7IUm128QkKhfQ0Facr61k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TTKYlbLIb+LF1GYNXX4+I1D5u3YTkiphJxRhSs39jlhnn1HiI1qk9e1LoGSSkogQA9L1zLGtEJHy+RkWzeWR9jSDnBZ04ggba++qhm1H/5E4f7qNirQkp63YPNzFM/IFQfCLtcihOAi4b5Cn8YRSMglZAFOq39oaD/Qpvyvj2Zk=
Received: by 10.110.46.3 with SMTP id t3mr384713tit.30.1211986388055;
	Wed, 28 May 2008 07:53:08 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 28 May 2008 07:53:07 -0700 (PDT)
Message-ID: <ca0f59980805280753q5f51ce75h88899815958620c9@mail.gmail.com>
Date: Wed, 28 May 2008 22:53:07 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080528135402.GE26495@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805200322q7415b242mf4f3fd6ba4cc3401@mail.gmail.com>
	<20080528135402.GE26495@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Scan root device dynamically at startup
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
X-List-Received-Date: Wed, 28 May 2008 14:53:13 -0000

On Wed, May 28, 2008 at 9:54 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, May 20, 2008 at 06:22:25PM +0800, Bean wrote:
>> Hi,
>>
>> For normal boot, the root device is passed to core.img in preloader.
>> However, if we load grub2 using linux header, there is no way to know
>> the root device. This patch add a new module findroot that can be used
>> to scan the root directory at startup.
>>
>> One important usage is to create a grub2 boot file for vista boot loader:
>>
>> mkimage -o g2ntfs.img pc ntfs biosdisk findroot
>> cat lnxboot.img g2ntfs.img > g2ntfs.mbr
>>
>> The result g2ntfs.mbr is within 32K, which can be loaded by vista in
>> one pass, no need to use the g2ldr.mbr anymore. The findroot modules
>> ensure that prefix is set properly before switching to normal mode.
>>
>> If findroot is not used to create core.img, the original booting method remains.
>
> The module is called findroot, but it initialises $prefix rather than $root.
> Shouldn't it be findprefix or so?
>

In function grub_set_root_dev (main.c), it uses prefix to calculated
root, so setting prefix is sufficient.

About the name, well, findprefix works for me too.

> Also, what this module is doing looks very similar to "search --set".  Did
> you check if search command can be used for what you want?  (or otherwise
> adapted)

The findroot module is used to locate normal.mod. But search is a
command, it can only be used after normal.mod has been loaded.

-- 
Bean


