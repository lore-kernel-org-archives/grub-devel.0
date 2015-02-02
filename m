Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIP3p-0002QD-AJ
	for mharc-grub-devel@gnu.org; Mon, 02 Feb 2015 17:01:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52864)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIP3n-0002Ns-Fe
	for grub-devel@gnu.org; Mon, 02 Feb 2015 17:01:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIP3m-000187-MI
	for grub-devel@gnu.org; Mon, 02 Feb 2015 17:01:35 -0500
Received: from mail-pa0-x22a.google.com ([2607:f8b0:400e:c03::22a]:60370)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIP3m-000183-G0
	for grub-devel@gnu.org; Mon, 02 Feb 2015 17:01:34 -0500
Received: by mail-pa0-f42.google.com with SMTP id bj1so87666196pad.1
	for <grub-devel@gnu.org>; Mon, 02 Feb 2015 14:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Ej9IsDbz6Xy9/jVjc+iNXySXY2VRFubeGczw6ZE/N3A=;
	b=q7oN4ej05A5ONYd71206EuiBazIvN2f5MdiVp+dzKeiIvWv8B1KaJnOfFhK7FjtaXQ
	TqJeXAgrFKb0PYCxS2xyKS/x58hejFd3WDBGUNLs45nFXb3Ayd92VdlX4xfffAz+WRWn
	0BC0hllph620r3KG/dCnDhdTAaji9D++LffPUzy+HwH1tswsPlib4QuelwBy8SGXL+iu
	bsrdT83gW/8BhIeNy5aFkxKDSZ6AH06adgJ9qpVhRZ7i8IS9LEPNXkeKCq7lZUsOo/8n
	WEqOduUkseHGu49Nkkbv1HI23gDAkHnAGWv++9jaZPsAJgrXmwhVWxBUwV24zL23hCl1
	op7Q==
MIME-Version: 1.0
X-Received: by 10.70.91.201 with SMTP id cg9mr32856699pdb.57.1422914492989;
	Mon, 02 Feb 2015 14:01:32 -0800 (PST)
Received: by 10.70.88.35 with HTTP; Mon, 2 Feb 2015 14:01:32 -0800 (PST)
In-Reply-To: <20150202200657.GS4278@bivouac.eciton.net>
References: <87r3u92hln.fsf@gmail.com>
	<20150202200657.GS4278@bivouac.eciton.net>
Date: Mon, 2 Feb 2015 17:01:32 -0500
Message-ID: <CAEvUa7kneeNQgn9SiJmhOG-mO3Dx+Esnnj1BPfA5cw3rLUVL7A@mail.gmail.com>
Subject: Re: [PATCH] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22a
Cc: Andrei Borzenkov <arvidjaar@gmail.com>, Rajat Jain <rajatjain@juniper.net>,
	Stu Grossman <grossman@juniper.net>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Sanjay Jain <sanjayj@juniper.net>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Feb 2015 22:01:36 -0000

On Mon, Feb 2, 2015 at 3:06 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On Sun, Feb 01, 2015 at 09:05:24PM -0500, David Michael wrote:
>> * grub-core/commands/i386/smbios.c: New file.
>> * grub-core/Makefile.core.def (smbios): New module.
>> * docs/grub.texi (smbios): New node.
>> (Command-line and menu entry commands): Add a menu entry for smbios.
>> ---
>>
>> Hi,
>>
>> There was some interest on help-grub about supporting SMBIOS access
>> upstream.  I've updated the module I wrote a while ago to work with
>> current GRUB and added documentation.  Is this acceptable to be applied?
>> Are there any comments or suggestions for improvement?
>
> Any particular reason for making it x86-only?
> Since the code correctly does _not_ scan memory for the tables on any
> EFI system, this should work without modification on arm/arm64 too.

It's marked as x86-only mostly because that's all I've tried, and I
didn't want to accidentally break builds for other configurations.  I
don't have any ARM hardware for testing the module.  Maybe an emulator
would suffice; I'll have to look into it.

Are you able to try the module with an ARM system?  I'd be happy to
update the patch with your suggested changes if it works.

Thanks.

David

