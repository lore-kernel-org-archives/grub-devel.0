Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNui-0003Dz-EY
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:47:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNuf-0003C3-4V
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:47:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNuZ-00038J-5T
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:47:07 -0400
Received: from [199.232.76.173] (port=59432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNuY-000387-Vc
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:47:03 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:40470)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZNuX-0006kE-QB
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:47:02 -0400
Received: by pzk35 with SMTP id 35so1639029pzk.24
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 04:47:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cY5zA2epvfjQUFF8D12z64lCH8hyX2sGL3XJPm1A8uM=;
	b=ZY/cw+gEwj+nYBPvWCOMX8X/ptokXpk0VEDE+qCUXuWIrmKlE6cLGMp397D0B0E9d8
	7+PN6T8GdW+Mu5YrRy+aOBprtssp/G/qoUoQ8WfnaNjqeOdjNsMYsbGmNHNbvloie5/u
	vnWiZSo6stwbJtjj8Tc5wlILNEky289i0SKgw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=nYkynsuXL/U7qi1XVMKm1RbR4/TD4sZo3HzCJasPtWuroFsMUTXbXwUPXSsfAncJcx
	JTg71ujiosCAxY2i3jy4uBbeD4uEc4jOurQuBE+5Usb6QhUcxyoxjsCrtuWfFxzokMDN
	WXxu19kK0Ql/Kh3YP58cJkC9dH95ewVO5JH6c=
MIME-Version: 1.0
Received: by 10.115.18.16 with SMTP id v16mr1443292wai.123.1249645620523; Fri, 
	07 Aug 2009 04:47:00 -0700 (PDT)
In-Reply-To: <20090807113642.GK6695@thorin>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<20090807113642.GK6695@thorin>
Date: Fri, 7 Aug 2009 17:17:00 +0530
Message-ID: <5277f7fa0908070447y6e3130danbbaea776a2f71b0b@mail.gmail.com>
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
X-List-Received-Date: Fri, 07 Aug 2009 11:47:10 -0000

On Fri, Aug 7, 2009 at 5:06 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Thu, Aug 06, 2009 at 02:12:58PM +0530, J.Bakshi wrote:
>> Hello list,
>>
>> GRUB2 has a cool feature to boot .iso image. =A0It is really a cool
>> option as we can simply put the .iso and test it without making a cd.
>> Some of the .iso has syslinux inbuilt. Like live .iso of gparted and
>> dban. How can we manage those .iso ? We need to call the syslinux.cfg
>> in those distros to get the boot option ( ex- dban ). Could any one
>> kindly focus on this issue ?
>
> There's no proper standard for what you want to do, so a homegrown
> approach is the only option.
>
> Try putting grub.cfg in /, then use "configfile" command on it.
>
> --
> Robert Millan

Thanks , I'll definately give it a try and come back with the feedback.


