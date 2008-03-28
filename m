Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jf7Ny-0002Yy-I4
	for mharc-grub-devel@gnu.org; Fri, 28 Mar 2008 01:44:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jf7Nv-0002YN-F9
	for grub-devel@gnu.org; Fri, 28 Mar 2008 01:44:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jf7Nt-0002XH-3D
	for grub-devel@gnu.org; Fri, 28 Mar 2008 01:44:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jf7Ns-0002XD-T9
	for grub-devel@gnu.org; Fri, 28 Mar 2008 01:44:12 -0400
Received: from ti-out-0910.google.com ([209.85.142.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jf7Ns-0004j3-9N
	for grub-devel@gnu.org; Fri, 28 Mar 2008 01:44:12 -0400
Received: by ti-out-0910.google.com with SMTP id a20so19998tia.10
	for <grub-devel@gnu.org>; Thu, 27 Mar 2008 22:44:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=VDkbc7k4rmh/zu6NK8wWxQYiD1NoT1TI/EGP70ksYi8=;
	b=Y3ik3eC/CO8HwijdQ/+44uqaK0XsAVAuhqlUVOCkL1ZGkIUP77grboakOEkagk4YGYtj6zCS8udpryZjovFeTVjVoYbJp19DjfGIRZuMNQqE7onm2ami3hIekMXN91ODPc5/ws1hIkhNuYhgBPXXW20IktPheLjMN6B8H3FjOwo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=bcWn/G9ixirexLGl5frIQWXMrxJ5wsaWjAv4UpMI47Q56mvcTpGE2zOLxUr9LSOJrkCP0wvKbqTIs7+xWFLO4gCR1UqHUH/H9ymt9AuOw51HMa0JlLz6W51nBC/JMcU3wJ4Hga/CqHg0pVTxTW0i4XPePdzB3ELFaSYmEDdRepY=
Received: by 10.110.39.16 with SMTP id m16mr1821698tim.59.1206683050160;
	Thu, 27 Mar 2008 22:44:10 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 27 Mar 2008 22:44:10 -0700 (PDT)
Message-ID: <ca0f59980803272244p44d8a8a8t39a7b1791ad8c5f9@mail.gmail.com>
Date: Fri, 28 Mar 2008 13:44:10 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <512600.60355.qm@web52306.mail.re2.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <512600.60355.qm@web52306.mail.re2.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Testing Grub 1.96 on RS/6000 7025-F50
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
X-List-Received-Date: Fri, 28 Mar 2008 05:44:16 -0000

On Fri, Mar 28, 2008 at 12:03 PM, H S <hokutogreatbear@yahoo.com> wrote:
> Hello,
>
>  I built and tested Grub 1.96 on my RS/6000 7025-F50
>  and thought you might like to know how it worked.
>  First, some pertinent information: the system is
>  running Ubuntu 7.10, has 1.7GB RAM, an open firmware
>  flashed Radeon 7000, and a Symbios Ultra 320 card with
>  some drives hooked to it. Using directions at the
>  TestingonPowerPc wiki, I fetched and built Grub. I
>  used the grub-mkimage -n switch when adding the
>  modules, named the image grubof.ibm, and copied it and
>  a config file to the first partition of the drive
>  which I have formatted FAT. Booting the image produces
>  this error message:
>
>  Warning: attempt to claim over our own code!
>  Welcome to GRUB!
>
>  error: out of memory
>  Entering rescue mode
>  grub rescue>
>
>  I can get the list of help commands, but I guess
>  because no modules were loaded I cannot ls any drives
>  or do anything useful. If you need any further
>  information or would like me to test again I would be
>  happy to oblige.

You can add the command you need to use with grub-mkimage, so that
they'll be built into the kernel. After grub2 starts, use ls to find
out if the disk has been detected.

-- 
Bean


